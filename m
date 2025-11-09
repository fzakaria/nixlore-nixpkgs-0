From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.entsoe-apy: init at 0.5.1
Date: Sun, 09 Nov 2025 20:32:01 +0000
Message-ID: <451742.rc2508309275@nixpkgs.nixlore.dev>
In-Reply-To: <451742.patch.df3b829c1acf@nixpkgs.nixlore.dev>
References: <451742@nixpkgs.nixlore.dev> <451742.patch.df3b829c1acf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451742#discussion_r2508309275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xsdata-pydantic/default.nix b/pkgs/development/python-modules/xsdata-pydantic/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    xsdata
> +    pydantic
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];

```suggestion
  nativeCheckInputs = [ click pytestCheckHook ];
```
```
============================= test session starts ==============================
platform linux -- Python 3.13.8, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 4 items / 1 error                                                    
==================================== ERRORS ====================================
___________________ ERROR collecting tests/test_generator.py ___________________
ImportError while importing test module '/build/source/tests/test_generator.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_generator.py:4: in <module>
    from click.testing import CliRunner
E   ModuleNotFoundError: No module named 'click'
=========================== short test summary info ============================
ERROR tests/test_generator.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.33s ===============================
error: builder for '/nix/store/ik2xy1mnrxx1f3in44d2min0616parab-python3.13-xsdata-pydantic-24.5.drv' failed with exit code 2;
```
