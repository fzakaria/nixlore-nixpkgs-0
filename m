From: "s-and-witch" <s-and-witch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krita: kritarunner should be wrapper just like krita itself
Date: Thu, 05 Mar 2026 06:45:08 +0000
Message-ID: <496797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496797
X-GitHub-Login: s-and-witch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/kr/krita/package.nix#L24 invokes `wrapQtApp` on krita itself, however there is another binary: `kritarunner` that is useful for automatic scripts that use krita API. It is not wrapper ATM therefore it does not work correctly: it fails to startup with an error "module not found".

### Steps to reproduce
```sh
$ echo 'def __main__():\n  print("hello")' > test.py
$ kritarunner --script test
...
Cannot load the PyKrita module, aborting
```
### Expected behaviour

It should run the script and output "hello"

### Screenshots

_No response_

### Relevant log output
```console
No "haiku" available.
No "macintosh" available.
No "breeze" available.
Set style "fusion"
running: "test" "__main__"
()
        Python path: "/home/rabbit:/nix/store/9s5qqdbfk56zmnxyabdkbl2jpcc7y2g8-krita-unwrapped-5.2.15/lib/krita-python-libs/krita"
Creating engine
Try to import the pykrita module
krita.scripting: "Traceback (most recent call last):"
krita.scripting: "  File \"/nix/store/9s5qqdbfk56zmnxyabdkbl2jpcc7y2g8-krita-unwrapped-5.2.15/lib/krita-python-libs/krita/__init__.py\", line 11, in <module>"
krita.scripting: "    from .api import *"
krita.scripting: "  File \"/nix/store/9s5qqdbfk56zmnxyabdkbl2jpcc7y2g8-krita-unwrapped-5.2.15/lib/krita-python-libs/krita/api.py\", line 15, in <module>"
krita.scripting: "    from PyKrita.krita import *"
krita.scripting: "ModuleNotFoundError: No module named 'PyQt5'"
krita.scripting: "Could not import krita"
Cannot load the PyKrita module, aborting
```
### Additional context

It works correctly when I setup PYTHONPATH environment variable.
```sh
PYTHONPATH="$PWD:/nix/store/... a lot of paths taken from krita wrapper...." kritarunner --script test
```
### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.14, NixOS, 26.05 (Yarara), 26.05.20260227.c0f3d81`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20260227-dev_dda9349
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/rabbit/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/rabbit/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/rabbit/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/rabbit/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/rabbit/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/mp2irm5y7ilc0hr404s63nnmy8rg92wc-lix-2.95.0-pre20260227-dev_dda9349/share`
 - nixpkgs: `/nix/store/kkx2hzq20ggrwhy385jglnxjncg4lqck-source`
```
### Notify maintainers

CC @sifmelcara

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496797
