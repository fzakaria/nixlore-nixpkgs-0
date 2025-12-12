From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beancount: bean-format ModuleNotFoundError: No module named 'regex._regex'
Date: Fri, 12 Dec 2025 22:22:20 +0000
Message-ID: <470268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470268
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Since upgrading to nixos 25.11 I get this error from helix when trying to execute `:format` in helix:
```
2025-12-13T09:09:27.242 helix_view::document [ERROR] Formatter error: Traceback (most recent call last):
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
This is with the following config in `~/.config/helix/languages.toml`:
```
[language.formatter]
args = ["-"]
command = "/nix/store/fxhp1wsryi2yws5cbk01kmsii93zqk9n-python3.13-beancount-3.2.0/bin/bean-format"
```
What is somewhat weird is I can't reproduce this when running the format command manually.

### Steps to reproduce

Use config from above.

### Expected behaviour

Should format without error

### Screenshots

_No response_

### Relevant log output
```console
As above.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.118, NixOS, 25.11 (Xantusia), 25.11.20251204.c97c47f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/hv1dx0bah4m1mw2asfrg29wl17by9ngd-source`

### Notify maintainers

@alapshin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/470268
