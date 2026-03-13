From: "NasaGeek" <NasaGeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pysftp: Broken package due to paramiko update
Date: Fri, 13 Mar 2026 22:30:31 +0000
Message-ID: <499692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499692
X-GitHub-Login: NasaGeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

With paramiko's update to 4.0.0, the DSSKey class was dropped (https://www.paramiko.org/changelog.html#4.0.0). pysftp relies on this class, and so trying to import pysftp fails immediately.

### Steps to reproduce
```python
❯ nix-shell -p python3Packages.pysftp
❯ python
Python 3.13.12 (main, Feb  3 2026, 17:53:27) [GCC 14.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import pysftp
Traceback (most recent call last):
  File "<python-input-0>", line 1, in <module>
    import pysftp
  File "/nix/store/s7dhilkwzs0fw1ybqhiwgkrrifyl8pca-python3.13-pysftp-0.2.9/lib/python3.13/site-packages/pysftp/__init__.py", line 14, in <module>
    from paramiko import AgentKey, RSAKey, DSSKey
ImportError: cannot import name 'DSSKey' from 'paramiko' (/nix/store/iihrhfmg7jslkfxs29kvlsq784sh948k-python3.13-paramiko-4.0.0/lib/python3.13/site-packages/paramiko/__init__.py). Did you mean: 'RSAKey'?
>>>
```
### Expected behaviour

I'd expect to be able import and use pysftp provided it's still present in nixpkgs (given that it's not been updated since 2016, maybe it's time to drop it?)

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-35-generic, Ubuntu, 24.04.4 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixpkgs-24.11"`
 - nixpkgs: `/nix/store/hvvgm77jvh04492icawl6ig2zwc76d1w-nixpkgs-25.11/nixpkgs`
```
### Notify maintainers

No maintainer listed for this package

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
GitHub: https://github.com/NixOS/nixpkgs/issues/499692
