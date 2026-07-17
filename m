From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vtk: fix build with gdal-3.13; vtk_9_6: 9.6.0 -> 9.6.2; python3Packages.vtk: drop wslink; vtk: propagate qttools;
Date: Fri, 17 Jul 2026 07:35:40 +0000
Message-ID: <537721.r4720137169@nixpkgs.nixlore.dev>
In-Reply-To: <537721@nixpkgs.nixlore.dev>
References: <537721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537721#pullrequestreview-4720137169
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There also seems to be a build failure of `vtk_9_6`:

```
vtk> CMake Error at /nix/store/4xbpqb1b2xkb4h8c6dzbm3yygc28bi02-python3.14-openusd-26.05/cmake/pxrTargets.cmake:42 (message):
vtk>   Some (but not all) targets in this export set were already defined.
vtk>
vtk>   Targets Defined: pegtl
vtk>
vtk>   Targets not yet defined: usd_m, boost, python, arch, tf, gf, js, trace,
vtk>   work, plug, vt, ts, ar, kind, sdf, sdr, pcp, usd, usdGeom, usdVol,
vtk>   usdMedia, usdShade, usdLux, usdProc, usdRender, usdHydra, usdRi,
vtk>   usdSemantics, usdSkel, usdUI, usdUtils, usdPhysics, usdAbc, usdDraco,
vtk>   sdrOsl, usdShaders, vdf, ef, esf, esfUsd, exec, execUsd, execGeom, execIr,
vtk>   usdValidation, usdGeomValidators, usdPhysicsValidators, usdShadeValidators,
vtk>   usdSkelValidators, usdUtilsValidators, garch, hf, hio, cameraUtil, pxOsd,
vtk>   geomUtil, glf, hgi, hgiGL, hgiInterop, hd, hdar, hdGp, hdsi, hdSt, hdx,
vtk>   hdStorm, hdEmbree, hioOpenEXR, hioAvif, usdImaging, usdImagingGL,
vtk>   usdProcImaging, usdSkelImaging, usdVolImaging, usdAppUtils, usdviewq,
vtk>   sdrGlslfx
vtk>
vtk> Call Stack (most recent call first):
vtk>   /nix/store/4xbpqb1b2xkb4h8c6dzbm3yygc28bi02-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
vtk>   CMake/vtkModule.cmake:5394 (find_package)
vtk>   IO/USD/CMakeLists.txt:4 (vtk_module_find_package)
```

Not sure what that is all about. `vtk_9_5` is fine, likely because it doesn't do `openusd` yet.
