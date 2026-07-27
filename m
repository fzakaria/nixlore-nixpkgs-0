From: "attoknot" <attoknot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 25.09.4 -> 26.08, fix build
Date: Mon, 27 Jul 2026 22:39:48 +0000
Message-ID: <545869.rc3661412389@nixpkgs.nixlore.dev>
In-Reply-To: <545869.rc3660642998@nixpkgs.nixlore.dev>
References: <545869@nixpkgs.nixlore.dev> <545869.rc3660642998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545869#discussion_r3661412389
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
> @@ -289,15 +290,26 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +          ];
>      in
>      ''
>        runHook preCheck
>        export PYTHONPATH=$PYTHONPATH:$PWD/out/pyenv/${python3.sitePackages}
>        HOME=$TMP ANKI_TEST_MODE=1 PYTHONPATH=$PYTHONPATH:$PWD/out/pylib \
> -        pytest -p no:cacheprovider pylib/tests -k ${disabledTestsString}
> +        pytest -p no:cacheprovider pylib/tests -k ${disabledTestsString} ${disabledTestPathssString}

I was unable to make it work. The checkPhase fails with 4 errors of the form below. I [made a branch][1] with my changes. 

```
___________________ ERROR collecting qt/tests/test_addons.py ___________________
ImportError while importing test module '/build/source/qt/tests/test_addons.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   ModuleNotFoundError: No module named 'tests.test_addons'

```

For now, I switched to writableTmpDirAsHomeHook but left pytestCheckHook as a todo. I think this package will be touched soon again to add the dependency `briefcase`.

[1]: https://github.com/attoknot/nixpkgs/tree/anki-pytestCheckHook
