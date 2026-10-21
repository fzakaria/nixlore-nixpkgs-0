From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-oneapi-toolkit: 2026.0.1.27 -> 2026.2.0.667
Date: Wed, 21 Oct 2026 03:49:31 +0000
Message-ID: <576585.c6307571008@nixpkgs.nixlore.dev>
In-Reply-To: <576585@nixpkgs.nixlore.dev>
References: <576585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576585#issuecomment-6307571008
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built #575183 on top of this PR. It builds, all 48 tests pass, and llama-bench runs on 2x Arc Pro B70 with the environment variable below. With #575154, #575155 and #575156 also on top, it runs without any environment variables.

```
LD_LIBRARY_PATH=/run/opengl-driver/lib:/nix/store/ph0x2s1qvy263zjpq4ia98fp2vb8c0xy-intel-graphics-compiler-2.40.13/lib /nix/store/zw0d5rcz16jmlcj194j8ww79ypwk21wd-llama-cpp-0.6.0/bin/llama-bench -hf unsloth/Qwen3.5-0.8B-MTP-GGUF:Q8_0 -ngl 99 -sm layer -p 128 -n 32 -r 5 2>/dev/null
| model                          |       size |     params | backend    | ngl |            test |                  t/s |
| ------------------------------ | ---------: | ---------: | ---------- | --: | --------------: | -------------------: |
| qwen35 0.8B Q8_0               | 784.52 MiB |   772.85 M | SYCL       |  99 |           pp128 |    7309.57 ± 1308.44 |
| qwen35 0.8B Q8_0               | 784.52 MiB |   772.85 M | SYCL       |  99 |            tg32 |        316.74 ± 0.28 |

build: d812350 (11429)
```
