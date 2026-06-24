From: "gitmpr" <gitmpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] neovim-remote: fix nvr --version by replacing pkg_resources with importlib.metadata
Date: Wed, 24 Jun 2026 20:56:26 +0000
Message-ID: <535073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535073
X-GitHub-Login: gitmpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`nvr --version` crashes with:

```
ModuleNotFoundError: No module named 'pkg_resources'
```

`pkg_resources` (from `setuptools`) is imported only in `print_versions()`. Since `setuptools` is correctly listed under `build-system` and not `dependencies`, it is absent from the runtime closure.

The prior fix for this (#80044, merged 2020) was lost when the package was later refactored to `pyproject = true` with the `build-system` / `dependencies` split.

## Fix

Replace the three `pkg_resources.require(pkg)[0].version` calls with `importlib.metadata.version(pkg)`. `importlib.metadata` is in the stdlib since Python 3.8 and is the PyPA-recommended replacement for this use of `pkg_resources`. No new runtime dependency is introduced.

A local patch is used because `mhinz/neovim-remote` has had no upstream activity since May 2022.

## Testing

```
$ nvr --version
nvr 2.5.1
pynvim 0.6.0
psutil 6.1.1
Python 3.13.x ...
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535073
base-commit: 65761fc650c020b81b25936fbabe265b7a9184f5
