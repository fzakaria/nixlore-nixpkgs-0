From: "0xc1c4da" <0xc1c4da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/30] Qt6: enable MinGW cross-compilation
Date: Thu, 08 Jan 2026 16:06:48 +0000
Message-ID: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR enables cross-compilation of the Qt6 module set for MingW

After these changes, `pkgsCross.mingwW64.qt6.*` modules evaluate and build successfully, with the exception of:
- `qtwayland` is not applicable on Windows
- `qtwebengine` is not attempted in this PR; also not built by MSYS2 (and already wasn't on Darwin)
- `DBus`  had some multi-output cycle issues in nixpkgs I couldn't figure out, it's not that used on windows iirc, and Qt6 builds without it.

### Dependencies
- #476314 
- #476281 
- #476344 
- #476272 
- #476274 
- #476638  (used by `qtmultimedia`)

### Motivation

Qt6 is a critical framework for cross-platform applications. Enabling MinGW cross-compilation allows building Qt6-based Windows applications directly from Linux hosts using Nix, which is essential for CI/CD pipelines and reproducible Windows builds.

### Approach

This work closely follows MSYS2's mingw-w64-qt6-* packaging as the reference implementation. Where MSYS2 applies patches or uses specific configure flags, equivalent changes are made here. All referenced patches are attributed to MSYS2.

---

## Changes

### Standalone dependency packages

| Package | Change | Purpose |
|---------|--------|---------|
| `duktape` | Enable shared lib build + fix Windows install layout | Libproxy dependency |
| `libproxy` | Enable MinGW + MSYS2 backend install patch | Qt6 network proxy support |
| `libpq` | Enable MinGW + winpthreads + disable OAuth | Qt6 PostgreSQL driver |
| `mariadb-connector-c` | Add MySQL-compatible library symlinks | Qt6 MySQL driver |
| `unixODBC` | Enable MinGW + adjust configure flags | Qt6 ODBC driver |
| `re2` | Make gbenchmark test-only dependency | Unblock grpc → qtgrpc |
| `abseil-cpp` | Add winpthreads for pthread.h | gRPC dependency |
| `grpc` | Enable MinGW shared libs + disable cross codegen | Qt6 qtgrpc support |
| `jasper` | Enable MinGW + 3 MSYS2 patches | Qt6 JPEG-2000 support |
| `libheif`, `libde265` | Allow Windows platforms | Qt6 HEIF support |
| `libmng` | Propagate lcms2 for MinGW linking | Qt6 MNG support |
| `assimp` | Enable MinGW + 4 patches (version compat, DLL exports, import lib fix) | Qt6 qt3d dependency |

### Qt6 base layer

| Module | Change |
|--------|--------|
| `qtbase` | Platform-conditional deps (OpenGL/Vulkan/Wayland), enable SQL drivers on MinGW |
| `qtmultimedia` | Fix D3D11 header case sensitivity for cross builds |
| `qtdeclarative` | Add host Qt tools for QML tooling during cross builds |

### Qt6 modules with cross-compilation plumbing

All remaining Qt6 modules receive host Qt tool dependencies for cross builds:

`qtdatavis3d`, `qtdoc`, `qtgraphs`, `qtlottie`, `qtquick3d`, `qtquicktimeline`, `qtlocation`, `qtpositioning`, `qtremoteobjects`, `qtscxml`, `qtvirtualkeyboard`, `qtwebview`, `qtquick3dphysics`, `qtquickeffectmaker`, `qttranslations`


## Validation

`nix build` with & without `pkgsCross.mingwW64` i.e:

`nix build .#pkgsCross.mingwW64.qt6.qtbase --no-link -L`
`nix build .#pkgsCross.mingwW64.qt6.qtdeclarative --no-link -L`
`nix build .#pkgsCross.mingwW64.qt6.qtmultimedia --no-link -L`
`nix build .#pkgsCross.mingwW64.qt6.qt3d --no-link -L`

```bash
for mod in qt5compat qtbase qtcharts qtconnectivity qtdatavis3d \
           qtdeclarative qtgrpc qtimageformats qtlocation qtlottie \
           qtmultimedia qtpositioning qtquick3d qtquick3dphysics \
           qtquickeffectmaker qtquicktimeline qtremoteobjects qtscxml \
           qtsvg qttranslations qtvirtualkeyboard qtwebchannel qtwebsockets \
           qtwebview qt3d qtgraphs; do
  nix build .#pkgsCross.mingwW64.qt6.$mod --no-link -L || echo "FAILED: $mod"
done
```

---

## Things done

- Built on platform:
  - [x] x86_64-linux (cross-compiling to x86_64-w64-mingw32)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

## References

- MSYS2 mingw-w64-qt6-* packages: https://github.com/msys2/MINGW-packages/tree/master/mingw-w64-qt6-base
- MSYS2 dependency packages (assimp, jasper, grpc, etc.) referenced individually in commit messages

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478115
base-commit: 417662c695a7f10ada76b30f866ac65f92d61883
