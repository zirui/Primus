




# bookcorpus in data_dir
export BACKEND=megatron
export DATA_PATH=/zirui/data
export EXP=examples/megatron/configs/moe-proxy-pretrain-e512-s0-ib.yaml


PRIMUS_ROOT_PATH=/wekafs/zirui/code/Primus
MEGATRON_PATH="$PRIMUS_ROOT_PATH/third_party/Megatron-LM"
export PYTHONPATH=$MEGATRON_PATH:$PYTHONPATH

# parallisim
export PRIMUS_TP=1
export PRIMUS_PP=4
export PRIMUS_EP=8

# Temporarily disable IB temproily to fix project2 cluster network connection issue @2025.10.11
#export NCCL_IB_DISABLE=1

# Set wandb
export WANDB_API_KEY=73ba028fade29b4baafdba2d6996a4865e28f410

bash ./examples/run_pretrain.sh  2>&1 | tee -a output/${WORKLOAD_ID}.log \
