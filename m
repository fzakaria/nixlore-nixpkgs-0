From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm
Date: Mon, 20 Oct 2025 13:14:20 +0000
Message-ID: <450190.c3422018982@nixpkgs.nixlore.dev>
In-Reply-To: <450190@nixpkgs.nixlore.dev>
References: <450190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450190#issuecomment-3422018982
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Install the vllm package from unstable nixpkgs. I also enable CUDA for that nixpkgs.

Not sure which exact commit hash you built from, maybe 91a8fee3aaf79348aa2dc1552a29fc1b786c5133? If so, a related issue was fixed in https://github.com/NixOS/nixpkgs/pull/448965.

> And I ran into another problem: `vllm` cannot detect the CUDA environment because it uses the bundled `nvidia-ml-py`, which cannot detect the CUTLASS library correctly on my machine.

Have you tried setting this env var?
```console
LD_LIBRARY_PATH=/run/opengl-driver/lib VLLM_LOGGING_LEVEL=DEBUG vllm --version
```

> Also, the `.nix` file [provides the wrong third-party dependency](https://github.com/NixOS/nixpkgs/blob/c9b6fb798541223bbb396d287d16f43520250518/pkgs/development/python-modules/vllm/default.nix#L38) called `pynvml`.

The `pynvml` deprecation warning stems from PyTorch:
```python
Python 3.13.7 (main, Aug 14 2025, 11:12:11) [GCC 14.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch
/nix/store/8z69g5gw3mrw2f97ixxgy74hyc7rsnxx-python3-3.13.7-env/lib/python3.13/site-packages/torch/cuda/__init__.py:63: FutureWarning: The pynvml package is deprecated. Please install nvidia-ml-py instead. If you did not install pynvml directly, please report this to the maintainers of the package that installed pynvml for you.
  import pynvml  # type: ignore[import]
```
