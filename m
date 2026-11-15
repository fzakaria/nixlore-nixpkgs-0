From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocrmypdf: test_builtins_registered_without_package_discovery fails when run in isolation (order-dependent under pytest-xdist)
Date: Sun, 15 Nov 2026 22:37:06 +0000
Message-ID: <588784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588784
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`tests/test_plugin_manager.py::test_builtins_registered_without_package_discovery`
only passes if another test in the same process has already imported all of the
`ocrmypdf.builtin_plugins` submodules. Run on its own, it fails every time.

Under pytest-xdist the test order differs per worker, so whether it passes depends
on how tests are scheduled. We hit this while building the nixpkgs package, which
runs the suite with 64 xdist workers. The same 17.13.0 source built fine several
times before, then failed after a rebuild triggered by an unrelated dependency change.

### Steps to reproduce

```
pytest tests/test_plugin_manager.py::test_builtins_registered_without_package_discovery
```

```
>       from ocrmypdf.builtin_plugins import (
            concurrency,
            default_filters,
            ghostscript,
            null_ocr,
            optimize,
            pypdfium,
            tesseract_ocr,
        )
E       ImportError: cannot import name 'default_filters' from 'ocrmypdf.builtin_plugins'

src/ocrmypdf/_plugin_manager.py:56: ImportError
```

Running the whole file passes, because `test_builtin_plugin_list_matches_package`
runs first and calls `_builtin_plugin_modules()`:

```
pytest tests/test_plugin_manager.py      # 4 passed, 1 skipped

```

### Cause

The test does:

```python
monkeypatch.setattr(ocrmypdf.builtin_plugins, '__path__', [])
pm = get_plugin_manager([])
```

With `__path__` set to `[]`, Python has nowhere to look for submodules that aren't
already in `sys.modules`. So the explicit `from ocrmypdf.builtin_plugins import ...`
in `_builtin_plugin_modules()` fails for any plugin nothing has imported yet.
Importing `ocrmypdf` alone happens to load some plugins (e.g. `concurrency`) but not
`default_filters`, which is why that name is the one that fails.

This also simulates more than a frozen app actually has: PyInstaller can't
*enumerate* the package directory, but its importer can still import submodules
that are named explicitly.


### Minimal reproducer

```nix

```

### Expected behaviour

Should build

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

### Possible fixes

1. Import the builtins before emptying `__path__`, so the test checks only that
   registration doesn't depend on directory discovery:

   ```python
   def test_builtins_registered_without_package_discovery(monkeypatch):
       _plugin_manager._builtin_plugin_modules()
       monkeypatch.setattr(ocrmypdf.builtin_plugins, '__path__', [])
       ...
   ```

2. Or simulate the frozen case more directly by making directory enumeration
   (e.g. `pkgutil.iter_modules`) return nothing or raise, instead of changing
   `__path__`.

### Environment

- OCRmyPDF 17.13.0 (the test is unchanged on `main` / 17.14.x)
- Python 3.14.10
- pytest-xdist 3.8.0 (`-n 64`)
- NixOS / nixpkgs build sandbox

### System metadata

warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.11 (Zokor), 26.11.20261111.d4f25a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/yxkqzvl5bf7knrh55lbl5xjxksq6ydmp-source`


### Notify maintainers


@dotlambda 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/588784
