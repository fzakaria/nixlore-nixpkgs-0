From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.geoarrow-c - module 'geoarrow.c._lib' has no attribute 'GEOARROW_GEOMETRY_TYPE_GEOMETRY'
Date: Wed, 17 Sep 2025 07:55:36 +0000
Message-ID: <443678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443678
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Latest master

### Steps to reproduce

With latest master version:
```
nix-build -A python3Packages.geoarrow-c

```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/306680644

### Relevant log output
```console
Check whether the following modules can be imported: geoarrow.c
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/hicwg2nmbbg7yf7i0gn719fc0700awfw-python3.13-geoarrow-c-0.1.3/lib/python3.13/site-packages/geoarrow/c/__init__.py", line 13, in <module>
    from .lib import GeometryType, Dimensions, CoordType, EdgeType, CrsType
  File "/nix/store/hicwg2nmbbg7yf7i0gn719fc0700awfw-python3.13-geoarrow-c-0.1.3/lib/python3.13/site-packages/geoarrow/c/lib.py", line 13, in <module>
    class GeometryType:
    ...<26 lines>...
        GEOMETRYCOLLECTION = _lib.GEOARROW_GEOMETRY_TYPE_GEOMETRYCOLLECTION
  File "/nix/store/hicwg2nmbbg7yf7i0gn719fc0700awfw-python3.13-geoarrow-c-0.1.3/lib/python3.13/site-packages/geoarrow/c/lib.py", line 26, in GeometryType
    GEOMETRY = _lib.GEOARROW_GEOMETRY_TYPE_GEOMETRY
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'geoarrow.c._lib' has no attribute 'GEOARROW_GEOMETRY_TYPE_GEOMETRY'
```
### Additional context

Hydra jobs: https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.geoarrow-c.x86_64-linux/all

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.05 (Warbler), 25.05.20250721.92c2e04`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - channels(imincik): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/store/fsfmxh9ls5a0p78ixchmi32axb8gsll6-source`
```
### Notify maintainers

@NixOS/geospatial
@cpcloud

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443678
