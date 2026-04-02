From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skl2onnx: 1.19.1 -> 1.20.0
Date: Thu, 02 Apr 2026 08:44:39 +0000
Message-ID: <505944.c4175664361@nixpkgs.nixlore.dev>
In-Reply-To: <505944@nixpkgs.nixlore.dev>
References: <505944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505944#issuecomment-4175664361
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the package because I couldn't import it on Python 3.14, but updating it doesn't fix it, and it also doesn't load on Python 3.13
```
  File "<python-input-0>", line 1, in <module>
    import skl2onnx
  File "/nix/store/imklsxvznml0h2cc4gji1hkcn5k5mvrq-python3-3.13.12-env/lib/python3.13/site-packages/skl2onnx/__init__.py", line 16, in <module>
    from .convert import convert_sklearn, to_onnx, wrap_as_onnx_mixin
  File "/nix/store/imklsxvznml0h2cc4gji1hkcn5k5mvrq-python3-3.13.12-env/lib/python3.13/site-packages/skl2onnx/convert.py", line 16, in <module>
    from . import operator_converters  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/imklsxvznml0h2cc4gji1hkcn5k5mvrq-python3-3.13.12-env/lib/python3.13/site-packages/skl2onnx/operator_converters/__init__.py", line 23, in <module>
    from . import gaussian_process
  File "/nix/store/imklsxvznml0h2cc4gji1hkcn5k5mvrq-python3-3.13.12-env/lib/python3.13/site-packages/skl2onnx/operator_converters/gaussian_process.py", line 16, in <module>
    from ..algebra.onnx_ops import (
    ...<18 lines>...
    )
ImportError: cannot import name 'OnnxArrayFeatureExtractor' from 'skl2onnx.algebra.onnx_ops' (/nix/store/imklsxvznml0h2cc4gji1hkcn5k5mvrq-python3-3.13.12-env/lib/python3.13/site-packages/skl2onnx/algebra/onnx_ops.py)
```
