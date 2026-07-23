From: "TermGrecos" <TermGrecos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: freecad
Date: Thu, 23 Jul 2026 17:08:14 +0000
Message-ID: <544931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544931
X-GitHub-Login: TermGrecos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Add freecad into the configuration and build.

I use:

sudo nix-channel --update nixos; sudo nixos-rebuild switch

for regular system updating.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/339135987

### Relevant log output
```console
Too much scroll to the beginning. The end part is this:

[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkStreamerBase.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkStreamingTessellator.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkStripper.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkStructuredGridAppend.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkStructuredGridOutlineFilter.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSurfaceNets2D.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSurfaceNets3D.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplates2D.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplates3D.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplatesCutter3D.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTensorGlyph.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThreshold.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThresholdPoints.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTransposeTable.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleFilter.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleMeshPointNormals.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeBender.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeFilter.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridQuadricDecimation.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridToExplicitStructuredGrid.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorDot.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorNorm.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVoronoi2D.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkWindowedSincPolyDataFilter.cxx.o
[ 39%] Linking CXX shared library ../../lib/libvtkFiltersCore.so
[ 39%] Built target FiltersCore
make: *** [Makefile:136: all] Error 2
error: Cannot build '/nix/store/8hvkqqkgx1g49ygljzkpqknrn179c8nx-vtk-9.5.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/myvw92h13zjnbs2limyl0xhqdkh81z0c-vtk-9.5.2
error: Cannot build '/nix/store/093csc8321x59zapr6n5jckzwkysp9gc-freecad-1.1.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/79ip3r2fcs81lhzmiws2r3s316xprsj7-freecad-1.1.1
error: Cannot build '/nix/store/1g9cd2kv7fnx2c5mkp1zrdnxd384zl98-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7nqar0ha1di3nrbab6sl4fvw5sjb70w8-user-environment
error: Cannot build '/nix/store/6hfj8g32ywv3cmdqi5nzkdqpr5x2viac-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/22qzai15y480kn4g543f80fbddyihpbm-etc
error: Cannot build '/nix/store/bhxxnni2yx23z77qggmx8w1d84za5z6f-nixos-system-nixos-26.11pre1037713.241313f4e8e5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zkpr7j4vcwmfgw640zzb5rlhndk1pib5-nixos-system-nixos-26.11pre1037713.241313f4e8e5
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.

[termg@nixos:~]$
```
### Additional context

I built fine without freecad and it seems like this has been going on for over a week now. I don't believe I use anything special going on with FreeCAD. Some extensions were added without being used, mostly for woodworking. I can't get freecad to come up, so I don't know the specific ones at this time.

### System metadata

[termg@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11pre1037713.241313f4e8e5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos, nixos-unstable, nixpkgs"`
 - nixpkgs: `/nix/store/nglsl733qnyv4yz93fx4zcfqzqgrh5wn-nixos/nixos`

[termg@nixos:~]$

### Notify maintainers

@srounce

@LordGrimmauld

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544931
