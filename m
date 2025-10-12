From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.safetensors on CPUs without AVX2
Date: Sun, 12 Oct 2025 01:07:30 +0000
Message-ID: <451191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451191
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```
nixos-rebuild dry-activate --flake github:Pandapip1/nixos#cantaloupe --print-build-logs
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.pkgsRocm.python3Packages.safetensors.x86_64-linux (Dependency failed?!)

### Relevant log output
```console
❯ nixos-rebuild dry-activate --flake github:Pandapip1/nixos#cantaloupe --print-build-logs
building the system configuration...
evaluation warning: undeclared Nixpkgs option set: config.allowUnfreePredicate
evaluation warning: undeclared Nixpkgs option set: config.allowlistedLicenses
evaluation warning: undeclared Nixpkgs option set: config.allowUnfreePredicate
evaluation warning: undeclared Nixpkgs option set: config.allowlistedLicenses
evaluation warning: undeclared Nixpkgs option set: config.allowUnfreePredicate
evaluation warning: undeclared Nixpkgs option set: config.allowlistedLicenses
python3.13-safetensors> Sourcing python-remove-tests-dir-hook
python3.13-safetensors> Sourcing python-catch-conflicts-hook.sh
python3.13-safetensors> Sourcing python-remove-bin-bytecode-hook.sh
python3.13-safetensors> Sourcing pypa-build-hook
python3.13-safetensors> Using pypaBuildPhase
python3.13-safetensors> Sourcing python-runtime-deps-check-hook
python3.13-safetensors> Using pythonRuntimeDepsCheckHook
python3.13-safetensors> Sourcing pypa-install-hook
python3.13-safetensors> Using pypaInstallPhase
python3.13-safetensors> Sourcing python-imports-check-hook.sh
python3.13-safetensors> Using pythonImportsCheckPhase
python3.13-safetensors> Sourcing python-namespaces-hook
python3.13-safetensors> Sourcing python-catch-conflicts-hook.sh
python3.13-safetensors> Sourcing pytest-check-hook
python3.13-safetensors> Using pytestCheckPhase
python3.13-safetensors> Running phase: unpackPhase
python3.13-safetensors> unpacking source archive /nix/store/w7i64gap62bm9ckg13kn6nj7zqs08mnx-source
python3.13-safetensors> source root is source/bindings/python
python3.13-safetensors> Executing cargoSetupPostUnpackHook
python3.13-safetensors> Finished cargoSetupPostUnpackHook
python3.13-safetensors> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/bindings/python/uv.lock"
python3.13-safetensors> Running phase: patchPhase
python3.13-safetensors> Executing cargoSetupPostPatchHook
python3.13-safetensors> Validating consistency between /build/source/bindings/python/Cargo.lock and /build/safetensors-0.6.2-vendor/Cargo.lock
python3.13-safetensors> Finished cargoSetupPostPatchHook
python3.13-safetensors> Running phase: updateAutotoolsGnuConfigScriptsPhase
python3.13-safetensors> Running phase: configurePhase
python3.13-safetensors> no configure script, doing nothing
python3.13-safetensors> Running phase: buildPhase
python3.13-safetensors> Executing maturinBuildHook
python3.13-safetensors> maturinBuildHook flags: --jobs=12 --offline --target x86_64-unknown-linux-gnu --manylinux off --strip --release --out /build/source/bindings/python/dist --interpreter python3.13
python3.13-safetensors> 🍹 Building a mixed python/rust project
python3.13-safetensors> 🔗 Found pyo3 bindings with abi3 support
python3.13-safetensors> 🐍 Not using a specific python interpreter
python3.13-safetensors> 📡 Using build options features, bindings from pyproject.toml
python3.13-safetensors>    Compiling target-lexicon v0.13.2
python3.13-safetensors>    Compiling proc-macro2 v1.0.95
python3.13-safetensors>    Compiling once_cell v1.21.3
python3.13-safetensors>    Compiling unicode-ident v1.0.18
python3.13-safetensors>    Compiling libc v0.2.174
python3.13-safetensors>    Compiling serde v1.0.219
python3.13-safetensors>    Compiling autocfg v1.5.0
python3.13-safetensors>    Compiling heck v0.5.0
python3.13-safetensors>    Compiling serde_json v1.0.140
python3.13-safetensors>    Compiling memchr v2.7.5
python3.13-safetensors>    Compiling itoa v1.0.15
python3.13-safetensors>    Compiling ryu v1.0.20
python3.13-safetensors>    Compiling indoc v2.0.6
python3.13-safetensors>    Compiling unindent v0.2.4
python3.13-safetensors>    Compiling memoffset v0.9.1
python3.13-safetensors>    Compiling quote v1.0.40
python3.13-safetensors>    Compiling pyo3-build-config v0.25.1
python3.13-safetensors>    Compiling syn v2.0.104
python3.13-safetensors>    Compiling memmap2 v0.9.5
python3.13-safetensors>    Compiling pyo3-macros-backend v0.25.1
python3.13-safetensors>    Compiling pyo3-ffi v0.25.1
python3.13-safetensors>    Compiling pyo3 v0.25.1
python3.13-safetensors>    Compiling serde_derive v1.0.219
python3.13-safetensors>    Compiling pyo3-macros v0.25.1
python3.13-safetensors>    Compiling safetensors v0.6.2 (/build/source/safetensors)
python3.13-safetensors>    Compiling safetensors-python v0.6.2 (/build/source/bindings/python)
python3.13-safetensors>     Finished `release` profile [optimized] target(s) in 24.51s
python3.13-safetensors> 🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
python3.13-safetensors> 📦 Built wheel for abi3 Python ≥ 3.8 to /build/source/bindings/python/dist/safetensors-0.6.2-cp38-abi3-linux_x86_64.whl
python3.13-safetensors> Finished maturinBuildHook
python3.13-safetensors> Running phase: pythonRuntimeDepsCheckHook
python3.13-safetensors> Executing pythonRuntimeDepsCheck
python3.13-safetensors> Checking runtime dependencies for safetensors-0.6.2-cp38-abi3-linux_x86_64.whl
python3.13-safetensors> Finished executing pythonRuntimeDepsCheck
python3.13-safetensors> Running phase: installPhase
python3.13-safetensors> Executing pypaInstallPhase
python3.13-safetensors> Successfully installed safetensors-0.6.2-cp38-abi3-linux_x86_64.whl
python3.13-safetensors> Finished executing pypaInstallPhase
python3.13-safetensors> Running phase: pythonOutputDistPhase
python3.13-safetensors> Executing pythonOutputDistPhase
python3.13-safetensors> Finished executing pythonOutputDistPhase
python3.13-safetensors> Running phase: fixupPhase
python3.13-safetensors> shrinking RPATHs of ELF executables and libraries in /nix/store/4mj7kpbbh25gg9a44nd3dhy5xca8wvf2-python3.13-safetensors-0.6.2
python3.13-safetensors> shrinking /nix/store/4mj7kpbbh25gg9a44nd3dhy5xca8wvf2-python3.13-safetensors-0.6.2/lib/python3.13/site-packages/safetensors/_safetensors_rust.abi3.so
python3.13-safetensors> checking for references to /build/ in /nix/store/4mj7kpbbh25gg9a44nd3dhy5xca8wvf2-python3.13-safetensors-0.6.2...
python3.13-safetensors> patching script interpreter paths in /nix/store/4mj7kpbbh25gg9a44nd3dhy5xca8wvf2-python3.13-safetensors-0.6.2
python3.13-safetensors> stripping (with command strip and flags -S -p) in  /nix/store/4mj7kpbbh25gg9a44nd3dhy5xca8wvf2-python3.13-safetensors-0.6.2/lib
python3.13-safetensors> shrinking RPATHs of ELF executables and libraries in /nix/store/vcrjc9qy6kqhs1mfhnywarqq1xwmzhkx-python3.13-safetensors-0.6.2-dist
python3.13-safetensors> checking for references to /build/ in /nix/store/vcrjc9qy6kqhs1mfhnywarqq1xwmzhkx-python3.13-safetensors-0.6.2-dist...
python3.13-safetensors> patching script interpreter paths in /nix/store/vcrjc9qy6kqhs1mfhnywarqq1xwmzhkx-python3.13-safetensors-0.6.2-dist
python3.13-safetensors> Executing pythonRemoveTestsDir
python3.13-safetensors> Finished executing pythonRemoveTestsDir
python3.13-safetensors> Running phase: installCheckPhase
python3.13-safetensors> no Makefile or custom installCheckPhase, doing nothing
python3.13-safetensors> Running phase: pythonCatchConflictsPhase
python3.13-safetensors> Running phase: pythonRemoveBinBytecodePhase
python3.13-safetensors> Running phase: pythonImportsCheckPhase
python3.13-safetensors> Executing pythonImportsCheckPhase
python3.13-safetensors> Check whether the following modules can be imported: safetensors
python3.13-safetensors> Running phase: pytestCheckPhase
python3.13-safetensors> Executing pytestCheckPhase
python3.13-safetensors> pytest flags: -m pytest tests --ignore-glob=tests/test_flax_comparison.py --ignore-glob=tests/test_paddle_comparison.py --ignore-glob=tests/test_tf_comparison.py -k not\ \(test_odd_dtype_fp4\)\ and\ not\ \(test_file_not_found\)\ and\ not\ \(test_numpy_slice\)
python3.13-safetensors> ============================= test session starts ==============================
python3.13-safetensors> platform linux -- Python 3.13.7, pytest-8.4.1, pluggy-1.6.0
python3.13-safetensors> rootdir: /build/source/bindings/python
python3.13-safetensors> configfile: setup.cfg
python3.13-safetensors> plugins: hypothesis-6.136.9
python3.13-safetensors> collecting ... Fatal Python error: Illegal instruction
python3.13-safetensors>
python3.13-safetensors> Current thread 0x00007ffff7e9c740 (most recent call first):
python3.13-safetensors>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
python3.13-safetensors>   File "<frozen importlib._bootstrap_external>", line 1320 in create_module
python3.13-safetensors>   File "<frozen importlib._bootstrap>", line 813 in module_from_spec
python3.13-safetensors>   File "<frozen importlib._bootstrap>", line 921 in _load_unlocked
python3.13-safetensors>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
python3.13-safetensors>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
python3.13-safetensors>   File "/nix/store/sfkhn9ifkr9r2cj8df9ylznd2d2w3m5x-python3.13-torch-2.8.0/lib/python3.13/site-packages/torch/__init__.py", line 416 in <module>
python3.13-safetensors>   File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
python3.13-safetensors>   File "<frozen importlib._bootstrap_external>", line 1026 in exec_module
python3.13-safetensors>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
python3.13-safetensors>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
python3.13-safetensors>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
python3.13-safetensors>   File "/build/source/bindings/python/tests/test_pt_comparison.py", line 4 in <module>
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/assertion/rewrite.py", line 186 in exec_module
python3.13-safetensors>   File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
python3.13-safetensors>   File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
python3.13-safetensors>   File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
python3.13-safetensors>   File "<frozen importlib._bootstrap>", line 1387 in _gcd_import
python3.13-safetensors>   File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/importlib/__init__.py", line 88 in import_module
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/pathlib.py", line 587 in import_path
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/python.py", line 498 in importtestmodule
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/python.py", line 551 in _getobj
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/python.py", line 280 in obj
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/python.py", line 567 in _register_setup_module_fixture
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/python.py", line 554 in collect
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/runner.py", line 389 in collect
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/runner.py", line 344 in from_call
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/runner.py", line 391 in pytest_make_collect_report
python3.13-safetensors>   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
python3.13-safetensors>   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
python3.13-safetensors>   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/runner.py", line 567 in collect_one_node
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 839 in _collect_one_node
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 974 in genitems
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 979 in genitems
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 813 in perform_collect
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 353 in pytest_collection
python3.13-safetensors>   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
python3.13-safetensors>   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
python3.13-safetensors>   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 342 in _main
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 289 in wrap_session
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 336 in pytest_cmdline_main
python3.13-safetensors>   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
python3.13-safetensors>   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
python3.13-safetensors>   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
python3.13-safetensors>   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
python3.13-safetensors>   File "<frozen runpy>", line 88 in _run_code
python3.13-safetensors>   File "<frozen runpy>", line 198 in _run_module_as_main
python3.13-safetensors>
python3.13-safetensors> Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg (total: 2)
python3.13-safetensors> /nix/store/zycbp85r8hvm2mpdaginn4076bxik62x-pytest-check-hook/nix-support/setup-hook: line 23:   965 Illegal instruction        (core dumped) /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13 "${flagsArray[@]}"
error: Cannot build '/nix/store/38hs3zap4kbqc101n1wdijmxm7gyfp3j-python3.13-safetensors-0.6.2.drv'.
       Reason: builder failed with exit code 132.
       Output paths:
         /nix/store/4mj7kpbbh25gg9a44nd3dhy5xca8wvf2-python3.13-safetensors-0.6.2
         /nix/store/vcrjc9qy6kqhs1mfhnywarqq1xwmzhkx-python3.13-safetensors-0.6.2-dist
       Last 25 log lines:
       >   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
       >   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/runner.py", line 567 in collect_one_node
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 839 in _collect_one_node
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 974 in genitems
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 979 in genitems
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 813 in perform_collect
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 353 in pytest_collection
       >   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
       >   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
       >   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 342 in _main
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 289 in wrap_session
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 336 in pytest_cmdline_main
       >   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
       >   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
       >   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
       >   File "<frozen runpy>", line 88 in _run_code
       >   File "<frozen runpy>", line 198 in _run_module_as_main
       >
       > Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg (total: 2)
       > /nix/store/zycbp85r8hvm2mpdaginn4076bxik62x-pytest-check-hook/nix-support/setup-hook: line 23:   965 Illegal instruction        (core dumped) /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13 "${flagsArray[@]}"
       For full logs, run:
         nix log /nix/store/38hs3zap4kbqc101n1wdijmxm7gyfp3j-python3.13-safetensors-0.6.2.drv
error: Cannot build '/nix/store/c4b7z3if7g6vf85ilzpzixdiizdz3zc3-python3.13-accelerate-1.10.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ibpb7q6n9dc8mgg505k6fkfycav825zp-python3.13-accelerate-1.10.1-dist
         /nix/store/q6bhj1id12cz50ja1m75750pybxbp8wr-python3.13-accelerate-1.10.1
error: Cannot build '/nix/store/1s2rgysgrj44vdh14g97n4a1l1778lxn-python3.13-transformers-4.56.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/q2pkn9433yy0bss88kr141fvwyd13q6p-python3.13-transformers-4.56.2-dist
         /nix/store/ra3ylcjkpa7x24awrvcaflm7i5m6vy06-python3.13-transformers-4.56.2
error: Cannot build '/nix/store/m16hwcyyaxyhmh4cv1j491agyr7b78r2-open-webui-0.6.32.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3ck3awzz74rv7pmsm180s73zlgjssijm-open-webui-0.6.32
         /nix/store/qf8xmixmhv29skfq30fy18k5a1wk7i8n-open-webui-0.6.32-dist
error: Cannot build '/nix/store/fmsccj468qfk24wf705v9iw33fi8yf7c-unit-open-webui.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0vzrw1n976jq15m3fhdjbk0phbg0qiqm-unit-open-webui.service
error: Cannot build '/nix/store/hjrab1diivdv1fa7k7sx5md8pmip0cl7-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/317qpkqzws1zayhi2b9ajg0857ggwpn5-system-units
error: Cannot build '/nix/store/nhijxq5li9abi790yx1h70g68ih5xw4f-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/asyrpyccdk5x3inmy14s4v2vkaz8ibn1-etc
error: Cannot build '/nix/store/knnf0m4y78ls18n1icm1xdyfxl3y96fx-nixos-system-cantaloupe-25.11.20251002.7df7ff7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/020mhmjbb3gq4kynj3ar40czjcmr1glx-nixos-system-cantaloupe-25.11.20251002.7df7ff7
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths 'github:Pandapip1/nixos#nixosConfigurations."cantaloupe".config.system.build.toplevel' --print-build-logs --no-link' returned non-zero exit status 1.
```
### Additional context

Might be related to #450941

This only fails on my server, attempting to build on my laptop with AVX2 succeedsL
```
❯ nix log /nix/store/vcrjc9qy6kqhs1mfhnywarqq1xwmzhkx-python3.13-safetensors-0.6.2-dist | tee /dev/null
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/w7i64gap62bm9ckg13kn6nj7zqs08mnx-source
source root is source/bindings/python
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/bindings/python/uv.lock"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/bindings/python/Cargo.lock and /build/safetensors-0.6.2-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing maturinBuildHook
maturinBuildHook flags: --jobs=8 --offline --target x86_64-unknown-linux-gnu --manylinux off --strip --release --out /build/source/bindings/python/dist --interpreter python3.13
🍹 Building a mixed python/rust project
🔗 Found pyo3 bindings with abi3 support
🐍 Not using a specific python interpreter
📡 Using build options features, bindings from pyproject.toml
   Compiling target-lexicon v0.13.2
   Compiling once_cell v1.21.3
   Compiling proc-macro2 v1.0.95
   Compiling unicode-ident v1.0.18
   Compiling libc v0.2.174
   Compiling autocfg v1.5.0
   Compiling serde v1.0.219
   Compiling heck v0.5.0
   Compiling serde_json v1.0.140
   Compiling itoa v1.0.15
   Compiling memchr v2.7.5
   Compiling ryu v1.0.20
   Compiling unindent v0.2.4
   Compiling memoffset v0.9.1
   Compiling indoc v2.0.6
   Compiling quote v1.0.40
   Compiling pyo3-build-config v0.25.1
   Compiling syn v2.0.104
   Compiling memmap2 v0.9.5
   Compiling pyo3-ffi v0.25.1
   Compiling pyo3-macros-backend v0.25.1
   Compiling pyo3 v0.25.1
   Compiling serde_derive v1.0.219
   Compiling pyo3-macros v0.25.1
   Compiling safetensors v0.6.2 (/build/source/safetensors)
   Compiling safetensors-python v0.6.2 (/build/source/bindings/python)
    Finished `release` profile [optimized] target(s) in 22.34s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Built wheel for abi3 Python ≥ 3.8 to /build/source/bindings/python/dist/safetensors-0.6.2-cp38-abi3-linux_x86_64.whl
Finished maturinBuildHook
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for safetensors-0.6.2-cp38-abi3-linux_x86_64.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed safetensors-0.6.2-cp38-abi3-linux_x86_64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/4mj7kpbbh25gg9a44nd3dhy5xca8wvf2-python3.13-safetensors-0.6.2
shrinking /nix/store/4mj7kpbbh25gg9a44nd3dhy5xca8wvf2-python3.13-safetensors-0.6.2/lib/python3.13/site-packages/safetensors/_safetensors_rust.abi3.so
checking for references to /build/ in /nix/store/4mj7kpbbh25gg9a44nd3dhy5xca8wvf2-python3.13-safetensors-0.6.2...
patching script interpreter paths in /nix/store/4mj7kpbbh25gg9a44nd3dhy5xca8wvf2-python3.13-safetensors-0.6.2
stripping (with command strip and flags -S -p) in  /nix/store/4mj7kpbbh25gg9a44nd3dhy5xca8wvf2-python3.13-safetensors-0.6.2/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/vcrjc9qy6kqhs1mfhnywarqq1xwmzhkx-python3.13-safetensors-0.6.2-dist
checking for references to /build/ in /nix/store/vcrjc9qy6kqhs1mfhnywarqq1xwmzhkx-python3.13-safetensors-0.6.2-dist...
patching script interpreter paths in /nix/store/vcrjc9qy6kqhs1mfhnywarqq1xwmzhkx-python3.13-safetensors-0.6.2-dist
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
Check whether the following modules can be imported: safetensors
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest tests --ignore-glob=tests/test_flax_comparison.py --ignore-glob=tests/test_paddle_comparison.py --ignore-glob=tests/test_tf_comparison.py -k not\ \(test_odd_dtype_fp4\)\ and\ not\ \(test_file_not_found\)\ and\ not\ \(test_numpy_slice\)
============================= test session starts ==============================
platform linux -- Python 3.13.7, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source/bindings/python
configfile: setup.cfg
plugins: hypothesis-6.136.9
collected 61 items / 3 deselected / 58 selected

tests/test_handle.py .s.                                                 [  5%]
tests/test_mlx_comparison.py sss                                         [ 10%]
tests/test_pt_comparison.py s..sss...s.....s.sss....                     [ 51%]
tests/test_pt_model.py .............                                     [ 74%]
tests/test_simple.py ...............                                     [100%]

================= 45 passed, 13 skipped, 3 deselected in 2.63s =================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
@nix { "action": "setPhase", "phase": "pytestcachePhase" }
Running phase: pytestRemoveBytecodePhase
@nix { "action": "setPhase", "phase": "pytestRemoveBytecodePhase" }
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOwOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@bcdarwin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/451191
