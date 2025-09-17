From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre: No module named 'msgpack'
Date: Wed, 17 Sep 2025 16:15:44 +0000
Message-ID: <443794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443794
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

nixos-unstable-small

### Describe the bug

Error when launching current nixos-unstable-small calibre

### Steps to reproduce

First build that fails to run `nix run github:nixos/nixpkgs/1bc4de0728f2eb1602fc5cce4122f2e999bc9d35#calibre`

Last build that runs successfully `nix run github:nixos/nixpkgs/aa54acd34af0e86f49d55ea52823031e2da399df#calibre`

### Expected behaviour

For calibre to launch/run successfully

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/ndxv5j1mwc54cfh49sn9399jpp493g1n-calibre-8.7.0/bin/.calibre-wrapped", line 21, in <module>
    from calibre.gui_launch import calibre
  File "/nix/store/ndxv5j1mwc54cfh49sn9399jpp493g1n-calibre-8.7.0/lib/calibre/calibre/__init__.py", line 39, in <module>
    initialize_calibre()
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/ndxv5j1mwc54cfh49sn9399jpp493g1n-calibre-8.7.0/lib/calibre/calibre/startup.py", line 147, in initialize_calibre
    set_translators()
    ~~~~~~~~~~~~~~~^^
  File "/nix/store/ndxv5j1mwc54cfh49sn9399jpp493g1n-calibre-8.7.0/lib/calibre/calibre/utils/localization.py", line 317, in set_translators
    q = translator_for_lang(lang)
  File "/nix/store/ndxv5j1mwc54cfh49sn9399jpp493g1n-calibre-8.7.0/lib/calibre/calibre/utils/localization.py", line 232, in translator_for_lang
    mpath = get_lc_messages_path(lang)
  File "/nix/store/ndxv5j1mwc54cfh49sn9399jpp493g1n-calibre-8.7.0/lib/calibre/calibre/utils/localization.py", line 126, in get_lc_messages_path
    if lang in available_translations():
               ~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/ndxv5j1mwc54cfh49sn9399jpp493g1n-calibre-8.7.0/lib/calibre/calibre/utils/localization.py", line 24, in available_translations
    stats = msgpack_loads(f.read())
  File "/nix/store/ndxv5j1mwc54cfh49sn9399jpp493g1n-calibre-8.7.0/lib/calibre/calibre/utils/serialize.py", line 106, in msgpack_loads
    import msgpack
ModuleNotFoundError: No module named 'msgpack'
```
### Additional context
```
fabian@fabian-desktop ~/D/O/n/main (main)> git log aa54acd34af0e86f49d55ea52823031e2da399df..1bc4de0728f2eb1602fc5cce4122f2e999bc9d35 -- pkgs/by-name/ca/calibre/
commit bb733d678d5129c6bac07765aa304d0d8f7da334
Author: Emily Lange <git@emilylange.de>
Date:   Tue Sep 16 01:24:07 2025 +0200

    calibre: prevent ninja build
    
    Ninja is leaking into the build closure, which causes its build hook to
    be run, but calibre does not use ninja.
    
    It is currently unclear to me (mweinelt) how the leak is happening.
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOS, 25.11 (Xantusia), 25.11.20250917.5874893`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ksvwnarh7p8n729hxf3abi4zyr2xi242-source`

### Notify maintainers

@mweinelt / @pSub

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443794
