From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] onnxruntime: 1.22.2 -> 1.23.1
Date: Wed, 14 Jan 2026 01:27:10 +0000
Message-ID: <450587.c3747278040@nixpkgs.nixlore.dev>
In-Reply-To: <450587@nixpkgs.nixlore.dev>
References: <450587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450587#issuecomment-3747278040
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The CUDA build is failing though:
>
> Downgrading `protobuf` to 21.12 (the version mentioned in [cmake/deps.txt](https://github.com/microsoft/onnxruntime/blob/a83fc4d58cb48eb68890dd689f94f28288cf2278/cmake/deps.txt#L40), seems to fix the CUDA build.

A three-year-old protobuf version? That's highly disappointing. https://protobuf.dev/support/version-support/#cpp

> When `fullProtobuf` is set to `true` (i.e. `onnxruntime_USE_FULL_PROTOBUF` is enabled), one of the tests fails:

Marking with `fullProtobuf` as broken quietly disables Frigate. Looking at Frigate right now.

After disabling `fullProtobuf` we're back here, where tensorflow-bin and onnxruntime introduce wildly different protobuf versions into the Python interpreter, leading to symbol overload and segfaults.
```pytb
frigate> pytest flags: -m pytest -k not\ \(test_plus_labelmap\)
frigate> ============================= test session starts ==============================
frigate> platform linux -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0
frigate> rootdir: /build/frigate-0.16.3-source
frigate> configfile: pyproject.toml
frigate> plugins: anyio-4.12.0, typeguard-4.4.4
frigate> collecting ... Fatal Python error: Segmentation fault
frigate> 
frigate> Current thread 0x00007ffff75f5740 (most recent call first):
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1325 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/nix/store/r1hdx7dy0hnwnzfqr6q720kkcmwj236x-python3.13-onnxruntime-1.23.2/lib/python3.13/site-packages/onnxruntime/capi/_pybind_state.py", line 32 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1023 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/nix/store/r1hdx7dy0hnwnzfqr6q720kkcmwj236x-python3.13-onnxruntime-1.23.2/lib/python3.13/site-packages/onnxruntime/__init__.py", line 24 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1023 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/build/frigate-0.16.3-source/frigate/util/model.py", line 9 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1023 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/build/frigate-0.16.3-source/frigate/detectors/plugins/onnx.py", line 12 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1023 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "<frozen importlib._bootstrap>", line 1387 in _gcd_import
frigate>   File "/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/importlib/__init__.py", line 88 in import_module
frigate>   File "/build/frigate-0.16.3-source/frigate/detectors/detector_types.py", line 25 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1023 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/build/frigate-0.16.3-source/frigate/detectors/__init__.py", line 4 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1023 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/build/frigate-0.16.3-source/frigate/config/__init__.py", line 1 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1023 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/build/frigate-0.16.3-source/frigate/api/auth.py", line 29 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1023 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/build/frigate-0.16.3-source/frigate/api/app.py", line 26 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1023 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap>", line 1415 in _handle_fromlist
frigate>   File "/build/frigate-0.16.3-source/frigate/api/fastapi_app.py", line 13 in <module>
frigate>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
frigate>   File "<frozen importlib._bootstrap_external>", line 1023 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "/build/frigate-0.16.3-source/frigate/test/http_api/base_http_test.py", line 11 in <module>
frigate>   File "/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/assertion/rewrite.py", line 186 in exec_module
frigate>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
frigate>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
frigate>   File "<frozen importlib._bootstrap>", line 1387 in _gcd_import
frigate>   File "/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/importlib/__init__.py", line 88 in import_module
frigate>   File "/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/pathlib.py", line 587 in import_path
frigate>   File "/nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/python.py", line 498 in importtestmodule
frigate> 
frigate> Extension modules: playhouse._sqlite_ext, greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_primitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_clocal, gevent._gevent_cqueue, _brotli, backports.zstd._zstd, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, _ruamel_yaml, markupsafe._speedups, _cffi_backend, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, google._upb._message, h5py._errors, h5py.defs, h5py._objects, h5py.h5, h5py.utils, h5py.h5t, h5py.h5s, h5py.h5ac, h5py.h5p, h5py.h5r, h5py._npystrings, h5py._proxy, h5py._conv, h5py.h5z, h5py.h5a, h5py.h5d, h5py.h5ds, h5py.h5g, h5py.h5i, h5py.h5o, h5py.h5f, h5py.h5fd, h5py.h5pl, h5py.h5l, h5py._selector, scipy._lib._ccallback_c, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, scipy.sparse._sparsetools, _csparsetools, _cyutility, scipy._cyutility, scipy.sparse._csparsetools, PIL._imaging (total: 66)
frigate> /nix/store/8b277lnn98fy2y89ms2p3z44wjp59shm-pytest-check-hook/nix-support/setup-hook: line 23:   545 Segmentation fault         (core dumped) /nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13 "${flagsArray[@]}"
```
