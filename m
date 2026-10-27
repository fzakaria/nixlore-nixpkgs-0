From: "VictorVow" <VictorVow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?xdotool:_libxdo_missing_libXext_in_RUNPATH_=E2=80=94_binary_fai?= =?utf-8?q?ls_to_start_(nixos-unstable)?=
Date: Tue, 27 Oct 2026 21:23:42 +0000
Message-ID: <579798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579798
X-GitHub-Login: VictorVow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`xdotool` 4.20260303.1 in current nixos-unstable fails to start: `libxdo.so.4` has a NEEDED entry for `libXext.so.6` but libXext is not in its RUNPATH, so the dynamic loader can't resolve it.

### Steps To Reproduce

```sh
nix run nixpkgs/nixos-unstable#xdotool -- --version
# xdotool: error while loading shared libraries: libXext.so.6: cannot open shared object file
```

Inspecting the closure:

```console
$ readelf -d …-xdotool-4.20260303.1/lib/libxdo.so.4 | grep -E 'NEEDED|RUNPATH'
 NEEDED        libX11.so.6
 NEEDED        libXtst.so.6
 NEEDED        libXinerama.so.1
 NEEDED        libxkbcommon.so.0
 NEEDED        libc.so.6
 RUNPATH       […libx11…/lib : …libxtst…/lib : …libxinerama…/lib : …libxkbcommon…/lib : …glibc…/lib]

$ ldd …-xdotool-4.20260303.1/bin/xdotool | grep 'not found'
        libXext.so.6 => not found
```

`libXext.so.6` is needed (transitively, by `libxdo`) but the package's `buildInputs` doesn't include `libXext`, so it isn't captured in the RUNPATH.

### Expected behavior

`xdotool` runs without setting `LD_LIBRARY_PATH`.

### Workaround

```nix
(pkgs.symlinkJoin {
  name = "xdotool-fixed";
  paths = [ pkgs.xdotool ];
  buildInputs = [ pkgs.makeWrapper ];
  postBuild = ''
    wrapProgram $out/bin/xdotool \
      --set LD_LIBRARY_PATH ${pkgs.libXext}/lib
  '';
})
```

### Likely fix

Add `libXext` to `buildInputs` in `pkgs/by-name/xd/xdotool/package.nix` (or wherever the xdotool derivation lives). Possibly a recent refactor dropped it — the package worked on earlier unstable revs.

### Metadata

- System: `x86_64-linux`, NixOS
- nixpkgs rev: `d407951447dcd00442e97087bf374aad70c04cea` (nixos-unstable)
- Package: `xdotool 4.20260303.1` (`/nix/store/992h4k1s2c0ma186wyc7a3080wrh1cc6-xdotool-4.20260303.1`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579798
