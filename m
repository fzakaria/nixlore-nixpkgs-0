From: "AlxWrtl" <AlxWrtl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.tree-sitter-grammars: all packages fail pythonMetadataCheckPhase (pname/distribution name mismatch)
Date: Fri, 07 Aug 2026 17:55:30 +0000
Message-ID: <550253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550253
X-GitHub-Login: AlxWrtl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Every package in `python3Packages.tree-sitter-grammars.*` fails `pythonMetadataCheckPhase`.

`pythonMetadataCheckHook` looks up installed distribution metadata using the derivation's `pname`:
```sh
metadataVersion="$(... @pythonInterpreter@ -P -c \
  'from importlib.metadata import version; import sys; print(version(sys.argv[1]))' "$derivationPname")"
```
These derivations are named `python-tree-sitter-<lang>`, but the wheel installs its metadata under `tree_sitter_<lang>`. The lookup therefore raises `PackageNotFoundError`:
```
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
Traceback (most recent call last):
  File ".../importlib/metadata/__init__.py", line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:
  ...
importlib.metadata.PackageNotFoundError: No package metadata was found for python-tree-sitter-python
```
`pythonImportsCheckPhase` and the package's own `pytestCheckPhase` both run and pass before this — the failure is purely the pname / distribution-name mismatch, not a defect in the grammar itself.

**Consequence:** `pkgs.graphify` does not build at all, since it depends on 21 packages from this set.

### Steps To Reproduce
```console
$ nix build nixpkgs#python3Packages.tree-sitter-grammars.tree-sitter-python
error: builder failed with exit code 1
# ... PackageNotFoundError: No package metadata was found for python-tree-sitter-python

$ nix build nixpkgs#graphify
error: Cannot build '/nix/store/...-graphify-0.4.23.drv'.
       Reason: 1 dependency failed.
```
Reproduced identically on `python312Packages` and `python314Packages`, so this is not tied to a specific interpreter version.

### Expected behavior

The packages build. Either the metadata check resolves the correct distribution name, or it is skipped for this package set.

### Additional context

`pythonMetadataCheckHook` is added unconditionally in `mk-python-derivation.nix` when `pname`, `version`, `isPythonModule` and `pyproject == true` all hold — there is no per-derivation opt-out attribute, so downstream consumers cannot work around this cleanly without overriding the phase itself.

There is a second, unrelated problem with the same package set on darwin (all grammar bindings share the bare dyld install name `parser`, so only one grammar can be loaded per process). Filed separately.

### Notify maintainers

Not tagging anyone — happy to add maintainers if that is preferred.

### Metadata
```
nix: Determinate Nix 3.17.0 (Nix 2.33.3)
system: aarch64-darwin, macOS 26.3.1
nixpkgs: 1d4e0f865d68 (2026-06-29)
python3: 3.14.6
affected: python3Packages.tree-sitter-grammars.* (25 checked), pkgs.graphify 0.4.23
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550253
