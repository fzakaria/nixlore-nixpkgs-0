From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/rosetta: Perserve ArgvZero to fix python virtualenv creation
Date: Thu, 20 Nov 2025 20:24:50 +0000
Message-ID: <463106.c3559916685@nixpkgs.nixlore.dev>
In-Reply-To: <463106@nixpkgs.nixlore.dev>
References: <463106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463106#issuecomment-3559916685
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't fix the issue with Python environments for me, but it doesn't hurt either.

With `repro.nix`:
```nix
let
  pkgs = import ./. { };
in
(pkgs.python3.withPackages (pyPkgs: [
  pyPkgs.pandas
])).env
```
```
$ nix develop -f repro.nix
$ python3 -c 'import pandas'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import pandas
ModuleNotFoundError: No module named 'pandas'
```
