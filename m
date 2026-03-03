From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.inkex on powerpc64
Date: Tue, 03 Mar 2026 13:10:22 +0000
Message-ID: <496213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496213
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Build `python3Packages.inkex` on powerpc64-linux

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
=================================== FAILURES ===================================
_____ TestDxfInputBasic.test_comparison_()_io/Testdata - 2018 - Binary.dxf _____

self = <tests.test_dxf_input.TestDxfInputBasic testMethod=test_comparison_()_io/Testdata - 2018 - Binary.dxf>

    def _test_method(self):
>       self._test_comparison(comparison, file, addout)

inkex/tester/__init__.py:346: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
inkex/tester/__init__.py:410: in _test_comparison
    self.assertCompare(
inkex/tester/__init__.py:431: in assertCompare
    effect = self.assertEffect(infile, args=args)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
inkex/tester/__init__.py:196: in assertEffect
    effect.run(args, output=output)
inkex/base.py:255: in run
    self.save_raw(self.effect())
                  ^^^^^^^^^^^^^
dxf_input.py:1627: in effect
    exporter(vals)
dxf_input.py:1107: in export_insert
    elem.transform.add_rotate(rotated_angle, -cx, cy)
inkex/transforms.py:538: in add_rotate
    self.callback(self)
inkex/elements/_base.py:151: in _set_attr
    self.set(attr, str(new_item))
inkex/elements/_base.py:201: in set
    setattr(self, prop, cls(value))
                        ^^^^^^^^^^
inkex/transforms.py:405: in __init__
    self._set_matrix(matrix)
inkex/transforms.py:418: in _set_matrix
    getattr(self, "add_" + func.lower())(*strargs(values))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = Transform(((1, 0, 0), (0, 1, 0))), args = ()

    def add_matrix(self, *args):
        """Add matrix in order they appear in the svg hexad"""
        if len(args) == 1:
            t = Transform(args[0])
        elif len(args) == 2 or len(args) == 6:
            t = Transform(args)
        else:
>           raise ValueError(f"Invalid number of arguments {args}")
E           ValueError: Invalid number of arguments ()

inkex/transforms.py:477: ValueError
```
### Additional context

[90pc93pscz1md3cg8yan3zxzv979dxni-python3.13-inkex-1.4.3.drv.log](https://github.com/user-attachments/files/25716015/90pc93pscz1md3cg8yan3zxzv979dxni-python3.13-inkex-1.4.3.drv.log)

All of the binary dxf tests are failing in the same way:
```
=========================== short test summary info ============================
FAILED tests/test_dxf_input.py::TestDxfInputBasic::test_comparison_()_io/Testdata - 2018 - Binary.dxf - ValueError: Invalid number of arguments ()
FAILED tests/test_dxf_input.py::TestDxfBinary::test_binary_2000 - ValueError: Invalid number of arguments ()
FAILED tests/test_dxf_input.py::TestDxfBinary::test_binary_2004 - ValueError: Invalid number of arguments ()
FAILED tests/test_dxf_input.py::TestDxfBinary::test_binary_2007 - ValueError: Invalid number of arguments ()
FAILED tests/test_dxf_input.py::TestDxfBinary::test_binary_2010 - ValueError: Invalid number of arguments ()
FAILED tests/test_dxf_input.py::TestDxfBinary::test_binary_2013 - ValueError: Invalid number of arguments ()
FAILED tests/test_dxf_input.py::TestDxfBinary::test_binary_2018 - ValueError: Invalid number of arguments ()
```
```
self = Transform(((1, 0, 0), (0, 1, 0))), args = ()

    def add_matrix(self, *args):
        """Add matrix in order they appear in the svg hexad"""
        if len(args) == 1:
            t = Transform(args[0])
        elif len(args) == 2 or len(args) == 6:
            t = Transform(args)
        else:
>           raise ValueError(f"Invalid number of arguments {args}")
E           ValueError: Invalid number of arguments ()

inkex/transforms.py:477: ValueError
```
Maybe someone here is familiar enough to inkex to help me with debugging before I open an issue upstream? :)

### System metadata

 - system: `"powerpc64-linux"`
 - host os: `Linux 6.18.15+deb14-powerpc64, Debian GNU/Linux, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/puna/Development/nixpkgs`

### Notify maintainers

@dotlambda

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496213
