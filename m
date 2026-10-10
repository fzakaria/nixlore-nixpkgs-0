From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm-tt-plugin: init at 0.1.0-unstable-2026-10-09
Date: Sat, 10 Oct 2026 11:22:56 +0000
Message-ID: <569767.c6096978393@nixpkgs.nixlore.dev>
In-Reply-To: <569767@nixpkgs.nixlore.dev>
References: <569767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569767#issuecomment-6096978393
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
[nix-shell:~/.cache/nixpkgs-review/pr-569767-6]$ nix shell --impure --expr 'let pkgs = import ./nixpkgs { }; in pkgs.python313.withPackages (ps: [ ps.vllm ps.vllm-tt-plugin ])'

[julm@localhost:~/.cache/nixpkgs-review/pr-569767-6]$ vllm --version | grep -F -- '- tt -> vllm_tt_plugin.entrypoints:platform_plugin'
Traceback (most recent call last):
  File "/nix/store/5w5s4965dcmmi5z8mwh8y786gh8gdixp-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/_core/__init__.py", line 24, in <module>
    from . import multiarray
  File "/nix/store/5w5s4965dcmmi5z8mwh8y786gh8gdixp-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/_core/multiarray.py", line 11, in <module>
    from . import _multiarray_umath, overrides
  File "/nix/store/5w5s4965dcmmi5z8mwh8y786gh8gdixp-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/_core/overrides.py", line 6, in <module>
    from numpy._core._multiarray_umath import (
    ...<3 lines>...
    )
ModuleNotFoundError: No module named 'numpy._core._multiarray_umath'

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/2h68f1macjqq6h6ad3x27154ysmdlzll-python3.13-vllm-0.29.0/bin/.vllm-wrapped", line 6, in <module>
    from vllm.entrypoints.cli.main import main
  File "/nix/store/r9fkziblrzrl0w808lfdsh52s2nndhsd-python3-3.13.15-env/lib/python3.13/site-packages/vllm/__init__.py", line 14, in <module>
    import vllm.env_override  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/r9fkziblrzrl0w808lfdsh52s2nndhsd-python3-3.13.15-env/lib/python3.13/site-packages/vllm/env_override.py", line 87, in <module>
    import torch
  File "/nix/store/r9fkziblrzrl0w808lfdsh52s2nndhsd-python3-3.13.15-env/lib/python3.13/site-packages/torch/__init__.py", line 1934, in <module>
    from torch import storage as storage  # usort: skip
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/r9fkziblrzrl0w808lfdsh52s2nndhsd-python3-3.13.15-env/lib/python3.13/site-packages/torch/storage.py", line 27, in <module>
    import numpy as np
  File "/nix/store/5w5s4965dcmmi5z8mwh8y786gh8gdixp-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/__init__.py", line 109, in <module>
    from numpy.__config__ import show_config
  File "/nix/store/5w5s4965dcmmi5z8mwh8y786gh8gdixp-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/__config__.py", line 4, in <module>
    from numpy._core._multiarray_umath import (
    ...<3 lines>...
    )
  File "/nix/store/5w5s4965dcmmi5z8mwh8y786gh8gdixp-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/_core/__init__.py", line 85, in <module>
    raise ImportError(msg) from exc
ImportError:

IMPORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!

Importing the numpy C-extensions failed. This error can happen for
many reasons, often due to issues with your setup or how NumPy was
installed.
The following compiled module files exist, but seem incompatible
with with either python 'cpython-313' or the platform 'linux':

  * _multiarray_umath.cpython-314-x86_64-linux-gnu.so

We have compiled some common reasons and troubleshooting tips at:

    https://numpy.org/devdocs/user/troubleshooting-importerror.html

Please note and check the following:

  * The Python version is: Python 3.13 from "/nix/store/r9fkziblrzrl0w808lfdsh52s2nndhsd-python3-3.13.15-env/bin/python3.13"
  * The NumPy version is: "2.5.2"

and make sure that they are the versions you expect.

Please carefully study the information and documentation linked above.
This is unlikely to be a NumPy issue but will be caused by a bad install
or environment on your machine.

Original error was: No module named 'numpy._core._multiarray_umath'
```
