From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.xarray: add pytest-xdist to speed up tests by 2x
Date: Tue, 23 Jun 2026 14:05:55 +0000
Message-ID: <534526.c4780081409@nixpkgs.nixlore.dev>
In-Reply-To: <534526@nixpkgs.nixlore.dev>
References: <534526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534526#issuecomment-4780081409
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed this helps - got `423.48s (0:07:03)` v.s `1474.08s (0:24:34)`. However, I got a failure which maybe is a flaky test:
```
=================================== FAILURES ===================================
_________________________ TestOps.test_all_nan_arrays __________________________
[gw2] linux -- Python 3.13.13 /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13
  + Exception Group Traceback (most recent call last):
  |   File "/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/runner.py", line 353, in from_call
  |     result: TResult | None = func()
  |                              ~~~~^^
  |   File "/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/runner.py", line 245, in <lambda>
  |     lambda: runtest_hook(item=item, **kwds),
  |             ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  |   File "/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512, in __call__
  |     return self._hookexec(self.name, self._hookimpls.copy(), kwargs, firstresult)
  |            ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  |   File "/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120, in _hookexec
  |     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
  |            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  |   File "/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 167, in _multicall
  |     raise exception
  |   File "/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 139, in _multicall
  |     teardown.throw(exception)
  |     ~~~~~~~~~~~~~~^^^^^^^^^^^
  |   File "/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/logging.py", line 850, in pytest_runtest_call
  |     yield
  |   File "/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 139, in _multicall
  |     teardown.throw(exception)
  |     ~~~~~~~~~~~~~~^^^^^^^^^^^
  |   File "/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/capture.py", line 900, in pytest_runtest_call
  |     return (yield)
  |             ^^^^^
  |   File "/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 139, in _multicall
  |     teardown.throw(exception)
  |     ~~~~~~~~~~~~~~^^^^^^^^^^^
  |   File "/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/skipping.py", line 268, in pytest_runtest_call
  |     return (yield)
  |             ^^^^^
  |   File "/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121, in _multicall
  |     res = hook_impl.function(*args)
  |   File "/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/unraisableexception.py", line 158, in pytest_runtest_call
  |     collect_unraisable(item.config)
  |     ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
  |   File "/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/unraisableexception.py", line 81, in collect_unraisable
  |     raise ExceptionGroup("multiple unraisable exception warnings", errors)
  | ExceptionGroup: multiple unraisable exception warnings (3 sub-exceptions)
  +-+---------------- 1 ----------------
    | Traceback (most recent call last):
    |   File "/nix/store/z24aklda3fi7yi8ckp3x1z51svkcwsw7-python3.13-llvmlite-0.46.0/lib/python3.13/site-packages/llvmlite/ir/values.py", line 1112, in __init__
    |     self.attributes = ArgumentAttributes()
    |                       ~~~~~~~~~~~~~~~~~~^^
    | ResourceWarning: unclosed <socket.socket fd=19, family=1, type=1, proto=0>
    | 
    | The above exception was the direct cause of the following exception:
    | 
    | Traceback (most recent call last):
    |   File "/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/unraisableexception.py", line 67, in collect_unraisable
    |     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    |     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | pytest.PytestUnraisableExceptionWarning: Exception ignored in: <socket.socket fd=19, family=1, type=1, proto=0>
    | Enable tracemalloc to get traceback where the object was allocated.
    | See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    +---------------- 2 ----------------
    | Traceback (most recent call last):
    |   File "/nix/store/z24aklda3fi7yi8ckp3x1z51svkcwsw7-python3.13-llvmlite-0.46.0/lib/python3.13/site-packages/llvmlite/ir/values.py", line 1112, in __init__
    |     self.attributes = ArgumentAttributes()
    |                       ~~~~~~~~~~~~~~~~~~^^
    | ResourceWarning: unclosed <socket.socket fd=18, family=1, type=1, proto=0>
    | 
    | The above exception was the direct cause of the following exception:
    | 
    | Traceback (most recent call last):
    |   File "/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/unraisableexception.py", line 67, in collect_unraisable
    |     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    |     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | pytest.PytestUnraisableExceptionWarning: Exception ignored in: <socket.socket fd=18, family=1, type=1, proto=0>
    | Enable tracemalloc to get traceback where the object was allocated.
    | See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    +---------------- 3 ----------------
    | Traceback (most recent call last):
    |   File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/asyncio/base_events.py", line 764, in __del__
    |     _warn(f"unclosed event loop {self!r}", ResourceWarning, source=self)
    |     ~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | ResourceWarning: unclosed event loop <_UnixSelectorEventLoop running=False closed=False debug=False>
    | 
    | The above exception was the direct cause of the following exception:
    | 
    | Traceback (most recent call last):
    |   File "/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/unraisableexception.py", line 67, in collect_unraisable
    |     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    |     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | pytest.PytestUnraisableExceptionWarning: Exception ignored in: <function BaseEventLoop.__del__ at 0x7ffff5558cc0>
    | Enable tracemalloc to get traceback where the object was allocated.
    | See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    +------------------------------------
=============================== warnings summary ===============================
xarray/tests/test_backends.py::TestNetCDF4ClassicViaH5NetCDFData::test_group_fails
  /nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored in: <function PickleableFileManager.__del__ at 0x7fff15746ac0>
  
  Traceback (most recent call last):
    File "/build/source/xarray/backends/file_manager.py", line 415, in __del__
      warnings.warn(
      ~~~~~~~~~~~~~^
          f"deallocating {self}, but file is not already closed. "
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      ...<2 lines>...
          stacklevel=2,
          ^^^^^^^^^^^^^
      )
      ^
  RuntimeWarning: deallocating <closed PickleableFileManager>, but file is not already closed. This may indicate a bug.
  
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

xarray/tests/test_dataarray.py::TestDataArray::test_fillna_extension_array[categorical]
xarray/tests/test_dataarray.py::TestDataArray::test_fillna_extension_array[categorical]
xarray/tests/test_dataarray.py::TestDataArray::test_fillna_extension_array_bad_val
xarray/tests/test_dataarray.py::TestDataArray::test_fillna_extension_array_bad_val
xarray/tests/test_dataset.py::TestDataset::test_fillna_extension_array[category]
xarray/tests/test_dataset.py::TestDataset::test_fillna_extension_array[category]
  /nix/store/v1h3mcx3kg3ymh95b3m3i5fliw2in545-python3.13-pandas-2.3.3/lib/python3.13/site-packages/pandas/core/dtypes/common.py:1663: DeprecationWarning: Data type alias 'a' was deprecated in NumPy 2.0. Use the 'S' alias instead.
    npdtype = np.dtype(dtype)

xarray/tests/test_dask.py: 12 warnings
  /nix/store/l59n6vzkswz23y6s4pr6cmv2p4dpd5f0-python3.13-numpy-2.4.4/lib/python3.13/site-packages/numpy/_core/numeric.py:475: RuntimeWarning: invalid value encountered in cast
    multiarray.copyto(res, fill_value, casting='unsafe')

xarray/tests/test_duck_array_wrapping.py::TestDataArrayMethods::test_astype[sparse]
  /nix/store/n16x1jdva8145227hm0dsncy88aqwfrv-python3.13-sparse-0.18.0/lib/python3.13/site-packages/sparse/numba_backend/_umath.py:618: RuntimeWarning: invalid value encountered in cast
    func_data = self.func(*func_args, dtype=self.dtype, **self.kwargs)

xarray/tests/test_duck_array_ops.py: 16 warnings
  /nix/store/cidyyjhrx1mci3726jffkqdcjs9mzazy-python3.13-dask-2026.3.0/lib/python3.13/site-packages/dask/array/core.py:5287: RuntimeWarning: overflow encountered in scalar add
    result = function(*args, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED xarray/tests/test_duck_array_ops.py::TestOps::test_all_nan_arrays - ExceptionGroup: multiple unraisable exception warnings (3 sub-exceptions)
= 1 failed, 18973 passed, 1902 skipped, 199 xfailed, 22 xpassed, 36 warnings in 423.48s (0:07:03) =
```
