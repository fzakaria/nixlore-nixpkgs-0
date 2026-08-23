From: "SeeDborg" <SeeDborg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: ut2004 (Unreal Tournament 2004, OldUnreal patch)
Date: Sun, 23 Aug 2026 22:24:28 +0000
Message-ID: <555875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555875
X-GitHub-Login: SeeDborg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

nixpkgs already has `ut1999` (Unreal Tournament GOTY / 1999), which uses `autoPatchelfHook` to patch the OldUnreal Linux binaries against nix store libraries. There is currently no equivalent `ut2004` package for Unreal Tournament 2004, even though OldUnreal now provides an official, Epic-sanctioned free installer and community patch (3374) for UT2004 as well, with the same kind of Linux binary distribution model as UT99.

### Why this would be useful

- UT2004 is now freely distributable (Epic-sanctioned, same as UT99/Unreal Gold)
- The official Linux installer (https://github.com/OldUnreal/FullGameInstallers/tree/master/Linux) works, but relies on FHS assumptions that fail out of the box on NixOS (binaries can't find their dynamic libraries without `steam-run` or similar FHS wrappers)
- I've confirmed that patching the installed binaries with `autoPatchelfHook`, following the same approach as `ut1999`, works well and avoids FHS-sandboxing side effects I ran into with `steam-run`/`gamescope` workarounds (XWayland/NVIDIA performance bug, gamescope cursor bug)

### Working proof of concept

Tested locally on NixOS (nixos-unstable) with an existing UT2004 3374 installation:

​```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation {
  pname = "ut2004-patched";
  version = "3374";

  src = ./UT2004; # local install dir in this PoC

  dontBuild = true;
  dontConfigure = true;

  nativeBuildInputs = [ pkgs.autoPatchelfHook ];

  buildInputs = with pkgs; [
    stdenv.cc.cc.lib
    sdl3
    libGL
    libglvnd
    openal
    libx11
    libxext
    libxrandr
    libxi
    libxcursor
    libxfixes
    libxkbcommon
    wayland
    zlib
  ];

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -r . $out/
    chmod -R u+w $out
    rm -f $out/System/libSDL3.so*
    runHook postInstall
  '';

  appendRunpaths = [ "${placeholder "out"}/System" ];
}
​```
Note: `libomp.so.5` bundled by the game had to be kept as-is (not removed like the other bundled libs), since nixpkgs' `openmp` package ships `libomp.so` without the `.5` suffix and `autoPatchelfHook` doesn't resolve that automatically.

This builds and runs correctly (144 FPS stable, no XWayland composition issues, correct cursor behavior in menus) — all three of which were broken when running the same install through `steam-run`/`gamescope`.

### What's missing for a real `pkgs/by-name/ut/ut2004` package

Unlike this PoC (which points `src` at an already-installed local directory), a proper package needs to fetch and build the game from scratch, similar to how `ut1999`'s `package.nix` combines `fetchurl` for the base game ISO (archive.org) and the OldUnreal patch release, then assembles the final tree in `installPhase`. UT2004's install process is a bit different (unshield-based CAB extraction from the original ISO, per OldUnreal's own `install-ut2004.sh`), so this would need proper `nix-prefetch-url`-pinned sources and probably `unshield` as a build input.

I'd be happy to help work on this if someone more experienced with the `ut1999` package structure wants to collaborate, or if a maintainer can point me in the right direction for adapting `ut1999`'s ISO-fetching approach for UT2004's specifics (unshield CAB extraction).

### Related

- Existing package: `pkgs/by-name/ut/ut1999/package.nix`
- OldUnreal UT2004 installer: https://github.com/OldUnreal/FullGameInstallers/tree/master/Linux
- OldUnreal UT2004 patches: https://github.com/OldUnreal/UT2004Patches

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555875
