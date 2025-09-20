From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: frigate
Date: Sat, 20 Sep 2025 13:24:46 +0000
Message-ID: <444636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444636
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```shell
$ nix build github:nixos/nixpkgs/bbf0cc7cd282aac18cf7bdb08ca4661802c5c067#frigate
```
(bbf0cc7cd282aac18cf7bdb08ca4661802c5c067 is current master as of writing this).

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/430gl9m7kl880wxjv2w5ddp2k99gjl77-frigate-0.16.1-source
source root is frigate-0.16.1-source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "frigate-0.16.1-source/web/vite.config.ts"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/c054sv8yjy2r16hjaa84f3m0vfbanbfk-constants.patch
patching file frigate/comms/webpush.py
applying patch /nix/store/6j7xj47jirmvkw073wpiqrih66i6asnf-b86e6e484f64bd43b64d7adebe78671a7a426edb.patch
patching file frigate/data_processing/common/face/model.py
Hunk #1 succeeded at 9 with fuzz 2.
Hunk #2 succeeded at 170 (offset -2 lines).
Hunk #3 succeeded at 280 (offset -2 lines).
applying patch /nix/store/xpjx9qi0c9xvil610yb9qyg0hb1cxr1l-ffmpeg.patch
patching file frigate/config/camera/ffmpeg.py
Hunk #2 succeeded at 71 (offset 1 line).
patching file frigate/record/export.py
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/igrmg2i4lsparw579c71yjw575fj5z8x-frigate-0.16.1
checking for references to /build/ in /nix/store/igrmg2i4lsparw579c71yjw575fj5z8x-frigate-0.16.1...
patching script interpreter paths in /nix/store/igrmg2i4lsparw579c71yjw575fj5z8x-frigate-0.16.1
stripping (with command strip and flags -S -p) in  /nix/store/igrmg2i4lsparw579c71yjw575fj5z8x-frigate-0.16.1/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_plus_labelmap\)
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.12.11, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/frigate-0.16.1-source
configfile: pyproject.toml
plugins: anyio-4.10.0, typeguard-4.4.4
[1mcollecting ... [0mFatal Python error: Segmentation fault

Current thread 0x00007ffff7f84740 (most recent call first):
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 1293 in create_module
  File "<frozen importlib._bootstrap>", line 813 in module_from_spec
  File "<frozen importlib._bootstrap>", line 921 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/nix/store/bd7963iqzqyhrqi16gxn54s33ak0l1xb-python3.12-onnxruntime-1.22.2/lib/python3.12/site-packages/onnxruntime/capi/_pybind_state.py", line 32 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 999 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/nix/store/bd7963iqzqyhrqi16gxn54s33ak0l1xb-python3.12-onnxruntime-1.22.2/lib/python3.12/site-packages/onnxruntime/__init__.py", line 24 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 999 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/build/frigate-0.16.1-source/frigate/util/model.py", line 9 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 999 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/build/frigate-0.16.1-source/frigate/detectors/plugins/onnx.py", line 12 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 999 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "<frozen importlib._bootstrap>", line 1387 in _gcd_import
  File "/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90 in import_module
  File "/build/frigate-0.16.1-source/frigate/detectors/detector_types.py", line 25 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 999 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/build/frigate-0.16.1-source/frigate/detectors/__init__.py", line 4 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 999 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/build/frigate-0.16.1-source/frigate/config/__init__.py", line 1 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 999 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/build/frigate-0.16.1-source/frigate/api/auth.py", line 29 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 999 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/build/frigate-0.16.1-source/frigate/api/app.py", line 26 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 999 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 1415 in _handle_fromlist
  File "/build/frigate-0.16.1-source/frigate/api/fastapi_app.py", line 13 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 999 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/build/frigate-0.16.1-source/frigate/test/http_api/base_http_test.py", line 11 in <module>
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/assertion/rewrite.py", line 186 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "<frozen importlib._bootstrap>", line 1387 in _gcd_import
  File "/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90 in import_module
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/pathlib.py", line 587 in import_path
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/python.py", line 498 in importtestmodule
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/python.py", line 551 in _getobj
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/python.py", line 280 in obj
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/python.py", line 567 in _register_setup_module_fixture
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/python.py", line 554 in collect
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/runner.py", line 389 in collect
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/runner.py", line 344 in from_call
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/runner.py", line 391 in pytest_make_collect_report
  File "/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/runner.py", line 567 in collect_one_node
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 839 in _collect_one_node
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 974 in genitems
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 979 in genitems
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 979 in genitems
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 979 in genitems
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 979 in genitems
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 813 in perform_collect
  File "/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 353 in pytest_collection
  File "/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  ...

Extension modules: playhouse._sqlite_ext, greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_primitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_clocal, gevent._gevent_cqueue, _brotli, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, _ruamel_yaml, markupsafe._speedups, _cffi_backend, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, google._upb._message, h5py._errors, h5py.defs, h5py._objects, h5py.h5, h5py.utils, h5py.h5t, h5py.h5s, h5py.h5ac, h5py.h5p, h5py.h5r, h5py._npystrings, h5py._proxy, h5py._conv, h5py.h5z, h5py.h5a, h5py.h5d, h5py.h5ds, h5py.h5g, h5py.h5i, h5py.h5o, h5py.h5f, h5py.h5fd, h5py.h5pl, h5py.h5l, h5py._selector, scipy._lib._ccallback_c, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, scipy.sparse._sparsetools, _csparsetools, _cyutility, scipy._cyutility, scipy.sparse._csparsetools, PIL._imaging (total: 65)
/nix/store/g39sc31im41rn8zmsa76yrpjiqkxg1sw-pytest-check-hook/nix-support/setup-hook: line 23:   542 Segmentation fault         (core dumped) /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.6, NixOS, 25.11 (Xantusia), 25.11.20250911.40c7c33`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/2z4yzlm27caxbyk3nhqi3lsi4d3lv2xh-source`

### Notify maintainers

@mweinelt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/444636
