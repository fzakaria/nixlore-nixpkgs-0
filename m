From: "patsoffice" <patsoffice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeCAD: Crash on launch
Date: Fri, 31 Jul 2026 23:15:12 +0000
Message-ID: <544607.c5148244093@nixpkgs.nixlore.dev>
In-Reply-To: <544607@nixpkgs.nixlore.dev>
References: <544607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544607#issuecomment-5148244093
X-GitHub-Login: patsoffice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Claude just helped me root-cause this (and I'm pretty sure I hit this with 1.0 on a Mac but my memory is a bit hazy here).

The expat crash reported in this thread isn't a Python 3.14 bug (it's **`coin3d` exporting a vendored copy of expat 2.2.10 that interposes on the real expat 2.8.2**). Python 3.14 only exposes it. The fix is one line in `coin3d` and pinning `python313` is treating the symptom.

### Root cause

Coin bundles expat 2.2.10 under `src/xml/expat` and exports all of its `XML_*` symbols from `libCoin.so`:
```
$ nm -D --defined-only libCoin.so.80 | grep -c ' T XML_'
66
$ strings -a libCoin.so.80 | grep '^expat_2'
expat_2.2.10
$ nm -D --defined-only libexpat.so.1 | grep -c ' T XML_'      # real expat 2.8.2
72
```
Coin's 2.2.10 copy has `XML_ParserCreate_MM` and `XML_SetHashSalt`, but **not** `XML_SetHashSalt16Bytes` (that symbol is new in expat 2.8.0).

`libCoin` appears earlier in FreeCAD's breadth-first link map (`freecad` > `libFreeCADGui` > `libCoin`) than the real `libexpat` does, since the latter only arrives indirectly via `libQt6Gui` > `libfontconfig` > `libexpat`. So Coin wins every `XML_*` lookup it defines and expat 2.8.2 only gets consulted for the symbols Coin lacks.

CPython 3.14's `_elementtree` was built against expat >= 2.8 and calls both, via the `pyexpat` capsule:
```
# _elementtree_XMLParser___init__
call *0x40(%rax)     > XML_ParserCreate_MM        > binds to Coin's 2.2.10
...
mov  0x61cf(%rip),%rsi          # &_Py_HashSecret
call *0xd8(%rcx)     > XML_SetHashSalt16Bytes     > not in Coin, falls through to 2.8.2
```
So a parser allocated with 2.2.10's smaller `XML_ParserStruct` is handed to 2.8.2 code, which reads field `+0x3a8` past the end of the allocation:
```
000000000000a330 <XML_SetHashSalt16Bytes>:
    a330:  test   %rdi,%rdi
    a333:  je     a3d0                     # parser NULL check — passes
    a339:  test   %rsi,%rsi
    a33c:  je     a3d0                     # salt NULL check — passes
    a350:  mov    %rdi,%rax
    a353:  mov    0x3a8(%rdi),%rdi         # <-- SIGSEGV (XML_SetHashSalt16Bytes+0x23)
```
That matches the reported trace exactly. Frame #0 in libc is just the signal trampoline; the real fault is frame #1.

This also explains why pinning `python313` works: 3.13's `_elementtree` calls the *old* `XML_SetHashSalt`, which Coin's 2.2.10 copy **does** export (so both calls land in Coin consistently and nothing straddles two ABIs). It's a genuine workaround it hides the symbol collision rather than removing it.

And it explains @RJGhugo's "open the Draft workbench > crash": `Mod/Draft/draftutils/params.py` uses ElementTree. Any ElementTree use is affected (Draft params, `importSVG`, CAM, FEM, and the Addon Manager's metadata parsing at startup).

### Minimal reproducer (no FreeCAD involved)

`LD_PRELOAD`ing `libCoin` reproduces its position in FreeCAD's link map:
```console
$ python3.14 -c 'import xml.etree.ElementTree as ET; ET.fromstring("<a/>")'
# exit 0

$ LD_PRELOAD=.../coin-4.0.10/lib/libCoin.so.80 \
  python3.14 -c 'import xml.etree.ElementTree as ET; ET.fromstring("<a/>")'
# exit 139 (SIGSEGV)

$ LD_PRELOAD=.../expat-2.8.2/lib/libexpat.so.1:.../coin-4.0.10/lib/libCoin.so.80 \
  python3.14 -c 'import xml.etree.ElementTree as ET; ET.fromstring("<a/>")'
# exit 0
```
### Fix

Coin has an upstream CMake option for exactly this, `USE_EXTERNAL_EXPAT` (default `OFF`). `src/xml/CMakeLists.txt` gates the vendored tree behind it:
```cmake
if(NOT EXPAT_FOUND)
  add_subdirectory(expat)
endif()
```
So in `pkgs/by-name/co/coin3d/package.nix`:
```nix
  buildInputs = [
    boost
    libGL
    libGLU
    expat
  ] ++ lib.optional stdenv.hostPlatform.isLinux libx11;

  cmakeFlags = [ "-DUSE_EXTERNAL_EXPAT=ON" ];
```
Verified locally (builds clean with no patching) and:

| | before | after |
|---|---|---|
| exported `XML_*` symbols | 66 | **0** |
| expat linkage | vendored 2.2.10 (static) | `libexpat.so.1` → 2.8.2 |
| reproducer above | exit 139 | exit 0 |

I also confirmed that across all 245 shared objects loaded into the crashing FreeCAD process, `libCoin.so.80` and `libexpat.so.1` are the **only** two that export `XML_*` symbols (so removing Coin's copy leaves exactly one expat in the process and nothing left to interpose).

Rebuild impact is small: `coin3d`'s reverse deps are `freecad`, `pivy`, `soqt`, `soxt`, `visp`, and `geant4`.

As an immediate workaround on the current build, without rebuilding anything:
```console
$ LD_PRELOAD=/nix/store/...-expat-2.8.2/lib/libexpat.so.1 freecad
```
That starts cleanly through Addon Manager metadata parsing. (My FreeCAD rebuild against the fixed Coin is still running -- almost an hour so far -- so the end-to-end confirmation above is at the symbol and reproducer level plus this `LD_PRELOAD` run of the current build.)

Happy to open the `coin3d` PR if no one else wants to.
