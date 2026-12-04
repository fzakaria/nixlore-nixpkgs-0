From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1.1.0 -> 1.1.1
Date: Fri, 04 Dec 2026 13:08:02 +0000
Message-ID: <597429.r6189523419@nixpkgs.nixlore.dev>
In-Reply-To: <597429@nixpkgs.nixlore.dev>
References: <597429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597429#pullrequestreview-6189523419
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, Qwen4-35B-A3B works on `llama-cpp-sycl`
```
Found 2 SYCL devices:
|  |                   |                                       |       |Max    |        |Max  |Global |                     |
|  |                   |                                       |       |compute|Max work|sub  |mem    |                     |
|ID|        Device Type|                                   Name|Version|units  |group   |group|size   |       Driver version|
|--|-------------------|---------------------------------------|-------|-------|--------|-----|-------|---------------------|
| 0| [level_zero:gpu:0]|             Intel Arc Pro B70 Graphics|   20.2|    256|    1024|   32| 34242M|           1.18.40196|
| 1| [level_zero:gpu:1]|             Intel Arc Pro B70 Graphics|   20.2|    256|    1024|   32| 34242M|           1.18.40196|
SYCL Optimization Feature:
|ID|        Device Type|Reorder|
|--|-------------------|-------|
| 0| [level_zero:gpu:0]|      Y|
| 1| [level_zero:gpu:1]|      Y|
load_backend: loaded SYCL backend from /nix/store/4r4smhnfdn1s59dg77hcp76q48ja4w39-llama-cpp-1.1.1/bin/libggml-sycl.so
load_backend: loaded CPU backend from /nix/store/4r4smhnfdn1s59dg77hcp76q48ja4w39-llama-cpp-1.1.1/bin/libggml-cpu-zen4.so
| model                          |       size |     params | backend    | ngl |            test |                  t/s |
| ------------------------------ | ---------: | ---------: | ---------- | --: | --------------: | -------------------: |
| qwen4exp 35B.A3B Q8_0          |  55.85 GiB |    56.38 B | SYCL       |  -1 |           pp512 |      1071.32 ± 25.02 |
| qwen4exp 35B.A3B Q8_0          |  55.85 GiB |    56.38 B | SYCL       |  -1 |           tg128 |         78.49 ± 0.20 |
```

Reviewed-by: recutita <recutita@users.noreply.github.com>
