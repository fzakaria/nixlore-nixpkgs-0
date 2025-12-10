From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: transition from pytestFlagsArray (2nd round)
Date: Wed, 10 Dec 2025 10:09:32 +0000
Message-ID: <452102.rc2606008034@nixpkgs.nixlore.dev>
In-Reply-To: <452102.rc2430850941@nixpkgs.nixlore.dev>
References: <452102@nixpkgs.nixlore.dev> <452102.rc2430850941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452102#discussion_r2606008034
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -290,7 +290,7 @@ buildPythonPackage {
>    ++ optional-dependencies.api
>    ++ optional-dependencies.similarity;
>  
> -  pytestFlagsArray = [
> +  enabledTestPaths = [
>      "test/python/*"

@happysalada I found three extra errors (`ImportError`) after allowing pytest to discover sub-directory tests (using the above `--override-ini=python_files=test*.py` trick).

Do you mean to exclude all sub-directory tests? If not, you need to fix the package tests or ignore tests that doesn't work.

@dotlambda Could we limit the scope of this PR to deprecating `pytestFlagsArray` with modern test arguments of equal/similar semantics? We could notify the maintainers to fix their packages if we find suspicious configurations like this one.

python3Packages.txtai pytestCheckPhase build log
python3.13-txtai> Running phase: pytestCheckPhase
python3.13-txtai> Executing pytestCheckPhase
python3.13-txtai> pytest flags: -m pytest test/python -k not\ \(testInvalidTar\)\ and\ not\ \(testInvalidZip\)\ and\ not\ \(TestAgent\)\ and\ not\ \(TestCloud\)\ and\ not\ \(TestConsole\)\ and\ not\ \(TestEmbeddings\)\ and\ not\ \(TestGraph\)\ and\ not\ \(TestWorkflow\)\ and\ not\ \(testPipeline\)\ and\ not\ \(testVectors\)\ and\ not\ \(testSQLite\)\ and\ not\ \(testSQLiteCustom\) -opython_files=test\*.py
python3.13-txtai> ============================= test session starts ==============================
python3.13-txtai> platform linux -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
python3.13-txtai> rootdir: /build/source
python3.13-txtai> configfile: pyproject.toml
python3.13-txtai> plugins: anyio-4.11.0, hypothesis-6.136.9
python3.13-txtai> collected 548 items / 3 errors / 358 deselected / 190 selected
python3.13-txtai>
python3.13-txtai> ==================================== ERRORS ====================================
python3.13-txtai> ____ ERROR collecting test/python/testpipeline/testaudio/testaudiostream.py ____
python3.13-txtai> ImportError while importing test module '/build/source/test/python/testpipeline/testaudio/testaudiostream.py'.
python3.13-txtai> Hint: make sure your test modules/packages have valid Python names.
python3.13-txtai> Traceback:
python3.13-txtai> /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/importlib/__init__.py:88: in import_module
python3.13-txtai>     return _bootstrap._gcd_import(name[level:], package, level)
python3.13-txtai>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.13-txtai> test/python/testpipeline/testaudio/testaudiostream.py:9: in <module>
python3.13-txtai>     import soundfile as sf
python3.13-txtai> E   ModuleNotFoundError: No module named 'soundfile'
python3.13-txtai> ____ ERROR collecting test/python/testpipeline/testaudio/testmicrophone.py _____
python3.13-txtai> ImportError while importing test module '/build/source/test/python/testpipeline/testaudio/testmicrophone.py'.
python3.13-txtai> Hint: make sure your test modules/packages have valid Python names.
python3.13-txtai> Traceback:
python3.13-txtai> /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/importlib/__init__.py:88: in import_module
python3.13-txtai>     return _bootstrap._gcd_import(name[level:], package, level)
python3.13-txtai>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.13-txtai> test/python/testpipeline/testaudio/testmicrophone.py:10: in <module>
python3.13-txtai>     import soundfile as sf
python3.13-txtai> E   ModuleNotFoundError: No module named 'soundfile'
python3.13-txtai> ___ ERROR collecting test/python/testpipeline/testaudio/testtranscription.py ___
python3.13-txtai> ImportError while importing test module '/build/source/test/python/testpipeline/testaudio/testtranscription.py'.
python3.13-txtai> Hint: make sure your test modules/packages have valid Python names.
python3.13-txtai> Traceback:
python3.13-txtai> /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/importlib/__init__.py:88: in import_module
python3.13-txtai>     return _bootstrap._gcd_import(name[level:], package, level)
python3.13-txtai>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.13-txtai> test/python/testpipeline/testaudio/testtranscription.py:8: in <module>
python3.13-txtai>     import soundfile as sf
python3.13-txtai> E   ModuleNotFoundError: No module named 'soundfile'
python3.13-txtai> =============================== warnings summary ===============================
python3.13-txtai> <frozen importlib._bootstrap>:488
python3.13-txtai>   <frozen importlib._bootstrap>:488: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute
python3.13-txtai>
python3.13-txtai> <frozen importlib._bootstrap>:488
python3.13-txtai>   <frozen importlib._bootstrap>:488: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute
python3.13-txtai>
python3.13-txtai> <frozen importlib._bootstrap>:488
python3.13-txtai>   <frozen importlib._bootstrap>:488: DeprecationWarning: builtin type swigvarlink has no __module__ attribute
python3.13-txtai>
python3.13-txtai> ../../nix/store/pc6sz0crxvdhd6z5mr2xbx48d393rlg3-python3.13-pydantic-2.11.7/lib/python3.13/site-packages/pydantic/_internal/_generate_schema.py:2371
python3.13-txtai>   /nix/store/pc6sz0crxvdhd6z5mr2xbx48d393rlg3-python3.13-pydantic-2.11.7/lib/python3.13/site-packages/pydantic/_internal/_generate_schema.py:2371: PydanticDeprecatedSince211: The `__get_pydantic_core_schema__` method of the `BaseModel` class is deprecated. If you are calling `super().__get_pydantic_core_schema__` when overriding the method on a Pydantic model, consider using `handler(source)` instead. However, note that overriding this method on models can lead to unexpected side effects. Deprecated in Pydantic V2.11 to be removed in V3.0.
python3.13-txtai>     schema = annotation_get_schema(source, get_inner_schema)
python3.13-txtai>
python3.13-txtai> ../../nix/store/7ni0ypppcbd0gspnhpis5sl0v2ah4pkh-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/routing.py:627
python3.13-txtai>   /nix/store/7ni0ypppcbd0gspnhpis5sl0v2ah4pkh-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/routing.py:627: DeprecationWarning: generator function lifespans are deprecated, use an @contextlib.asynccontextmanager function instead
python3.13-txtai>     warnings.warn(
python3.13-txtai>
python3.13-txtai> test/python/testapp.py:72
python3.13-txtai>   /build/source/test/python/testapp.py:72: PytestCollectionWarning: cannot collect test class 'TestPipeline' because it has a __init__ constructor (from: test/python/testapp.py)
python3.13-txtai>     class TestPipeline(Pipeline):
python3.13-txtai>
python3.13-txtai> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
python3.13-txtai> =========================== short test summary info ============================
python3.13-txtai> ERROR test/python/testpipeline/testaudio/testaudiostream.py
python3.13-txtai> ERROR test/python/testpipeline/testaudio/testmicrophone.py
python3.13-txtai> ERROR test/python/testpipeline/testaudio/testtranscription.py
python3.13-txtai> !!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
python3.13-txtai> ================ 358 deselected, 6 warnings, 3 errors in 17.71s ================
error: builder for '/nix/store/wrz915hqhjv83iac3jsfdv1817s3w67h-python3.13-txtai-9.2.0.drv' failed with exit code 2;
       last 25 log lines:
       > <frozen importlib._bootstrap>:488
       >   <frozen importlib._bootstrap>:488: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute
       >
       > <frozen importlib._bootstrap>:488
       >   <frozen importlib._bootstrap>:488: DeprecationWarning: builtin type swigvarlink has no __module__ attribute
       >
       > ../../nix/store/pc6sz0crxvdhd6z5mr2xbx48d393rlg3-python3.13-pydantic-2.11.7/lib/python3.13/site-packages/pydantic/_internal/_generate_schema.py:2371
       >   /nix/store/pc6sz0crxvdhd6z5mr2xbx48d393rlg3-python3.13-pydantic-2.11.7/lib/python3.13/site-packages/pydantic/_internal/_generate_schema.py:2371: PydanticDeprecatedSince211: The `__get_pydantic_core_schema__` method of the `BaseModel` class is deprecated. If you are calling `super().__get_pydantic_core_schema__` when overriding the method on a Pydantic model, consider using `handler(source)` instead. However, note that overriding this method on models can lead to unexpected side effects. Deprecated in Pydantic V2.11 to be removed in V3.0.
       >     schema = annotation_get_schema(source, get_inner_schema)
       >
       > ../../nix/store/7ni0ypppcbd0gspnhpis5sl0v2ah4pkh-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/routing.py:627
       >   /nix/store/7ni0ypppcbd0gspnhpis5sl0v2ah4pkh-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/routing.py:627: DeprecationWarning: generator function lifespans are deprecated, use an @contextlib.asynccontextmanager function instead
       >     warnings.warn(
       >
       > test/python/testapp.py:72
       >   /build/source/test/python/testapp.py:72: PytestCollectionWarning: cannot collect test class 'TestPipeline' because it has a __init__ constructor (from: test/python/testapp.py)
       >     class TestPipeline(Pipeline):
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR test/python/testpipeline/testaudio/testaudiostream.py
       > ERROR test/python/testpipeline/testaudio/testmicrophone.py
       > ERROR test/python/testpipeline/testaudio/testtranscription.py
       > !!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
       > ================ 358 deselected, 6 warnings, 3 errors in 17.71s ================
       For full logs, run:
         nix log /nix/store/wrz915hqhjv83iac3jsfdv1817s3w67h-python3.13-txtai-9.2.0.drv
