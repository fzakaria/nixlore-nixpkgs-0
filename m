From: "camerondugan" <camerondugan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Isso: No module named 'pkg_resources'
Date: Sun, 29 Mar 2026 15:46:03 +0000
Message-ID: <504730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504730
X-GitHub-Login: camerondugan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I enabled isso via `services.isso.enable = true;` but found that it can't start:
I don't have any custom settings, I suspect the package needs setuptools

### Steps to reproduce

1. `services.isso.enable = true` in nix config
1. `journalctl -u isso.service` when isso service fails right after nixos-rebuild

### Expected behaviour

starts isso server

### Screenshots

_No response_

### Relevant log output
```console
Mar 29 09:51:26 nixos systemd[1]: Started isso, a commenting server similar to Disqus.
Mar 29 09:51:27 nixos isso[33780]: Traceback (most recent call last):
Mar 29 09:51:27 nixos isso[33780]:   File "/nix/store/8q2cnb5rxg0f9v217hmz4pi4ngd5fwiw-isso-0.13.0/bin/.isso-wrapped", line 6, in <module>
Mar 29 09:51:27 nixos isso[33780]:     from isso import main
Mar 29 09:51:27 nixos isso[33780]:   File "/nix/store/8q2cnb5rxg0f9v217hmz4pi4ngd5fwiw-isso-0.13.0/lib/python3.13/site-packages/isso/__init__.py", l>
Mar 29 09:51:27 nixos isso[33780]:     import pkg_resources
Mar 29 09:51:27 nixos isso[33780]: ModuleNotFoundError: No module named 'pkg_resources'
```
### Additional context

_No response_

### System metadata

Note, I'm using flakes with 26.05 Yarara as my nix pkgs channel

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.19, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers
@fgaz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/504730
