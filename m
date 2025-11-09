From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gliner: 0.2.21 -> 0.2.22
Date: Sun, 09 Nov 2025 18:19:24 +0000
Message-ID: <448651.c3508655490@nixpkgs.nixlore.dev>
In-Reply-To: <448651@nixpkgs.nixlore.dev>
References: <448651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448651#issuecomment-3508655490
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason I get
```
Check whether the following modules can be imported: gliner
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1027, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/4yx5zzy4awyl1bb32inx94520amn5a8z-python3.13-gliner-0.2.22/lib/python3.13/site-packages/gliner/__init__.py", line 3, in <module>
    from .model import GLiNER
  File "/nix/store/4yx5zzy4awyl1bb32inx94520amn5a8z-python3.13-gliner-0.2.22/lib/python3.13/site-packages/gliner/model.py", line 25, in <module>
    from .modeling.base import BaseModel, SpanModel, TokenModel
  File "/nix/store/4yx5zzy4awyl1bb32inx94520amn5a8z-python3.13-gliner-0.2.22/lib/python3.13/site-packages/gliner/modeling/base.py", line 13, in <module>
    from .encoder import Encoder, BiEncoder
  File "/nix/store/4yx5zzy4awyl1bb32inx94520amn5a8z-python3.13-gliner-0.2.22/lib/python3.13/site-packages/gliner/modeling/encoder.py", line 36, in <module>
    from transformers import DebertaV2Model
  File "<frozen importlib._bootstrap>", line 1412, in _handle_fromlist
  File "/nix/store/3sfspqg8jrdhsgkvnrdd52zv5rr6jkwx-python3.13-transformers-4.57.1/lib/python3.13/site-packages/transformers/utils/import_utils.py", line 2317, in __getattr__
    module = self._get_module(self._class_to_module[name])
  File "/nix/store/3sfspqg8jrdhsgkvnrdd52zv5rr6jkwx-python3.13-transformers-4.57.1/lib/python3.13/site-packages/transformers/utils/import_utils.py", line 2347, in _get_module
    raise e
  File "/nix/store/3sfspqg8jrdhsgkvnrdd52zv5rr6jkwx-python3.13-transformers-4.57.1/lib/python3.13/site-packages/transformers/utils/import_utils.py", line 2345, in _get_module
    return importlib.import_module("." + module_name, self.__name__)
           ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3sfspqg8jrdhsgkvnrdd52zv5rr6jkwx-python3.13-transformers-4.57.1/lib/python3.13/site-packages/transformers/models/deberta_v2/modeling_deberta_v2.py", line 105, in <module>
    @torch.jit.script
     ^^^^^^^^^^^^^^^^
  File "/nix/store/9fdbg2zsy8rcmbgf3jiz1zvbqabild3f-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/jit/_script.py", line 1437, in script
    ret = _script_impl(
        obj=obj,
    ...<3 lines>...
        example_inputs=example_inputs,
    )
  File "/nix/store/9fdbg2zsy8rcmbgf3jiz1zvbqabild3f-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/jit/_script.py", line 1205, in _script_impl
    ast = get_jit_def(obj, obj.__name__)
  File "/nix/store/9fdbg2zsy8rcmbgf3jiz1zvbqabild3f-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/jit/frontend.py", line 333, in get_jit_def
    parsed_def = parse_def(fn) if not isinstance(fn, _ParsedDef) else fn
                 ~~~~~~~~~^^^^
  File "/nix/store/9fdbg2zsy8rcmbgf3jiz1zvbqabild3f-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/_sources.py", line 127, in parse_def
    py_ast = ast.parse(dedent_src)
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/ast.py", line 50, in parse
    return compile(source, filename, mode, flags,
                   _feature_version=feature_version, optimize=optimize)
  File "<unknown>", line 3
    def c2p_dynamic_expand(c2p_pos, query_layer, relative_pos):
                                                               ^
IndentationError: expected an indented block after function definition on line 3
```
~I guess this might come from https://github.com/NixOS/nixpkgs/pull/456704 though.~ I'll run `git bisect`.
