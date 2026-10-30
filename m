From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 0.7.0 -> 0.8.0
Date: Fri, 30 Oct 2026 15:16:42 +0000
Message-ID: <580995.r5714420205@nixpkgs.nixlore.dev>
In-Reply-To: <580995@nixpkgs.nixlore.dev>
References: <580995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580995#pullrequestreview-5714420205
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- results/llama-cpp-x86_64-linux/bin/llama-bench -hf unsloth/Qwen3.5-0.8B-MTP-GGUF:bf16
load_backend: loaded BLAS backend from /nix/store/y8p4y1c58xxmrvz03jdqwhzb7hz08cbk-llama-cpp-0.8.0/bin/libggml-blas.so
load_backend: loaded CPU backend from /nix/store/y8p4y1c58xxmrvz03jdqwhzb7hz08cbk-llama-cpp-0.8.0/bin/libggml-cpu-zen4.so
| model                          |       size |     params | backend    | threads |            test |                  t/s |
| ------------------------------ | ---------: | ---------: | ---------- | ------: | --------------: | -------------------: |
| qwen35 0.8B BF16               |   1.44 GiB |   772.85 M | BLAS       |      16 |           pp512 |       535.89 ± 57.70 |
| qwen35 0.8B BF16               |   1.44 GiB |   772.85 M | BLAS       |      16 |           tg128 |         38.49 ± 0.59 |

- results/llama-cpp-x86_64-linux/bin/llama-perplexity -hf unsloth/Qwen3.5-0.8B-MTP-GGUF:bf16 -f hellaswag_val_full.txt --hellaswag --hellaswag-tasks 40
40      35.00000000%    [22.1345%, 50.4941%]

- results/llama-cpp-sycl-x86_64-linux/bin/llama-bench -hf unsloth/Qwen3.5-0.8B-MTP-GGUF:bf16
Found 2 SYCL devices:
|  |                   |                                       |       |Max    |        |Max  |Global |                     |
|  |                   |                                       |       |compute|Max work|sub  |mem    |                     |
|ID|        Device Type|                                   Name|Version|units  |group   |group|size   |       Driver version|
|--|-------------------|---------------------------------------|-------|-------|--------|-----|-------|---------------------|
| 0| [level_zero:gpu:0]|             Intel Arc Pro B70 Graphics|   20.2|    256|    1024|   32| 34242M|           1.17.39395|
| 1| [level_zero:gpu:1]|             Intel Arc Pro B70 Graphics|   20.2|    256|    1024|   32| 34242M|           1.17.39395|
SYCL Optimization Feature:
|ID|        Device Type|Reorder|
|--|-------------------|-------|
| 0| [level_zero:gpu:0]|      Y|
| 1| [level_zero:gpu:1]|      Y|
load_backend: loaded SYCL backend from /nix/store/ahlzzmgafdb5yk3qsyq5kpyq359zwdip-llama-cpp-0.8.0/bin/libggml-sycl.so
load_backend: loaded CPU backend from /nix/store/ahlzzmgafdb5yk3qsyq5kpyq359zwdip-llama-cpp-0.8.0/bin/libggml-cpu-zen4.so
| model                          |       size |     params | backend    | ngl |            test |                  t/s |
| ------------------------------ | ---------: | ---------: | ---------- | --: | --------------: | -------------------: |
| qwen35 0.8B BF16               |   1.44 GiB |   772.85 M | SYCL       |  -1 |           pp512 |   18824.42 ± 2779.13 |
| qwen35 0.8B BF16               |   1.44 GiB |   772.85 M | SYCL       |  -1 |           tg128 |        218.54 ± 0.73 |

- results/llama-cpp-sycl-x86_64-linux/bin/llama-perplexity -hf unsloth/Qwen3.5-0.8B-MTP-GGUF:bf16 -f hellaswag_val_full.txt --hellaswag --hellaswag-tasks 40
40      35.00000000%    [22.1345%, 50.4941%]

Reviewed-by: recutita <recutita@users.noreply.github.com>
