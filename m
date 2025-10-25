From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: fix Blackwell support
Date: Sat, 25 Oct 2025 12:33:42 +0000
Message-ID: <455364.c3446652179@nixpkgs.nixlore.dev>
In-Reply-To: <455364@nixpkgs.nixlore.dev>
References: <455364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455364#issuecomment-3446652179
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.13 builds
```console
$ nix-build --pure --arg config '{ allowUnfree = true; cudaSupport = true; }' --attr python313Packages.vllm
/nix/store/dbi70r38mmy770sn7bz9njg2fl8yzmsh-python3.13-vllm-0.11.0
```
with basic functionality
```console
$ LD_LIBRARY_PATH=/run/opengl-driver/lib /nix/store/dbi70r38mmy770sn7bz9njg2fl8yzmsh-python3.13-vllm-0.11.0/bin/vllm --version
/nix/store/jr4zhylx270f3ly7y9m1wlnr9x700ka2-python3.13-torch-2.8.0/lib/python3.13/site-packages/torch/cuda/__init__.py:63: FutureWarning: The pynvml package is deprecated. Please install nvidia-ml-py instead. If you did not install pynvml directly, please report this to the maintainers of the package that installed pynvml for you.
  import pynvml  # type: ignore[import]
INFO 10-25 13:31:04 [__init__.py:216] Automatically detected platform cuda.
0.11.0
```
