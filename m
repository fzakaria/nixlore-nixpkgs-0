From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optimum-onnx: undo dependency relaxation
Date: Sun, 22 Mar 2026 10:20:16 +0000
Message-ID: <502151.c4105951011@nixpkgs.nixlore.dev>
In-Reply-To: <502151@nixpkgs.nixlore.dev>
References: <502151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502151#issuecomment-4105951011
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I just tried to patch with:
>
> ```nix
>   postPatch = ''
>     substituteInPlace optimum/onnxruntime/modeling_seq2seq.py \
>       --replace-fail "AutoModelForVision2Seq" "AutoModelForImageTextToText"
>   '';
> ```
>
> just to run
>
> ```python
> >>> from optimum.onnxruntime import ORTModelForVision2Seq
> Traceback (most recent call last):
>   File "<python-input-0>", line 1, in <module>
>     from optimum.onnxruntime import ORTModelForVision2Seq
>   File "/nix/store/1gx9dlb0qfvznsc4m8jycdwvydg02iry-python3-3.13.12-env/lib/python3.13/site-packages/transformers/utils/import_utils.py", line 2096, in __getattr__
>     module = self._get_module(self._class_to_module[name])
>   File "/nix/store/1gx9dlb0qfvznsc4m8jycdwvydg02iry-python3-3.13.12-env/lib/python3.13/site-packages/transformers/utils/import_utils.py", line 2290, in _get_module
>     raise e
>   File "/nix/store/1gx9dlb0qfvznsc4m8jycdwvydg02iry-python3-3.13.12-env/lib/python3.13/site-packages/transformers/utils/import_utils.py", line 2288, in _get_module
>     return importlib.import_module("." + module_name, self.__name__)
>            ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/1gx9dlb0qfvznsc4m8jycdwvydg02iry-python3-3.13.12-env/lib/python3.13/importlib/__init__.py", line 88, in import_module
>     return _bootstrap._gcd_import(name[level:], package, level)
>            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/1gx9dlb0qfvznsc4m8jycdwvydg02iry-python3-3.13.12-env/lib/python3.13/site-packages/optimum/onnxruntime/modeling_seq2seq.py", line 40, in <module>
>     from optimum.exporters.onnx import main_export
>   File "/nix/store/1gx9dlb0qfvznsc4m8jycdwvydg02iry-python3-3.13.12-env/lib/python3.13/site-packages/transformers/utils/import_utils.py", line 2096, in __getattr__
>     module = self._get_module(self._class_to_module[name])
>   File "/nix/store/1gx9dlb0qfvznsc4m8jycdwvydg02iry-python3-3.13.12-env/lib/python3.13/site-packages/transformers/utils/import_utils.py", line 2290, in _get_module
>     raise e
>   File "/nix/store/1gx9dlb0qfvznsc4m8jycdwvydg02iry-python3-3.13.12-env/lib/python3.13/site-packages/transformers/utils/import_utils.py", line 2288, in _get_module
>     return importlib.import_module("." + module_name, self.__name__)
>            ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/1gx9dlb0qfvznsc4m8jycdwvydg02iry-python3-3.13.12-env/lib/python3.13/importlib/__init__.py", line 88, in import_module
>     return _bootstrap._gcd_import(name[level:], package, level)
>            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/1gx9dlb0qfvznsc4m8jycdwvydg02iry-python3-3.13.12-env/lib/python3.13/site-packages/optimum/exporters/onnx/__main__.py", line 28, in <module>
>     from optimum.exporters.onnx.convert import onnx_export_from_model
>   File "/nix/store/1gx9dlb0qfvznsc4m8jycdwvydg02iry-python3-3.13.12-env/lib/python3.13/site-packages/optimum/exporters/onnx/convert.py", line 30, in <module>
>     from transformers.modeling_utils import get_parameter_dtype
> ImportError: cannot import name 'get_parameter_dtype' from 'transformers.modeling_utils' (/nix/store/1gx9dlb0qfvznsc4m8jycdwvydg02iry-python3-3.13.12-env/lib/python3.13/site-packages/transformers/modeling_utils.py)
> >>>
> ```
>
> And it leads to yet another deprecated function. It should be upstreams responsibility to keep up with new versions put pinning versions is so easy in python that many just don't do it.
>
> If using transformers_4 is not an option then I'd close this PR because the effort to make a patch that goes beyond just renaming classes would be way above what I planned to do here.

Yes, this is very frustrating. The issue is that we can only have a single version of each package at a given time. This makes those incompatibilities extremely tedious to work with. Feel free to close the PR if you don't want to handle this one :)
