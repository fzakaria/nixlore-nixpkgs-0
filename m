From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grammalecte: update src.url
Date: Mon, 22 Dec 2025 19:26:24 +0000
Message-ID: <473326.c3683829414@nixpkgs.nixlore.dev>
In-Reply-To: <473326@nixpkgs.nixlore.dev>
References: <473326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473326#issuecomment-3683829414
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit message / PR title should be updated to say `python3Packages.grammalecte` or `python313Packages.grammalecte`.

I can confirm that `$out/bin/grammalecte-cli.py` works fine. `$out/bin/grammalecte-server.py` however doesn't:
```
Traceback (most recent call last):
  File "/nix/store/5mvanncpinqa7fvc7w86l0bn3j0ql933-python3.12-grammalecte-2.1.1/bin/.grammalecte-server.py-wrapped", line 16, in <module>
    from grammalecte.bottle import Bottle, run, request, response #, template, static_file
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5mvanncpinqa7fvc7w86l0bn3j0ql933-python3.12-grammalecte-2.1.1/lib/python3.12/site-packages/grammalecte/bottle.py", line 72, in <module>
    import base64, calendar, cgi, email.utils, functools, hmac, imp, itertools,\
ModuleNotFoundError: No module named 'imp'
```
imp was removed in Python 3.12 IIRC.

Dropping the package would also be fine with me, given that it's practically unmaintained. I was mainly confused about the SSL cert issue which turned out not to be an SSL cert issue. But fixing the package would be alright as well.
