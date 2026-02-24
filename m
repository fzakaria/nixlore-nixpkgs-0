From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.srctools
Date: Tue, 24 Feb 2026 19:29:11 +0000
Message-ID: <493634.c3954277628@nixpkgs.nixlore.dev>
In-Reply-To: <493634@nixpkgs.nixlore.dev>
References: <493634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493634#issuecomment-3954277628
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail when relaxing deps & using `meson-python` 0.19.0, here's the build failure:
```
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/srctools-2.6.2
configfile: pyproject.toml
plugins: regressions-2.9.1, datadir-1.8.0
collecting ... ^Mcollecting 1585 items / 1 error                                                ^Mcollected 3619 items / 1 error                                                 

==================================== ERRORS ====================================
____ ERROR collecting src/pythoncapi-compat/tests/test_pythoncapi_compat.py ____
ImportError while importing test module '/build/srctools-2.6.2/src/pythoncapi-compat/tests/test_pythoncapi_compat.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
src/pythoncapi-compat/tests/test_pythoncapi_compat.py:24: in <module>
    from utils import run_command, command_stdout
E   ModuleNotFoundError: No module named 'utils'
=========================== short test summary info ============================
ERROR src/pythoncapi-compat/tests/test_pythoncapi_compat.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.82s ===============================
```
