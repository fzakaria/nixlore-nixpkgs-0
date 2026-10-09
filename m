From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: 0.28.0 -> 0.29.0
Date: Fri, 09 Oct 2026 12:25:06 +0000
Message-ID: <571401.c6080829485@nixpkgs.nixlore.dev>
In-Reply-To: <571401@nixpkgs.nixlore.dev>
References: <571401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571401#issuecomment-6080829485
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `python313Packages.kserve`

All 4 failing tests currently fail due to:
```
E   ModuleNotFoundError: No module named 'vllm.entrypoints.openai.engine'
```
Relevant log:
```console
==================================== ERRORS ====================================
[31m[1m___________________ ERROR collecting test/test_dataplane.py ____________________[0m
ImportError while importing test module '/build/source/python/kserve/test/test_dataplane.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
test/test_dataplane.py:31: in <module>
    from kserve.protocol.rest.openai.types.openapi import (
kserve/protocol/rest/openai/__init__.py:16: in <module>
    from .openai_model import (
kserve/protocol/rest/openai/openai_model.py:22: in <module>
    from kserve.protocol.rest.openai.types import (
kserve/protocol/rest/openai/types/__init__.py:34: in <module>
    from vllm.entrypoints.openai.engine.protocol import (
E   ModuleNotFoundError: No module named 'vllm.entrypoints.openai.engine'
------------------------------- Captured stdout --------------------------------
WARNING 10-09 11:47:46 [importing.py:45] Triton is installed, but doesn't include CPU backend. Disabling Triton.
INFO 10-09 11:47:46 [importing.py:74] Triton is installed but 0 active driver(s) found (expected 1). Disabling Triton to prevent runtime errors.
INFO 10-09 11:47:46 [importing.py:98] Triton not installed or not compatible; certain GPU-related functions will not be available.
[31m[1m________________ ERROR collecting test/test_model_repository.py ________________[0m
ImportError while importing test module '/build/source/python/kserve/test/test_model_repository.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
test/test_model_repository.py:17: in <module>
    from kserve.protocol.rest.openai import (
kserve/protocol/rest/openai/__init__.py:16: in <module>
    from .openai_model import (
kserve/protocol/rest/openai/openai_model.py:22: in <module>
    from kserve.protocol.rest.openai.types import (
kserve/protocol/rest/openai/types/__init__.py:34: in <module>
    from vllm.entrypoints.openai.engine.protocol import (
E   ModuleNotFoundError: No module named 'vllm.entrypoints.openai.engine'
[31m[1m_______________ ERROR collecting test/test_openai_completion.py ________________[0m
ImportError while importing test module '/build/source/python/kserve/test/test_openai_completion.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
test/test_openai_completion.py:33: in <module>
    from kserve.protocol.rest.openai import (
kserve/protocol/rest/openai/__init__.py:16: in <module>
    from .openai_model import (
kserve/protocol/rest/openai/openai_model.py:22: in <module>
    from kserve.protocol.rest.openai.types import (
kserve/protocol/rest/openai/types/__init__.py:34: in <module>
    from vllm.entrypoints.openai.engine.protocol import (
E   ModuleNotFoundError: No module named 'vllm.entrypoints.openai.engine'
[31m[1m_________________ ERROR collecting test/test_openai_encoder.py _________________[0m
ImportError while importing test module '/build/source/python/kserve/test/test_openai_encoder.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
test/test_openai_encoder.py:20: in <module>
    from kserve.protocol.rest.openai import (
kserve/protocol/rest/openai/__init__.py:16: in <module>
    from .openai_model import (
kserve/protocol/rest/openai/openai_model.py:22: in <module>
    from kserve.protocol.rest.openai.types import (
kserve/protocol/rest/openai/types/__init__.py:34: in <module>
    from vllm.entrypoints.openai.engine.protocol import (
E   ModuleNotFoundError: No module named 'vllm.entrypoints.openai.engine'
```
