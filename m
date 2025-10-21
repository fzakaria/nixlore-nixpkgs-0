From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm
Date: Tue, 21 Oct 2025 11:33:47 +0000
Message-ID: <450190.c3426139458@nixpkgs.nixlore.dev>
In-Reply-To: <450190@nixpkgs.nixlore.dev>
References: <450190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450190#issuecomment-3426139458
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
[daniel@laptop:~/Source/nixpkgs]$ nix-build --pure https://github.com/NixOS/nixpkgs/archive/5e2a59a5b1a82f89f2c7e598302a9cacebb72a67.tar.gz --arg config '{ allowUnfree = true; cudaSupport = true; }' --attr python313Packages.vllm
/nix/store/i5bmplycjahrrgavnx0cy4mnvwd011yw-python3.13-vllm-0.11.0

[daniel@laptop:~/Source/nixpkgs]$ LD_LIBRARY_PATH=/run/opengl-driver/lib /nix/store/i5bmplycjahrrgavnx0cy4mnvwd011yw-python3.13-vllm-0.11.0/bin/vllm --version
/nix/store/0xkyni1ik0pnqi3wlb3v666k3ap34qca-python3.13-torch-2.8.0/lib/python3.13/site-packages/torch/cuda/__init__.py:63: FutureWarning: The pynvml package is deprecated. Please install nvidia-ml-py instead. If you did not install pynvml directly, please report this to the maintainers of the package that installed pynvml for you.
  import pynvml  # type: ignore[import]
INFO 10-21 12:33:12 [__init__.py:216] Automatically detected platform cuda.
0.11.0
```
