From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.12-outlines-1.2.3
Date: Wed, 17 Dec 2025 15:32:24 +0000
Message-ID: <471697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471697
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Tests fail when built with CUDA support.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
python3.12-outlines> ============================= test session starts ==============================
python3.12-outlines> platform linux -- Python 3.12.12, pytest-8.4.2, pluggy-1.6.0
python3.12-outlines> rootdir: /build/source
python3.12-outlines> configfile: pyproject.toml
python3.12-outlines> testpaths: tests
python3.12-outlines> plugins: anyio-4.11.0, asyncio-1.2.0, mock-3.15.1, hypothesis-6.136.9
python3.12-outlines> asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
python3.12-outlines> collected 499 items / 1 error / 60 deselected / 439 selected                   
python3.12-outlines> 
python3.12-outlines> ==================================== ERRORS ====================================
python3.12-outlines> _________ ERROR collecting tests/models/test_llamacpp_type_adapter.py __________
python3.12-outlines> /nix/store/g01zqn839fk4w7j664505kfflpi3x8k7-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/_ctypes_extensions.py:67: in load_shared_library
python3.12-outlines>     return ctypes.CDLL(str(lib_path), **cdll_args)  # type: ignore
python3.12-outlines>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.12-outlines> /nix/store/fdibxyh7xcmqrc172y78awzhxs292gq1-python3-3.12.12/lib/python3.12/ctypes/__init__.py:379: in __init__
python3.12-outlines>     self._handle = _dlopen(self._name, mode)
python3.12-outlines>                    ^^^^^^^^^^^^^^^^^^^^^^^^^
python3.12-outlines> E   OSError: libcuda.so.1: cannot open shared object file: No such file or directory
python3.12-outlines> 
python3.12-outlines> During handling of the above exception, another exception occurred:
python3.12-outlines> tests/models/test_llamacpp_type_adapter.py:4: in <module>
python3.12-outlines>     from llama_cpp import LogitsProcessorList
python3.12-outlines> /nix/store/g01zqn839fk4w7j664505kfflpi3x8k7-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/__init__.py:1: in <module>
python3.12-outlines>     from .llama_cpp import *
python3.12-outlines> /nix/store/g01zqn839fk4w7j664505kfflpi3x8k7-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/llama_cpp.py:38: in <module>
python3.12-outlines>     _lib = load_shared_library(_lib_base_name, _base_path)
python3.12-outlines>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.12-outlines> /nix/store/g01zqn839fk4w7j664505kfflpi3x8k7-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/_ctypes_extensions.py:69: in load_shared_library
python3.12-outlines>     raise RuntimeError(f"Failed to load shared library '{lib_path}': {e}")
python3.12-outlines> E   RuntimeError: Failed to load shared library '/nix/store/g01zqn839fk4w7j664505kfflpi3x8k7-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/lib/libllama.so': libcuda.so.1: cannot open shared object file: No such file or directory
python3.12-outlines> =========================== short test summary info ============================
python3.12-outlines> ERROR tests/models/test_llamacpp_type_adapter.py - RuntimeError: Failed to load shared library '/nix/store/g01zqn839fk4w7j664505kfflpi3x8k7-python3.12-llama-cpp-python-0.3.16/lib/python3.12/site-packages/llama_cpp/lib/libllama.so': libcuda.so.1: cannot open shared object file: No such file or directory
python3.12-outlines> !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
python3.12-outlines> ======================= 60 deselected, 1 error in 12.10s =======================
```
### Additional context

_No response_

### System metadata
```
╰─# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.61, NixOS, 25.11 (Xantusia), 25.11.20251215.c6f52eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(giulio): `""`
 - nixpkgs: `/nix/store/h804a5w2y4cqmzkrcgp37m8804ialqi4-source`
```
### Notify maintainers

@CertainLach

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/471697
