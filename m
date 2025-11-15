From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Sat, 15 Nov 2025 15:06:01 +0000
Message-ID: <461884.c3536570717@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3536570717
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging into this, it seems that on my builder-vm, the python interpreter that is used by fetch-cargo-vendor-util is somehow configured wrong. Here are some observations:
```sh
❯ nix-build -A korrect --eval-system x86_64-linux
these 2 derivations will be built:
  /nix/store/j4x6ym8xky0ms0vqksk7abch3pl3m5ns-korrect-0.3.3-vendor.drv
  /nix/store/jnm94cchf35rxrrpydsmfw437dnzvkdr-korrect-0.3.3.drv
building '/nix/store/j4x6ym8xky0ms0vqksk7abch3pl3m5ns-korrect-0.3.3-vendor.drv' on 'ssh-ng://rosetta-builder'...
copying 0 paths...
building '/nix/store/j4x6ym8xky0ms0vqksk7abch3pl3m5ns-korrect-0.3.3-vendor.drv'...
Traceback (most recent call last):
  File "/nix/store/f2aiivbcplcfk3c30dmjgl0iw96yvwaz-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 16, in <module>
    import requests
ModuleNotFoundError: No module named 'requests'
error: build of '/nix/store/j4x6ym8xky0ms0vqksk7abch3pl3m5ns-korrect-0.3.3-vendor.drv' on 'ssh-ng://rosetta-builder' failed: Cannot build '/nix/store/j4x6ym8xky0ms0vqksk7abch3pl3m5ns-korrect-0.3.3-vendor.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/n6gidz7rcxb7drwvhg4k2igfjhwd56d0-korrect-0.3.3-vendor
       Last 4 log lines:
       > Traceback (most recent call last):
       >   File "/nix/store/f2aiivbcplcfk3c30dmjgl0iw96yvwaz-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 16, in <module>
       >     import requests
       > ModuleNotFoundError: No module named 'requests'
       For full logs, run:
         nix log /nix/store/j4x6ym8xky0ms0vqksk7abch3pl3m5ns-korrect-0.3.3-vendor.drv
error: builder for '/nix/store/j4x6ym8xky0ms0vqksk7abch3pl3m5ns-korrect-0.3.3-vendor.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/jnm94cchf35rxrrpydsmfw437dnzvkdr-korrect-0.3.3.drv' failed to build

# switching to build vm for ease of debugging
[nix-shell:~]$ head -n1 /nix/store/f2aiivbcplcfk3c30dmjgl0iw96yvwaz-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util
#! /nix/store/4pmq43mf40swpvhx7car5854r8plflw6-python3-3.13.9-env/bin/python3.13

[nix-shell:~]$ /nix/store/4pmq43mf40swpvhx7car5854r8plflw6-python3-3.13.9-env/bin/python3.13 -c "import sys; print(sys.path)
> "
['', '/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python313.zip', '/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13', '/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13/lib-dynload', '/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13/site-packages']

[nix-shell:~]$ ls /nix/store/4pmq43mf40swpvhx7car5854r8plflw6-python3-3.13.9-env/lib/python3.13/site-packages/req*
/nix/store/4pmq43mf40swpvhx7car5854r8plflw6-python3-3.13.9-env/lib/python3.13/site-packages/requests:
adapters.py  compat.py      hooks.py            packages.py      structures.py
api.py       cookies.py     __init__.py         __pycache__      utils.py
auth.py      exceptions.py  _internal_utils.py  sessions.py      __version__.py
certs.py     help.py        models.py           status_codes.py

/nix/store/4pmq43mf40swpvhx7car5854r8plflw6-python3-3.13.9-env/lib/python3.13/site-packages/requests-2.32.5.dist-info:
licenses  METADATA  RECORD  top_level.txt  WHEEL
```
This implies that the built python virtual env (on the builder) is missing the correct python path and is not including the site-packages directory of itself that contains the requests package.

Not quite sure yet what this means, but it starts to look less likely that this is darwin rosetta problem.
