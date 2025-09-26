From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.folium
Date: Fri, 26 Sep 2025 15:23:32 +0000
Message-ID: <446376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446376
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-build -A python3Packages.folium

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/eval/1818806?filter=folium&compare=1818796&full=
https://hydra.nixos.org/build/308277183/nixlog/1

### Relevant log output
```console
https://hydra.nixos.org/eval/1818806?filter=folium&compare=1818796&full=
https://hydra.nixos.org/build/308277183/nixlog/1


Executing pythonImportsCheckPhase
Check whether the following modules can be imported: folium
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/selenium -k not\ \(test__repr_png_is_bytes\)\ and\ not\ \(test_geojson\)\ and\ not\ \(test_heat_map_with_weights\)\ and\ not\ \(test_json_request\)\ and\ not\ \(test_notebook\)\ and\ not\ \(test_valid_png_size\)\ and\ not\ \(test_valid_png\)\ and\ not\ \(test_timedynamic_geo_json\)
============================= test session starts ==============================
platform linux -- Python 3.13.7, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 218 items / 1 error / 10 deselected / 208 selected                   

==================================== ERRORS ====================================
______________ ERROR collecting tests/snapshots/test_snapshots.py ______________
ImportError while importing test module '/build/source/tests/snapshots/test_snapshots.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/snapshots/test_snapshots.py:8: in <module>
    from pixelmatch.contrib.PIL import pixelmatch
E   ModuleNotFoundError: No module named 'pixelmatch'
=========================== short test summary info ============================
ERROR tests/snapshots/test_snapshots.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 10 deselected, 1 error in 1.75s ========================
```
### Additional context

Noted on nixpkgs-review from #444225

### System metadata

https://hydra.nixos.org/eval/1818806?filter=folium&compare=1818796&full=
https://hydra.nixos.org/build/308277183/nixlog/1

### Notify maintainers

@NixOS/geospatial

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
GitHub: https://github.com/NixOS/nixpkgs/issues/446376
