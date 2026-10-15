From: "someonewithpc" <someonewithpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] opencascade-occt: build with `-fno-ipa-cp-clone` on GCC 16
Date: Thu, 15 Oct 2026 23:41:08 +0000
Message-ID: <574647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574647
X-GitHub-Login: someonewithpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 at `-O3` miscompiles OCCT 7.9.3. Classifying any point on an edge or vertex of a solid segfaults, and so do booleans where faces touch along a line. FreeCAD crashes on a cube minus an inscribed cylinder. This PR builds OCCT with `-fno-ipa-cp-clone` when the compiler is GCC 16 or newer

## Reproduce

FreeCAD:
```python
Part.makeBox(10, 10, 10).isInside(FreeCAD.Vector(0, 0, 5), 1e-7, True)
```
OCCT's own DRAWEXE crashes too, so FreeCAD only exposes it:
```tcl
pload MODELING; box b 10 10 10; point p 0 0 5; bclassify b p
```
A Part Box of 10 mm, a Cylinder of radius 5 at (5, 5, 0) and a Cut of the two segfaults on recompute. With this PR the Cut computes 214.602 mm³.
```
#0  Extrema_ExtCC::Perform()                                   libTKGeomBase.so.7.9
#1  Extrema_ExtCC::Extrema_ExtCC(Adaptor3d_Curve const&, Adaptor3d_Curve const&, double, ...)
#2  BRepClass3d_BndBoxTreeSelectorLine::Accept(int const&)     libTKTopAlgo.so.7.9
#3  NCollection_UBTree<int, Bnd_Box>::Select(...) [clone .constprop.1] [clone .isra.0]
#4  BRepClass3d_SClassifier::Perform(BRepClass3d_SolidExplorer&, gp_Pnt const&, double)
#5  BOPTools_AlgoTools::ComputeState(gp_Pnt const&, TopoDS_Solid const&, double, ...)
...
#9  BOPAlgo_FillIn3DParts::Perform()                           libTKBO.so.7.9
```
## Cause

`SClassifier::Perform` walks a box tree first with a point selector, then with a line selector, through the recursive `NCollection_UBTree::Select`. IPA-CP clones `Select` once per selector type. Then it redirects the recursive call inside the point clone to the line clone. So `BRepClass3d_BndBoxTreeSelectorLine::Accept` runs on a point selector and reads a curve from stale stack memory

This is a [GCC bug](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=127917), not an OCCT one. GCC 15.3, GCC 14.4 and Clang 21 build correct code, and so does GCC 16 with `-O2`, `-fno-ipa-cp` or `-fno-ipa-cp-clone`. The GCC bug has two standalone C++ testcases with no OCCT code, both clean under ASan and UBSan. It started on GCC trunk between 2026-01-13 and 2026-01-15, most likely with 3fd5a1e76bb ("ipa-cp: Better opportunity evaluation and ranking"). The fix is on GCC master as [r17-5258](https://gcc.gnu.org/g:ebd81e6e396d3d50e4ac89404e45f5d2029a186d), and Martin Jambor plans to backport it to GCC 16 for 16.3. Until nixpkgs' GCC 16 has the fix, OCCT still needs the flag

GCC bug: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=127917
OCCT issue: https://github.com/Open-Cascade-SAS/OCCT/issues/1637
FreeCAD issue: https://github.com/FreeCAD/FreeCAD/issues/33616

OCCT 8.0 does not appear to be affected, because Open-Cascade-SAS/OCCT@bfa0311ef0 made `Select` iterative. The flag only applies to versions before 8, so it goes away with the update to OCCT 8. Once GCC ships a fix, the condition can get an upper bound on the compiler version too

A new install check runs the DRAW repro above and fails the build unless the point classifies as ON. It passes on x86_64-linux with this PR, and the same script segfaults against the current nixpkgs OCCT, so it catches the miscompile if the flag is dropped too early or a later GCC breaks it another way

On Linux this rebuilds OCCT and its dependents, VTK included. Darwin builds with Clang, so the flag doesn't apply there, but the new install check rebuilds OCCT and its dependents on Darwin too

This PR was prepared with help from Claude Code (an LLM). I reviewed the change, and I ran the build and the repros above myself

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574647
base-commit: 702bd73595507fbbc3108efa20e1c00125c0fb7a
