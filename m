From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Sun, 17 Aug 2025 21:28:29 +0000
Message-ID: <433252.c3194663769@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#issuecomment-3194663769
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, seems to fail on Darwin:
```
[5897/5946] Building CXX object src/TKIVtkDraw/CMakeFiles/TKIVtkDraw.dir/__/IVtkDraw/IVtkDraw_Interactor.cxx.o  │
FAILED: src/TKIVtkDraw/CMakeFiles/TKIVtkDraw.dir/__/IVtkDraw/IVtkDraw_Interactor.cxx.o                          │
/nix/store/yr2068d9m3nsc3g5gbjgj1n3fbr9rb89-clang-wrapper-19.1.7/bin/clang++ -DGLAD_API_CALL_EXPORT -DGL_SILENCE│
_DEPRECATION -DHAVE_FREETYPE -DHAVE_OPENGL_EXT -DHAVE_RAPIDJSON -DHAVE_TK -DHAVE_VTK -DOCC_CONVERT_SIGNALS -DTKI│
VtkDraw_EXPORTS -DVTK_OPENGL2_BACKEND -Dkiss_fft_scalar=double -I/nix/var/nix/builds/nix-build-opencascade-occt-│
7.8.1.drv-65730-2415835053/occt-V7_8_1-bd2a789/build/include/opencascade -isystem /nix/store/j5y7cci6v0mjjx6zql9│
nsymf6xgs5d79-freetype-2.13.3-dev/include/freetype2 -isystem /nix/store/bzi1vwwmpk3m2fjsf6kld9hfjap106af-vtk-9.5│
.0/include/vtk -isystem /nix/store/bzi1vwwmpk3m2fjsf6kld9hfjap106af-vtk-9.5.0/include/vtk/token -isystem /nix/st│
ore/bzi1vwwmpk3m2fjsf6kld9hfjap106af-vtk-9.5.0/include/vtk/vtkkissfft -isystem /nix/store/bzi1vwwmpk3m2fjsf6kld9│
hfjap106af-vtk-9.5.0/include/vtk/vtkglad -stdlib=libc++  -fexceptions -fPIC -Wall -Wextra -Wshorten-64-to-32 -O3│
 -DNDEBUG -std=gnu++17 -isysroot /nix/store/hjmg118wbm4fkdinkxvvvd9y6m2rbf5a-apple-sdk-11.3/Platforms/MacOSX.pla│
tform/Developer/SDKs/MacOSX.sdk -fPIC -fopenmp=libomp -MD -MT src/TKIVtkDraw/CMakeFiles/TKIVtkDraw.dir/__/IVtkDr│
aw/IVtkDraw_Interactor.cxx.o -MF src/TKIVtkDraw/CMakeFiles/TKIVtkDraw.dir/__/IVtkDraw/IVtkDraw_Interactor.cxx.o.│
d -o src/TKIVtkDraw/CMakeFiles/TKIVtkDraw.dir/__/IVtkDraw/IVtkDraw_Interactor.cxx.o -c /nix/var/nix/builds/nix-b│
uild-opencascade-occt-7.8.1.drv-65730-2415835053/occt-V7_8_1-bd2a789/src/IVtkDraw/IVtkDraw_Interactor.cxx       │
/nix/var/nix/builds/nix-build-opencascade-occt-7.8.1.drv-65730-2415835053/occt-V7_8_1-bd2a789/src/IVtkDraw/IVtkD│
raw_Interactor.cxx:22:10: fatal error: 'GL/glx.h' file not found                                                │
   22 | #include <GL/glx.h>                                                                                     │
      |          ^~~~~~~~~~                                                                                     │
1 error generated.
```
