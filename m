From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wgpu-py: 0.31.0 -> 0.31.1, python3Packages.rendercanvas: 2.5.2 -> 2.6.3
Date: Mon, 29 Jun 2026 05:49:46 +0000
Message-ID: <536378.r4589187055@nixpkgs.nixlore.dev>
In-Reply-To: <536378@nixpkgs.nixlore.dev>
References: <536378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536378#pullrequestreview-4589187055
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example fails to start on Linux:
```
Traceback (most recent call last):
  File "/nix/store/sddja4n565wa1gl6rrcg3v4q59h51f41-python3.14-numpy-2.4.4/lib/python3.14/site-packages/numpy/_core/__init__.py", line 24, in <module>
    from . import multiarray
  File "/nix/store/sddja4n565wa1gl6rrcg3v4q59h51f41-python3.14-numpy-2.4.4/lib/python3.14/site-packages/numpy/_core/multiarray.py", line 11, in <module>
    from . import _multiarray_umath, overrides
  File "/nix/store/sddja4n565wa1gl6rrcg3v4q59h51f41-python3.14-numpy-2.4.4/lib/python3.14/site-packages/numpy/_core/overrides.py", line 6, in <module>
    from numpy._core._multiarray_umath import (
    ...<3 lines>...
    )
ModuleNotFoundError: No module named 'numpy._core._multiarray_umath'

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/90akixc4q0s1qq33aahnif3g3jhrywwq-source/examples/triangle.py", line 23, in <module>
    from rendercanvas.auto import RenderCanvas, loop
  File "/nix/store/c8qc9mvg9phvzh25ca9dw1k5lpl0s9di-python3.14-rendercanvas-2.6.3/lib/python3.14/site-packages/rendercanvas/__init__.py", line 10, in <module>
    from . import contexts
  File "/nix/store/c8qc9mvg9phvzh25ca9dw1k5lpl0s9di-python3.14-rendercanvas-2.6.3/lib/python3.14/site-packages/rendercanvas/contexts/__init__.py", line 2, in <module>
    from .bitmapcontext import *  # noqa: F403
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/c8qc9mvg9phvzh25ca9dw1k5lpl0s9di-python3.14-rendercanvas-2.6.3/lib/python3.14/site-packages/rendercanvas/contexts/bitmapcontext.py", line 3, in <module>
    import numpy as np
  File "/nix/store/sddja4n565wa1gl6rrcg3v4q59h51f41-python3.14-numpy-2.4.4/lib/python3.14/site-packages/numpy/__init__.py", line 112, in <module>
    from numpy.__config__ import show_config
  File "/nix/store/sddja4n565wa1gl6rrcg3v4q59h51f41-python3.14-numpy-2.4.4/lib/python3.14/site-packages/numpy/__config__.py", line 4, in <module>
    from numpy._core._multiarray_umath import (
    ...<3 lines>...
    )
  File "/nix/store/sddja4n565wa1gl6rrcg3v4q59h51f41-python3.14-numpy-2.4.4/lib/python3.14/site-packages/numpy/_core/__init__.py", line 85, in <module>
    raise ImportError(msg) from exc
ImportError:

IMPORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!

Importing the numpy C-extensions failed. This error can happen for
many reasons, often due to issues with your setup or how NumPy was
installed.
The following compiled module files exist, but seem incompatible
with with either python 'cpython-313' or the platform 'linux':

  * _multiarray_umath.cpython-314-x86_64-linux-gnu.so
```
