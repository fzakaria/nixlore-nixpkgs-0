From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-money: init at 3.6.0
Date: Mon, 23 Mar 2026 03:30:43 +0000
Message-ID: <501852.c4107757544@nixpkgs.nixlore.dev>
In-Reply-To: <501852@nixpkgs.nixlore.dev>
References: <501852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501852#issuecomment-4107757544
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add
>
> ```nix
> optional-dependencies = {
>   exchange = [ certifi ];
> };
> ```
I got following error when moving `certifi` to optional-dependencies, so I think `certifi` should stay in `dependencies`
```
error: Cannot build '/nix/store/lf887mpj5wgljfl31vwwvv12npmsi3rv-python3.13-django-money-3.6.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/gnkvkics14mbsamwdqp84cyzxj43z8fn-python3.13-django-money-3.6.0-dist
         /nix/store/hcp2z8pmh3z8bbyv22wdq394bghmn6x5-python3.13-django-money-3.6.0
       Last 25 log lines:
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > <frozen importlib._bootstrap>:1387: in _gcd_import
       >     ???
       > <frozen importlib._bootstrap>:1360: in _find_and_load
       >     ???
       > <frozen importlib._bootstrap>:1331: in _find_and_load_unlocked
       >     ???
       > <frozen importlib._bootstrap>:935: in _load_unlocked
       >     ???
       > /nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:197: in exec_module
       >     exec(co, module.__dict__)
       > tests/contrib/exchange/conftest.py:10: in <module>
       >     from djmoney.contrib.exchange.backends import FixerBackend, OpenExchangeRatesBackend
       > djmoney/contrib/exchange/backends/__init__.py:1: in <module>
       >     from .fixer import FixerBackend  # noqa
       >     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > djmoney/contrib/exchange/backends/fixer.py:5: in <module>
       >     from .base import SimpleExchangeBackend
       > djmoney/contrib/exchange/backends/base.py:19: in <module>
       >     raise ImportError("Please install dependency certifi - pip install certifi")
       > E   ImportError: Please install dependency certifi - pip install certifi
       > =========================== short test summary info ============================
       > ERROR tests/contrib/exchange - ImportError: Please install dependency certifi - pip install certifi
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > ================== 1 skipped, 1 deselected, 1 error in 0.68s ===================
```
