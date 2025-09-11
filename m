From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pychess: ModuleNotFoundError: No module named 'telnetlib'
Date: Thu, 11 Sep 2025 16:13:38 +0000
Message-ID: <442080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442080
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Running `pychess` from the terminal fails with a `ModuleNotFoundError` reporting that the `telnetlib` module was not found.

### Steps to reproduce
```
nix run nixpkgs#pychess
```
### Expected behaviour

The PyChess application GUI should show

### Screenshots

_No response_

### Relevant log output
```console
ERROR: gst_player requires pygobject to be installed.
Traceback (most recent call last):
  File "/nix/store/98w06kkh6z65awq1m8abhwly37588hw3-pychess-1.0.5/bin/.pychess-wrapped", line 237, in <module>
    from pychess.Main import PyChess
  File "/nix/store/98w06kkh6z65awq1m8abhwly37588hw3-pychess-1.0.5/lib/python3.13/site-packages/pychess/Main.py", line 26, in <module>
    from pychess.widgets.ExternalsDialog import ExternalsDialog
  File "/nix/store/98w06kkh6z65awq1m8abhwly37588hw3-pychess-1.0.5/lib/python3.13/site-packages/pychess/widgets/ExternalsDialog.py", line 8, in <module>
    from pychess.ic import TimeSeal
  File "/nix/store/98w06kkh6z65awq1m8abhwly37588hw3-pychess-1.0.5/lib/python3.13/site-packages/pychess/ic/TimeSeal.py", line 3, in <module>
    import telnetlib
ModuleNotFoundError: No module named 'telnetlib'
```
### Additional context

There is a comment in the PyChess source code saying, "telnetlib was removed in Python 3.13" (see [lib/pychess/ic/TimeSeal.py](https://github.com/pychess/pychess/blob/1a7a9ada/lib/pychess/ic/TimeSeal.py#L26)). The Python documentation on [telnetlib](https://docs.python.org/3.11/library/telnetlib.html) says, "Deprecated since version 3.11, will be removed in version 3.13"; a suggested alternative is [telnetlib3](https://pypi.org/project/telnetlib3/).

This might hint at that the application is installed and run with Python 3.13+, but needs to be run by a version lower than that.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.44, NixOS, 25.11 (Xantusia), 25.11.20250830.d7600c7`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.4`

### Notify maintainers

@lgbishop
@Aleksanaa
@nagy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/442080
