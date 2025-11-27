From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.htpy: init 25.12.0
Date: Thu, 27 Nov 2025 19:42:30 +0000
Message-ID: <465708.rc2569856649@nixpkgs.nixlore.dev>
In-Reply-To: <465708.patch.ab246daf4616@nixpkgs.nixlore.dev>
References: <465708@nixpkgs.nixlore.dev> <465708.patch.ab246daf4616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465708#discussion_r2569856649
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/htpy/default.nix b/pkgs/development/python-modules/htpy/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  build-system = [
> +    hatchling
> +    hatch-vcs
> +  ];
> +
> +  dependencies = [
> +    markupsafe
> +  ];

```suggestion
  dependencies = [
    markupsafe
  ] ++ lib.optionals (pythonOlder "3.13") [
    typing-extensions
  ];
```
must have https://github.com/pelme/htpy/blob/54fc390ead71fd84265e31513d481c584473955d/pyproject.toml#L9, otherwise this happens with `python312Packages.htpy`:
```
$ result/bin/html2htpy -h
Traceback (most recent call last):
  File "/nix/store/ar0m1s4mbc4g58izfsmnk3x479qi37n3-python3.12-htpy-25.10.0/lib/python3.12/site-packages/htpy/_contexts.py", line 10, in <module>
    from warnings import deprecated  # type: ignore[attr-defined,unused-ignore]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ImportError: cannot import name 'deprecated' from 'warnings' (/nix/store/fdibxyh7xcmqrc172y78awzhxs292gq1-python3-3.12.12/lib/python3.12/warnings.py). Did you mean: '_deprecated'?

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/ar0m1s4mbc4g58izfsmnk3x479qi37n3-python3.12-htpy-25.10.0/bin/.html2htpy-wrapped", line 6, in <module>
    from htpy.html2htpy import main
  File "/nix/store/ar0m1s4mbc4g58izfsmnk3x479qi37n3-python3.12-htpy-25.10.0/lib/python3.12/site-packages/htpy/__init__.py", line 3, in <module>
    from htpy._contexts import Context as Context
  File "/nix/store/ar0m1s4mbc4g58izfsmnk3x479qi37n3-python3.12-htpy-25.10.0/lib/python3.12/site-packages/htpy/_contexts.py", line 12, in <module>
    from typing_extensions import deprecated
ModuleNotFoundError: No module named 'typing_extensions'
```
