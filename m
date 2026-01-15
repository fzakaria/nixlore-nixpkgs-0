From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beancount: bean-format ModuleNotFoundError: No module named 'regex._regex'
Date: Thu, 15 Jan 2026 02:28:04 +0000
Message-ID: <470268.c3752586829@nixpkgs.nixlore.dev>
In-Reply-To: <470268@nixpkgs.nixlore.dev>
References: <470268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470268#issuecomment-3752586829
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out I can reproduce this on demand.
```console
$ /nix/store/fxhp1wsryi2yws5cbk01kmsii93zqk9n-python3.13-beancount-3.2.0/bin/bean-format
Traceback (most recent call last):
  File "/nix/store/fxhp1wsryi2yws5cbk01kmsii93zqk9n-python3.13-beancount-3.2.0/bin/.bean-format-wrapped", line 6, in <module>
    from beancount.scripts.format import main
  File "/nix/store/jjlfg049yagq10n98xxwp87cyg5c4fr1-python3-3.12.10-env/lib/python3.12/site-packages/beancount/__init__.py", line 23, in <module>
    from .api import *  # noqa: E402, F403
    ^^^^^^^^^^^^^^^^^^
  File "/nix/store/jjlfg049yagq10n98xxwp87cyg5c4fr1-python3-3.12.10-env/lib/python3.12/site-packages/beancount/api.py", line 19, in <module>
    from .core import account
  File "/nix/store/jjlfg049yagq10n98xxwp87cyg5c4fr1-python3-3.12.10-env/lib/python3.12/site-packages/beancount/core/account.py", line 22, in <module>
    import regex
  File "/nix/store/jjlfg049yagq10n98xxwp87cyg5c4fr1-python3-3.12.10-env/lib/python3.12/site-packages/regex/__init__.py", line 1, in <module>
    from .regex import *
  File "/nix/store/jjlfg049yagq10n98xxwp87cyg5c4fr1-python3-3.12.10-env/lib/python3.12/site-packages/regex/regex.py", line 417, in <module>
    import regex._regex_core as _regex_core
  File "/nix/store/jjlfg049yagq10n98xxwp87cyg5c4fr1-python3-3.12.10-env/lib/python3.12/site-packages/regex/_regex_core.py", line 21, in <module>
    import regex._regex as _regex
ModuleNotFoundError: No module named 'regex._regex'
```
This appears to be a good work around:
```nix
        devShell = pkgs.mkShell {
          packages = [
            (pkgs.python312.withPackages (python-pkgs: [
              python-pkgs.beancount
            ]))
          ];
        };
      }
```
Previously when testing at command line I accidentally was using this work around without realizing.
