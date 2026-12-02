From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mycli: 2.20.0 -> 2.32.0
Date: Wed, 02 Dec 2026 19:49:35 +0000
Message-ID: <593085.c7356783809@nixpkgs.nixlore.dev>
In-Reply-To: <593085@nixpkgs.nixlore.dev>
References: <593085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593085#issuecomment-7356783809
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like pymysql 1.2.4 (not the 1.2.3 currently in staging) is necessary to build mycli thanks to https://github.com/dbcli/mycli/commit/39557ab7f5eb8d075b64d78b74a17ae8d6431fcc:
```
$ nix-build -A pymysql
...
mycli> ==================================== ERRORS ====================================
mycli> _____________________ ERROR collecting mycli_test/pytests ______________________
mycli> /nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/importlib/__init__.py:88: in import_module
mycli>     return _bootstrap._gcd_import(name[level:], package, level)
mycli>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
mycli> <frozen importlib._bootstrap>:1406: in _gcd_import
mycli>     ???
mycli> <frozen importlib._bootstrap>:1371: in _find_and_load
mycli>     ???
mycli> <frozen importlib._bootstrap>:1342: in _find_and_load_unlocked
mycli>     ???
mycli> <frozen importlib._bootstrap>:938: in _load_unlocked
mycli>     ???
mycli> /nix/store/9fkgiyhry8cx0qb9z79z90z3l04hdy1a-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/assertion/rewrite.py:188: in exec_module
mycli>     exec(co, module.__dict__)
mycli> mycli_test/pytests/conftest.py:5: in <module>
mycli>     from mycli.packages.execution import sql_execute
mycli> mycli/packages/execution/sql_execute.py:15: in <module>
mycli>     from pymysql.constants.ER import MUST_CHANGE_PASSWORD
mycli> E   ImportError: cannot import name 'MUST_CHANGE_PASSWORD' from 'pymysql.constants.ER' (/nix/store/5wgk9ylrzrfj4nvxmc9lrg8l69l6zlml-python3.14-pymysql-1.2.3/lib/python3.14/site-packages/pymysql/constants/ER.py)
mycli> =========================== short test summary info ============================
mycli> ERROR mycli_test/pytests - ImportError: cannot import name 'MUST_CHANGE_PASSWORD' from 'pymysql.consta...
mycli> !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
mycli> =============================== 1 error in 2.32s ===============================
error: Cannot build '/nix/store/9z9iaig3b3nbc1q30g3jbwnwsaw231x9-mycli-2.32.0.drv'.
```
@jalr, I've cherry-picked your pymsql bump and sent it as a separate PR to staging: https://github.com/NixOS/nixpkgs/pull/596778
