From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nxt-python: modernize, fix build
Date: Tue, 19 Aug 2025 10:16:48 +0000
Message-ID: <434945.r3131654861@nixpkgs.nixlore.dev>
In-Reply-To: <434945@nixpkgs.nixlore.dev>
References: <434945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434945#pullrequestreview-3131654861
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for yyur work, however i think there is still a bit more to do:
```bash
nix-build -E '
{ pythonVersion, pythonPackages, remote }:
let
 parts = builtins.split ":" remote;
   owner = builtins.elemAt parts 0;
  branch = builtins.elemAt parts 2;
  pkgs = import (fetchTarball {
    url = "https://github.com/${owner}/nixpkgs/archive/${branch}.tar.gz";
  }) {};
  python = pkgs."python${pythonVersion}";
in
  python.withPackages (p: builtins.map (name: p.${name}) pythonPackages)
  ' \
  --argstr pythonVersion "313" \
  --argstr remote "ryand56:fix/python/nxt-python" \
  --arg pythonPackages '["nxt-python"]'
```
##

when running `nxt-server` / `nix-test`:
```
Finding brick...
Traceback (most recent call last):
  File "/nix/store/y9k0m4pkmh4vx7qzmi2kprqkj8pgqzi0-python3.13-nxt-python-3.5.1/bin/.nxt-server-wrapped", line 9, in <module>
    sys.exit(run())
             ~~~^^
  File "/nix/store/g86pjigix7h0vc0dkrsm5bkwzrxfi9f2-python3-3.13.5-env/lib/python3.13/site-packages/nxt/command/server.py", line 73, in run
    with nxt.locator.find_with_options(options) as brick:
         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/g86pjigix7h0vc0dkrsm5bkwzrxfi9f2-python3-3.13.5-env/lib/python3.13/site-packages/nxt/locator.py", line 345, in find_with_options
    return find(find_all=False, **kwargs)
  File "/nix/store/g86pjigix7h0vc0dkrsm5bkwzrxfi9f2-python3-3.13.5-env/lib/python3.13/site-packages/nxt/locator.py", line 241, in find
    raise BrickNotFoundError("no brick found")
nxt.locator.BrickNotFoundError: no brick found
```
when running `nxt-screenshot`:
```
Traceback (most recent call last):
  File "/nix/store/y9k0m4pkmh4vx7qzmi2kprqkj8pgqzi0-python3.13-nxt-python-3.5.1/bin/.nxt-screenshot-wrapped", line 6, in <module>
    from nxt.command.screenshot import run
  File "/nix/store/g86pjigix7h0vc0dkrsm5bkwzrxfi9f2-python3-3.13.5-env/lib/python3.13/site-packages/nxt/command/screenshot.py", line 19, in <module>
    from PIL import Image
  File "/nix/store/zi2513i8v96pbijfiwfry1v2pixm79nj-python3.12-pillow-11.3.0/lib/python3.12/site-packages/PIL/Image.py", line 90, in <module>
    from . import _imaging as core
ImportError: cannot import name '_imaging' from 'PIL' (/nix/store/zi2513i8v96pbijfiwfry1v2pixm79nj-python3.12-pillow-11.3.0/lib/python3.12/site-packages/PIL/__init__.py)
```
