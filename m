From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NASM gets pulled into builds even when not targeting x86
Date: Sun, 29 Nov 2026 21:18:30 +0000
Message-ID: <595230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595230
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NASM (`nasm`) is an assembler for exclusively the x86 architecture. There should be *veeeeery few* situations where it makes sense to add it to `nativeBuildInputs` despite `stdenv.hostPlatform.isx86 == false` (for example, `tiny8086` uses it for assembling a custom BIOS that it - an 8086 emulator - will use). <del>So seeing `nasm` getting built on my powerpc64-linux system for absolutely no reason makes my head hurt…</del>

**Incomplete** list of things that unconditionally pull in NASM on non-x86 for very likely no benefit. Feel free to extend & strike things out if they're fixed / have a usage for NASM on non-x86.

- [ ] [`cemu`](https://github.com/NixOS/nixpkgs/blob/f44fcc555bd0f68e5b02a9eb941ffa81b58c7dbf/pkgs/by-name/ce/cemu/package.nix#L87)
- [x] [`ceph`](https://github.com/NixOS/nixpkgs/blob/bb34e218ca465d6e283b4afbd986a36ed3a7aa35/pkgs/by-name/ce/ceph/ceph.nix#L161) (#593902)
- [x] [`cosmic-bg`](https://github.com/NixOS/nixpkgs/blob/f44fcc555bd0f68e5b02a9eb941ffa81b58c7dbf/pkgs/by-name/co/cosmic-bg/package.nix#L41) (#595807)
- [x] [`cosmic-viewer`](https://github.com/NixOS/nixpkgs/blob/d848f5dd2e07c82466e9faf3a96f560485d429dd/pkgs/by-name/co/cosmic-viewer/package.nix#L33) (#595807)
- [x] [`dav1d`](https://github.com/NixOS/nixpkgs/blob/f44fcc555bd0f68e5b02a9eb941ffa81b58c7dbf/pkgs/by-name/da/dav1d/package.nix#L47) (#595211)
- [x] [`gst_all_1.gst-plugins-rs`](https://github.com/NixOS/nixpkgs/blob/e713fda5ec9fad59317d86214b1ee646a11896ea/pkgs/development/libraries/gstreamer/rs/default.nix#L265) (#595194)
- [ ] [`itgmaniaPackages.itgmania-unwrapped`](https://github.com/NixOS/nixpkgs/blob/bb34e218ca465d6e283b4afbd986a36ed3a7aa35/pkgs/by-name/it/itgmania/unwrapped.nix#L39)
- [ ] [`kodi`](https://github.com/NixOS/nixpkgs/blob/f44fcc555bd0f68e5b02a9eb941ffa81b58c7dbf/pkgs/applications/video/kodi/unwrapped.nix#L293)
- [x] [`lame`](https://github.com/NixOS/nixpkgs/blob/f44fcc555bd0f68e5b02a9eb941ffa81b58c7dbf/pkgs/by-name/la/lame/package.nix#L6) (#595201)
- [x] [`libjpeg_turbo`](https://github.com/NixOS/nixpkgs/blob/f44fcc555bd0f68e5b02a9eb941ffa81b58c7dbf/pkgs/by-name/li/libjpeg_turbo/package.nix#L61) (#595680)
- [ ] [`mozjpeg`](https://github.com/NixOS/nixpkgs/blob/f44fcc555bd0f68e5b02a9eb941ffa81b58c7dbf/pkgs/by-name/mo/mozjpeg/package.nix#L40)
- [x] [`openh264`](https://github.com/NixOS/nixpkgs/blob/f44fcc555bd0f68e5b02a9eb941ffa81b58c7dbf/pkgs/by-name/op/openh264/package.nix#L41) (#595811)
- [ ] [`rav1d`](https://github.com/NixOS/nixpkgs/blob/f44fcc555bd0f68e5b02a9eb941ffa81b58c7dbf/pkgs/by-name/ra/rav1d/package.nix#L27)
- [x] [`rav1e`](https://github.com/NixOS/nixpkgs/blob/f44fcc555bd0f68e5b02a9eb941ffa81b58c7dbf/pkgs/by-name/ra/rav1e/package.nix#L27) (#595235)
- [ ] [`ringracers`](https://github.com/NixOS/nixpkgs/blob/f44fcc555bd0f68e5b02a9eb941ffa81b58c7dbf/pkgs/by-name/ri/ringracers/package.nix#L45)
- [ ] [`rmg`](https://github.com/NixOS/nixpkgs/blob/f44fcc555bd0f68e5b02a9eb941ffa81b58c7dbf/pkgs/by-name/rm/rmg/package.nix#L45)
- [ ] [`scummvm`](https://github.com/NixOS/nixpkgs/blob/f44fcc555bd0f68e5b02a9eb941ffa81b58c7dbf/pkgs/by-name/sc/scummvm/package.nix#L64)
- [ ] [`srb2kart`](https://github.com/NixOS/nixpkgs/blob/f44fcc555bd0f68e5b02a9eb941ffa81b58c7dbf/pkgs/by-name/sr/srb2kart/package.nix#L44)
- [ ] [`stepmania`](https://github.com/NixOS/nixpkgs/blob/f44fcc555bd0f68e5b02a9eb941ffa81b58c7dbf/pkgs/by-name/st/stepmania/package.nix#L60)
- [x] [`x265`](https://github.com/NixOS/nixpkgs/blob/d848f5dd2e07c82466e9faf3a96f560485d429dd/pkgs/by-name/x2/x265/package.nix#L90) (#595247)

Going through some of them rn.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/595230
