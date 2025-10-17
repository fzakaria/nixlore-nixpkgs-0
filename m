From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Fri, 17 Oct 2025 02:07:27 +0000
Message-ID: <444225.rc2438021555@nixpkgs.nixlore.dev>
In-Reply-To: <444225.patch.61aacedd9286@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev> <444225.patch.61aacedd9286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#discussion_r2438021555
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
> @@ -2,58 +2,101 @@
> [...]
> +  };
> 
> -  dependencies = [
> -    numpy
> -    pandas
> +  cmakeFlags = [
> +    (lib.cmakeFeature "OVERRIDE_GIT_DESCRIBE" "v${version}-0-g${duckdb.rev}")
>    ];

dropping numpy and pandas here to mirror duckdb-python upstream will make something like https://github.com/cameronraysmith/nixpkgs/commit/c9e7354d91a7cb8c5eee1a52202e898d57bdf58e necessary for `python3Packages.sqlglot`

see error log in https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3395341245

python312Packages.sqlglot
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_executor.py:8: in &lt;module&gt;
    import numpy as np
E   ModuleNotFoundError: No module named &#x27;numpy&#x27;
___________________ ERROR collecting tests/test_optimizer.py ___________________
ImportError while importing test module &#x27;/build/source/tests/test_optimizer.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_optimizer.py:7: in &lt;module&gt;
    from pandas.testing import assert_frame_equal
E   ModuleNotFoundError: No module named &#x27;pandas&#x27;
=========================== short test summary info ============================
ERROR tests/dialects/test_bigquery.py
ERROR tests/test_executor.py
ERROR tests/test_optimizer.py
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 3 errors in 5.75s ===============================</pre>
