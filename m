From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: 0.11.0 -> 0.11.2
Date: Thu, 23 Oct 2025 14:02:58 +0000
Message-ID: <454872.c3437205939@nixpkgs.nixlore.dev>
In-Reply-To: <454872@nixpkgs.nixlore.dev>
References: <454872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454872#issuecomment-3437205939
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CUDA build smoke test
```bash
nix-shell --pure \
--arg config '{ allowUnfree = true; cudaSupport = true; }' \
--include nixpkgs=https://github.com/daniel-fahey/nixpkgs/archive/update/python3Packages.vllm.tar.gz \
--packages python313Packages.vllm \
--run "LD_LIBRARY_PATH=/run/opengl-driver/lib vllm --version"
```
build [currently](https://github.com/NixOS/nixpkgs/commit/ac55394209e8988d196cade961cbea816e5dc177) failing with
```console
CMake Error at /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/share/cmake-4.1/Modules/ExternalProject/shared_internal_commands.cmake:928 (message):
  error: could not find git for clone of qutlass-populate
```
I'll add in [QuTLASS](https://github.com/iST-DASLab/qutlass) as a dependency like the others. Related upstream PRs: https://github.com/vllm-project/vllm/pull/24440 and https://github.com/vllm-project/vllm/pull/26773.
