From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.safetensors on CPUs without AVX2
Date: Sun, 12 Oct 2025 02:31:12 +0000
Message-ID: <451191.c3393853770@nixpkgs.nixlore.dev>
In-Reply-To: <451191@nixpkgs.nixlore.dev>
References: <451191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451191#issuecomment-3393853770
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to occur even when building from source manually
```
gavin in  cantaloupe in safetensors/bindings/python on  main [?] is 󰏗 v0.6.2-dev.0 via  v3.12.7 (.venv) via 󱘗 v1.90.0 via  impure (nix-shell-env) took 1m50s
❯ pytest
====================================================================================================== test session starts ======================================================================================================
platform linux -- Python 3.12.7, pytest-8.4.2, pluggy-1.6.0
benchmark: 5.1.0 (defaults: timer=time.perf_counter disable_gc=False min_rounds=5 min_time=0.000005 max_time=1.0 calibration_precision=10 warmup=False warmup_iterations=100000)
rootdir: /home/gavin/repos/safetensors/bindings/python
configfile: setup.cfg
plugins: hypothesis-6.140.3, benchmark-5.1.0, anyio-4.11.0
collecting 2 items                                                                                                                                                                                                              Fatal Python error: Illegal instruction

Current thread 0x00007ffff7f8d740 (most recent call first):
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 1289 in create_module
  File "<frozen importlib._bootstrap>", line 813 in module_from_spec
  File "<frozen importlib._bootstrap>", line 921 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 1415 in _handle_fromlist
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/paddle/base/core.py", line 267 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 995 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 1415 in _handle_fromlist
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/paddle/base/backward.py", line 28 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 995 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 1415 in _handle_fromlist
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/paddle/base/__init__.py", line 38 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 995 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/paddle/__init__.py", line 44 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 995 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/home/gavin/repos/safetensors/bindings/python/benches/test_paddle.py", line 6 in <module>
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/assertion/rewrite.py", line 186 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "<frozen importlib._bootstrap>", line 1387 in _gcd_import
  File "/nix/store/901c80rlps5q05bnjk1sj4zaz5k736nc-python3-3.12.7/lib/python3.12/importlib/__init__.py", line 90 in import_module
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/pathlib.py", line 587 in import_path
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/python.py", line 498 in importtestmodule
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/python.py", line 551 in _getobj
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/python.py", line 280 in obj
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/python.py", line 567 in _register_setup_module_fixture
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/python.py", line 554 in collect
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/runner.py", line 389 in collect
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/runner.py", line 344 in from_call
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/runner.py", line 391 in pytest_make_collect_report
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/runner.py", line 567 in collect_one_node
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/main.py", line 839 in _collect_one_node
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/main.py", line 974 in genitems
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/main.py", line 979 in genitems
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/main.py", line 979 in genitems
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/main.py", line 813 in perform_collect
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/main.py", line 353 in pytest_collection
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/main.py", line 342 in _main
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/main.py", line 289 in wrap_session
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/main.py", line 336 in pytest_cmdline_main
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/home/gavin/repos/safetensors/.venv/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/home/gavin/repos/safetensors/.venv/bin/pytest", line 8 in <module>

Extension modules: jaxlib.cpu_feature_guard, numpy._core._multiarray_umath, numpy._core._multiarray_tests, numpy.linalg._umath_linalg, msgpack._cmsgpack, yaml._yaml (total: 6)
Illegal instruction (core dumped)
```
