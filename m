From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm
Date: Tue, 21 Oct 2025 10:21:33 +0000
Message-ID: <450190.c3425832134@nixpkgs.nixlore.dev>
In-Reply-To: <450190@nixpkgs.nixlore.dev>
References: <450190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450190#issuecomment-3425832134
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [The file](https://github.com/NixOS/nixpkgs/blob/91a8fee3aaf79348aa2dc1552a29fc1b786c5133/pkgs/development/python-modules/vllm/default.nix) still provides CUTLASS v4.0.0 to FlashMLA. Why would this solve the issue?

That version of the derivation from initial upgrade to 0.11.0 is outdated and known to be broken.

> I don't see why this is related, and I think we should provide `nvidia-ml-py` as required. Could you expand more?

You said you ran into "another problem", that vLLM couldn't detect the CUDA environment, _have you_ tried using the env var `LD_LIBRARY_PATH=/run/opengl-driver/lib`?

> I'm on [0b4defa](https://github.com/NixOS/nixpkgs/commit/0b4defa2584313f3b781240b29d61f6f9f7e0df3), which has the same broken `.nix` file. I don't see anything that solves this issue

Nixpkgs `master` at commit hash 0b4defa2584313f3b781240b29d61f6f9f7e0df3 (2025-10-09 19:42:10 +0000) is also now outdated, but builds for me:

```console
[daniel@laptop:~/Source/nixpkgs]$ nix-build --pure https://github.com/NixOS/nixpkgs/archive/0b4defa2584313f3b781240b29d61f6f9f7e0df3.tar.gz --arg config '{ allowUnfree = true; cudaSupport = true; }' --attr python313Packages.vllm
/nix/store/6h5zgjxkpyykvvr32gizyny82bl3irww-python3.13-vllm-0.11.0

[daniel@laptop:~/Source/nixpkgs]$ /nix/store/6h5zgjxkpyykvvr32gizyny82bl3irww-python3.13-vllm-0.11.0/
bin/         lib/         nix-support/ 

[daniel@laptop:~/Source/nixpkgs]$ /nix/store/6h5zgjxkpyykvvr32gizyny82bl3irww-python3.13-vllm-0.11.0/bin/
vllm           .vllm-wrapped  

[daniel@laptop:~/Source/nixpkgs]$ LD_LIBRARY_PATH=/run/opengl-driver/lib /nix/store/6h5zgjxkpyykvvr32gizyny82bl3irww-python3.13-vllm-0.11.0/bin/vllm --help
/nix/store/0xkyni1ik0pnqi3wlb3v666k3ap34qca-python3.13-torch-2.8.0/lib/python3.13/site-packages/torch/cuda/__init__.py:63: FutureWarning: The pynvml package is deprecated. Please install nvidia-ml-py instead. If you did not install pynvml directly, please report this to the maintainers of the package that installed pynvml for you.
  import pynvml  # type: ignore[import]
INFO 10-21 11:15:51 [__init__.py:216] Automatically detected platform cuda.
usage: vllm [-h] [-v] {chat,complete,serve,bench,collect-env,run-batch} ...

vLLM CLI

positional arguments:
  {chat,complete,serve,bench,collect-env,run-batch}
    chat                Generate chat completions via the running API server.
    complete            Generate text completions based on the given prompt via the running API server.
    collect-env         Start collecting environment information.
    run-batch           Run batch prompts and write results to file.

options:
  -h, --help            show this help message and exit
  -v, --version         show program's version number and exit

For full list:            vllm [subcommand] --help=all
For a section:            vllm [subcommand] --help=ModelConfig    (case-insensitive)
For a flag:               vllm [subcommand] --help=max-model-len  (_ or - accepted)
Documentation:            https://docs.vllm.ai
```

> I'll build it again to prove it.

I'd be delighted for you to do so. If you can provide a reproducible build failure with logs I'll reopen the issue. Best of luck.
