From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Mon, 15 Sep 2025 05:44:22 +0000
Message-ID: <427944.c3290573409@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3290573409
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llama-cpp failure to investigate:
```
In file included from /build/source/ggml/src/ggml-cuda/fattn-tile.cu:1:
/build/source/ggml/src/ggml-cuda/common.cuh:559:18: error: instruction not supported on this GPU
  559 |     asm volatile("v_dot2_f32_f16 %0, %1, %2, %0" : "+v"(acc) : "v"(v), "v"(u));
      |                  ^
<inline asm>:1:2: note: instantiated into assembly here
    1 |         v_dot2_f32_f16 v8, v103, v99, v8
```
unsupported insn in a very recently added llama-cpp feature https://github.com/ggml-org/llama.cpp/pull/15884
