From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.xapian: missing dist-info files
Date: Fri, 25 Jul 2025 01:31:53 +0000
Message-ID: <428201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428201
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Missing dist-info files

The package does not include the required dist-info files:

```
result/lib
result/lib/python3.13
result/lib/python3.13/site-packages
result/lib/python3.13/site-packages/xapian
result/lib/python3.13/site-packages/xapian/__init__.py
result/lib/python3.13/site-packages/xapian/_xapian.cpython-313-x86_64-linux-gnu.so
result/lib/python3.13/site-packages/xapian/__init__.cpython-313.pyc
result/lib/python3.13/site-packages/xapian/__init__.cpython-313.opt-1.pyc
[...]
```

As an example,

```
result/lib
result/lib/python3.13
result/lib/python3.13/site-packages
result/lib/python3.13/site-packages/notmuch2-0.39.dist-info
result/lib/python3.13/site-packages/notmuch2-0.39.dist-info/WHEEL
result/lib/python3.13/site-packages/notmuch2-0.39.dist-info/top_level.txt
result/lib/python3.13/site-packages/notmuch2-0.39.dist-info/METADATA
result/lib/python3.13/site-packages/notmuch2-0.39.dist-info/RECORD
result/lib/python3.13/site-packages/notmuch2
result/lib/python3.13/site-packages/notmuch2/_thread.py
result/lib/python3.13/site-packages/notmuch2/__init__.py
[...]
```

In addition I believe the library is suppose to be called xapian-bindings, not xapian. https://pypi.org/project/xapian-bindings/

These issues makes it impossible to satisfy dependencies of Python packages that depend on xapian-bindings.

### Steps to reproduce

```console
$ nix build 'github:nixos/nixpkgs/nixos-unstable#python313Packages.xapian'
$ find result/
```

Try to use this in a package that depends on xapian-bindings fails, e.g. https://github.com/larskotthoff/notmuch-sync/blob/main/pyproject.toml

### Expected behaviour

Dependancy should be satisified.

### Screenshots

_No response_

### Relevant log output

```console
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for notmuch_sync-0.0.1-py3-none-any.whl
  - xapian-bindings not installed
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.20250629.b43c397`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/j95fcik6rzsydwips4m89dmlvfj9hg9y-source`

### Notify maintainers

@matthiasbeyer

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
GitHub: https://github.com/NixOS/nixpkgs/issues/428201
