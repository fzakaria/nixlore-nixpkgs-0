From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: 0.11.0 -> 0.11.2
Date: Fri, 24 Oct 2025 21:23:40 +0000
Message-ID: <454872.c3444954917@nixpkgs.nixlore.dev>
In-Reply-To: <454872@nixpkgs.nixlore.dev>
References: <454872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454872#issuecomment-3444954917
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
nix-shell --pure \
--arg config '{ allowUnfree = true; cudaSupport = true; }' \
--include nixpkgs=https://github.com/NixOS/nixpkgs/archive/f919877ef13f3278c3e2cb0256964a070143a74d.tar.gz \
--packages python313Packages.vllm \
--run "LD_LIBRARY_PATH=/run/opengl-driver/lib vllm --version"
```
f919877ef13f3278c3e2cb0256964a070143a74d CUDA also works:
```console
/nix/store/0xkyni1ik0pnqi3wlb3v666k3ap34qca-python3.13-torch-2.8.0/lib/python3.13/site-packages/torch/cuda/__init__.py:63: FutureWarning: The pynvml package is deprecated. Please install nvidia-ml-py instead. If you did not install pynvml directly, please report this to the maintainers of the package that installed pynvml for you.
  import pynvml  # type: ignore[import]
INFO 10-24 22:21:33 [__init__.py:225] Automatically detected platform cuda.
0.11.1rc2
```
