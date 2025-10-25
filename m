From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vulnix: `ModuleNotFoundError: No module named 'zope.interface'`
Date: Sat, 25 Oct 2025 22:56:47 +0000
Message-ID: <455663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455663
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Vulnix 1.12.1 fails to run due to the `zope.interface` module not being found.

### Steps to reproduce

`vulnix result` where `result` is a symlink to a store path.

### Expected behaviour

Vulnix searches for vulnerabilities in the given derivation

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/mdzicdb5yjssvrgiz9ksz3hlny8c1xvs-vulnix-1.12.1/bin/.vulnix-wrapped", line 6, in <module>
    from vulnix.main import main
  File "/nix/store/mdzicdb5yjssvrgiz9ksz3hlny8c1xvs-vulnix-1.12.1/lib/python3.13/site-packages/vulnix/main.py", line 27, in <module>
    from .nvd import DEFAULT_CACHE_DIR, DEFAULT_MIRROR, NVD
  File "/nix/store/mdzicdb5yjssvrgiz9ksz3hlny8c1xvs-vulnix-1.12.1/lib/python3.13/site-packages/vulnix/nvd.py", line 11, in <module>
    import transaction
  File "/nix/store/xm520dcim5vhg1vvp9frlhkacilr8bi1-python3.13-transaction-5.0/lib/python3.13/site-packages/transaction/__init__.py", line 21, in <module>
    from transaction._transaction import Transaction  # noqa: F401 unused import
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xm520dcim5vhg1vvp9frlhkacilr8bi1-python3.13-transaction-5.0/lib/python3.13/site-packages/transaction/_transaction.py", line 22, in <module>
    from zope.interface import implementer
ModuleNotFoundError: No module named 'zope.interface'
Error: Process completed with exit code 1.
```
### Additional context

Cannot reproduce when Nixpkgs is pinned to https://github.com/NixOS/nixpkgs/commit/28e9129c6a4c685fde64ecec814768c225b55437, the commit before Vulnix was bumped to 1.12.1 (https://github.com/NixOS/nixpkgs/commit/908db2883d65c700a9ab9d5a6edd0e752018a552).

Issue can be reproduced on Linux and Darwin.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"darwin-25.05.tar.gz, home-manager-25.05.tar.gz, nixpkgs-25.05-darwin"`
 - nixpkgs: `/nix/store/v0j2h4zgf9lhqvk3dfy3dqx0zhnc5khc-nixpkgs-25.05-darwin/nixpkgs`

### Notify maintainers

@henrirosten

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455663
