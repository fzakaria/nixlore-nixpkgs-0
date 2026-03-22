From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optimum-onnx: undo dependency relaxation
Date: Sun, 22 Mar 2026 09:43:57 +0000
Message-ID: <502151.c4105904276@nixpkgs.nixlore.dev>
In-Reply-To: <502151@nixpkgs.nixlore.dev>
References: <502151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502151#issuecomment-4105904276
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The traceback from the project that showed me this error indicated that the problem originates in optimum-onnx:
```python
Traceback (most recent call last):
  File "/nix/store/35ai9q1s3y48lw5m5xzkb6a1k4h809wy-pix2text-1.1.6/bin/.p2t-wrapped", line 6, in <module>
    from pix2text.cli import cli
  File "/nix/store/35ai9q1s3y48lw5m5xzkb6a1k4h809wy-pix2text-1.1.6/lib/python3.13/site-packages/pix2text/__init__.py", line 10, in <module>
    from .latex_ocr import LatexOCR
  File "/nix/store/35ai9q1s3y48lw5m5xzkb6a1k4h809wy-pix2text-1.1.6/lib/python3.13/site-packages/pix2text/latex_ocr.py", line 14, in <module>
    from optimum.onnxruntime import ORTModelForVision2Seq
  File "/nix/store/m5c4b8r6a2xnfrg1pvlwifhkhw6gzkxm-python3-3.13.12-env/lib/python3.13/site-packages/transformers/utils/import_utils.py", line 2096, in __getattr__
    module = self._get_module(self._class_to_module[name])
  File "/nix/store/m5c4b8r6a2xnfrg1pvlwifhkhw6gzkxm-python3-3.13.12-env/lib/python3.13/site-packages/transformers/utils/import_utils.py", line 2290, in _get_module
    raise e
  File "/nix/store/m5c4b8r6a2xnfrg1pvlwifhkhw6gzkxm-python3-3.13.12-env/lib/python3.13/site-packages/transformers/utils/import_utils.py", line 2288, in _get_module
    return importlib.import_module("." + module_name, self.__name__)
           ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/vrzdrnr9j3xmyiyqfhhghql73sjrmg7h-python3.13-optimum-onnx-0.1.0/lib/python3.13/site-packages/optimum/onnxruntime/modeling_seq2seq.py", line 25, in <module>
    from transformers import (
    ...<8 lines>...
    )
ImportError: cannot import name 'AutoModelForVision2Seq' from 'transformers' (/nix/store/m5c4b8r6a2xnfrg1pvlwifhkhw6gzkxm-python3-3.13.12-env/lib/python3.13/site-packages/transformers/__init__.py)
```
I am not nearly familiar enough with onnx and optimum to suggest a patch though.

Even without the project; just running `from optimum.onnxruntime import ORTModelForVision2Seq` in a fresh python shell does the same.
