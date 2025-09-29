From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mypaint: Error on startup (unstable)
Date: Mon, 29 Sep 2025 16:55:43 +0000
Message-ID: <447234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447234
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Mypaint fails to run because of a deprecated/removed numpy function.

### Steps to reproduce

- Use unstable latest
- Run:
```
nix-shell -p mypaint --run mypaint
```
### Expected behaviour

Mypaint runs

### Screenshots

_No response_

### Relevant log output
```console
cro@titan:~/ > nix-shell -p mypaint --run mypaint                              
INFO: mypaint: Installation layout: conventional POSIX-like structure with prefix '/nix/store/fnv564613bd9f9m1d3pq98zpw9zfic23-mypaint-2.0.1'
INFO: gui.main: No locale setting found, using system locale
INFO: lib.i18n: POSIX: LANG='en_US.UTF-8'
INFO: lib.i18n: POSIX: LANGUAGE=''
INFO: lib.i18n: Value of LANGUAGE after cleanup: ''
Traceback (most recent call last):
  File "/nix/store/fnv564613bd9f9m1d3pq98zpw9zfic23-mypaint-2.0.1/bin/..mypaint-wrapped-wrapped", line 310, in <module>
    main.main(
    ~~~~~~~~~^
        datapath,
        ^^^^^^^^^
    ...<4 lines>...
        debug=debug,
        ^^^^^^^^^^^^
    )
    ^
  File "/nix/store/fnv564613bd9f9m1d3pq98zpw9zfic23-mypaint-2.0.1/lib/mypaint/gui/main.py", line 231, in main
    run()
    ~~~^^
  File "/nix/store/fnv564613bd9f9m1d3pq98zpw9zfic23-mypaint-2.0.1/lib/mypaint/gui/main.py", line 187, in run
    from gui import application
  File "/nix/store/fnv564613bd9f9m1d3pq98zpw9zfic23-mypaint-2.0.1/lib/mypaint/gui/application.py", line 49, in <module>
    import lib.document
  File "/nix/store/fnv564613bd9f9m1d3pq98zpw9zfic23-mypaint-2.0.1/lib/mypaint/lib/document.py", line 38, in <module>
    import lib.command as command
  File "/nix/store/fnv564613bd9f9m1d3pq98zpw9zfic23-mypaint-2.0.1/lib/mypaint/lib/command.py", line 21, in <module>
    import lib.layer
  File "/nix/store/fnv564613bd9f9m1d3pq98zpw9zfic23-mypaint-2.0.1/lib/mypaint/lib/layer/__init__.py", line 33, in <module>
    from .group import *
  File "/nix/store/fnv564613bd9f9m1d3pq98zpw9zfic23-mypaint-2.0.1/lib/mypaint/lib/layer/group.py", line 28, in <module>
    from . import core
  File "/nix/store/fnv564613bd9f9m1d3pq98zpw9zfic23-mypaint-2.0.1/lib/mypaint/lib/layer/core.py", line 26, in <module>
    import lib.strokemap
  File "/nix/store/fnv564613bd9f9m1d3pq98zpw9zfic23-mypaint-2.0.1/lib/mypaint/lib/strokemap.py", line 407, in <module>
    class _Tile:
    ...<140 lines>...
            )
  File "/nix/store/fnv564613bd9f9m1d3pq98zpw9zfic23-mypaint-2.0.1/lib/mypaint/lib/strokemap.py", line 414, in _Tile
    _ZDATA_ONES = zlib.compress(np.ones((N, N), 'uint8').tostring())
                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'numpy.ndarray' object has no attribute 'tostring'
```
### Additional context

Deprecated numpy function:
https://numpy.org/doc/2.1/reference/generated/numpy.ndarray.tostring.html

This could probably be patched to something like:
```py
_ZDATA_ONES = zlib.compress(np.ones((N, N), 'uint8').tobytes())
```
The nixpkgs version of this package when it was last committed is fine, however:
```
nix run nixpkgs/fcfea6f887f17783c311b4c7635326ad668f9f60#mypaint
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5-zen1, NixOS, 25.11 (Xantusia), 25.11pre864002.8eaee1103447`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gmqhny9yrzmn593l5x5fbd6jb94rn730-nixos/nixos`

### Notify maintainers

@jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/447234
