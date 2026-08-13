From: "grische" <grische@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.pipx
Date: Thu, 13 Aug 2026 18:51:18 +0000
Message-ID: <522307.c5285035767@nixpkgs.nixlore.dev>
In-Reply-To: <522307@nixpkgs.nixlore.dev>
References: <522307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522307#issuecomment-5285035767
X-GitHub-Login: grische
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still getting this when running `nix-shell -p  python314Packages.pipx` with 9f78f44a87948854445dae0b6bf82b2e87e4efb5:
```
...
    def test_parse_specifier_for_metadata(package_spec_in, package_or_url_correct, valid_spec, monkeypatch, root):
        monkeypatch.chdir(root)
        if valid_spec:
            package_or_url = parse_specifier_for_metadata(package_spec_in)
>           assert package_or_url == package_or_url_correct
E           AssertionError: assert 'my-project[c...myproject.git' == 'my-project[c...myproject.git'
E
E             - my-project[cli]@ git+ssh://git@bitbucket.org/my-company/myproject.git
E             + my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git
E             ?                +

tests/test_package_specifier.py:118: AssertionError
----------------------------- Captured stderr call -----------------------------
pipx >(_parsed_package_to_package_or_url:119): ⚠️  Ignoring environment markers (python_version < "3.8") in package
    specification. Use pipx options to specify this type of information.
pipx >(_parsed_package_to_package_or_url:139): cleaned package spec: my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git
------------------------------ Captured log call -------------------------------
WARNING  pipx.package_specifier:package_specifier.py:119 ⚠️  Ignoring environment markers (python_version < "3.8") in package
    specification. Use pipx options to specify this type of information.
INFO     pipx.package_specifier:package_specifier.py:139 cleaned package spec: my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git
=========================== short test summary info ============================
SKIPPED [2] tests/test_interpreter.py:23: Looks for Python.exe
SKIPPED [2] tests/test_interpreter.py:41: Looks for Python.exe
SKIPPED [2] tests/test_interpreter.py:59: Looks for Python.exe
FAILED tests/test_package_specifier.py::test_fix_package_name[nox@https://github.com/ambv/black/archive/18.9b0.zip-black-black@ https://github.com/ambv/black/archive/18.9b0.zip] - AssertionError: assert 'black @ http...ve/18.9b0.zip' == 'black@ https...ve...
FAILED tests/test_package_specifier.py::test_fix_package_name[nox[extra]@https://github.com/ambv/black/archive/18.9b0.zip-black-black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip] - AssertionError: assert 'black[extra]...ve/18.9b0.zip' == 'black[extra]...ve...
FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[nox@git+https://github.com/cs01/nox.git@5ea70723e9e6-nox@ git+https://github.com/cs01/nox.git@5ea70723e9e6-True] - AssertionError: assert 'nox @ git+ht...@5ea70723e9e6' == 'nox@ git+htt...@5...
FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[black@https://github.com/ambv/black/archive/18.9b0.zip-black@ https://github.com/ambv/black/archive/18.9b0.zip-True] - AssertionError: assert 'black @ http...ve/18.9b0.zip' == 'black@ https...ve...
FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[black @ https://github.com/ambv/black/archive/18.9b0.zip-black@ https://github.com/ambv/black/archive/18.9b0.zip-True] - AssertionError: assert 'black @ http...ve/18.9b0.zip' == 'black@ https...ve...
FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[black[extra] @ https://github.com/ambv/black/archive/18.9b0.zip-black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip-True] - AssertionError: assert 'black[extra]...ve/18.9b0.zip' == 'black[extra]...ve...
FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git ; python_version<"3.8"-my-project[cli]@ git+ssh://git@bitbucket.org/my-company/myproject.git-True] - AssertionError: assert 'my-project[c...myproject.git' == 'my-project[c...my...
=========== 7 failed, 78 passed, 6 skipped, 265 deselected in 12.27s ===========
error: Cannot build '/nix/store/zmh4v35wwpdq8myrlhnmqdwl45wam94j-python3.14-pipx-1.8.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/63420ki2504nq07qjkjvyrwdkxs7hrp8-python3.14-pipx-1.8.0-dist
         /nix/store/h3f2g7pi6pci2l331n8qdwhabp6w11ar-python3.14-pipx-1.8.0
       Last 25 log lines:
       > E             - my-project[cli]@ git+ssh://git@bitbucket.org/my-company/myproject.git
       > E             + my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git
       > E             ?                +
       >
       > tests/test_package_specifier.py:118: AssertionError
       > ----------------------------- Captured stderr call -----------------------------
       > pipx >(_parsed_package_to_package_or_url:119): ⚠️  Ignoring environment markers (python_version < "3.8") in package
       >     specification. Use pipx options to specify this type of information.
       > pipx >(_parsed_package_to_package_or_url:139): cleaned package spec: my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git
       > ------------------------------ Captured log call -------------------------------
       > WARNING  pipx.package_specifier:package_specifier.py:119 ⚠️  Ignoring environment markers (python_version < "3.8") in package
       >     specification. Use pipx options to specify this type of information.
       > INFO     pipx.package_specifier:package_specifier.py:139 cleaned package spec: my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git
       > =========================== short test summary info ============================
       > SKIPPED [2] tests/test_interpreter.py:23: Looks for Python.exe
       > SKIPPED [2] tests/test_interpreter.py:41: Looks for Python.exe
       > SKIPPED [2] tests/test_interpreter.py:59: Looks for Python.exe
       > FAILED tests/test_package_specifier.py::test_fix_package_name[nox@https://github.com/ambv/black/archive/18.9b0.zip-black-black@ https://github.com/ambv/black/archive/18.9b0.zip] - AssertionError: assert 'black @ http...ve/18.9b0.zip' == 'black@ https...ve...
       > FAILED tests/test_package_specifier.py::test_fix_package_name[nox[extra]@https://github.com/ambv/black/archive/18.9b0.zip-black-black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip] - AssertionError: assert 'black[extra]...ve/18.9b0.zip' == 'black[extra]...ve...
       > FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[nox@git+https://github.com/cs01/nox.git@5ea70723e9e6-nox@ git+https://github.com/cs01/nox.git@5ea70723e9e6-True] - AssertionError: assert 'nox @ git+ht...@5ea70723e9e6' == 'nox@ git+htt...@5...
       > FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[black@https://github.com/ambv/black/archive/18.9b0.zip-black@ https://github.com/ambv/black/archive/18.9b0.zip-True] - AssertionError: assert 'black @ http...ve/18.9b0.zip' == 'black@ https...ve...
       > FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[black @ https://github.com/ambv/black/archive/18.9b0.zip-black@ https://github.com/ambv/black/archive/18.9b0.zip-True] - AssertionError: assert 'black @ http...ve/18.9b0.zip' == 'black@ https...ve...
       > FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[black[extra] @ https://github.com/ambv/black/archive/18.9b0.zip-black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip-True] - AssertionError: assert 'black[extra]...ve/18.9b0.zip' == 'black[extra]...ve...
       > FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git ; python_version<"3.8"-my-project[cli]@ git+ssh://git@bitbucket.org/my-company/myproject.git-True] - AssertionError: assert 'my-project[c...myproject.git' == 'my-project[c...my...
       > =========== 7 failed, 78 passed, 6 skipped, 265 deselected in 12.27s ===========
       For full logs, run:
         nix-store -l /nix/store/zmh4v35wwpdq8myrlhnmqdwl45wam94j-python3.14-pipx-1.8.0.drv
```
