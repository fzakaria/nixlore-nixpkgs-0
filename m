From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-desktop-portal-phosh: pkgsCross.aarch64-multiplatform.xdg-desktop-portal-phosh fails on x86_64-linux
Date: Tue, 14 Apr 2026 21:05:00 +0000
Message-ID: <510098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510098
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Cross compilation fails with: `nix build .#pkgsCross.aarch64-multiplatform.xdg-desktop-portal-phosh`

### Steps to reproduce

`nix build .#pkgsCross.aarch64-multiplatform.xdg-desktop-portal-phosh`
```
       > subprojects/pfs/data/meson.build:41:17: ERROR: Program 'glib-compile-schemas' not found or not executable
```
With the workaround of adding glib to nativeBuildInputs for glib-compile-schemas it still fails as:
```
   Compiling xdg-desktop-portal-phosh v0.1.0 (/build/source)
error: linking with `/nix/store/kilyfvfmh9x9rlaj47ph1916lbc1pnsr-gcc-wrapper-14.3.0/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/kilyfvfmh9x9rlaj47ph1916lbc1pnsr-gcc-wrapper-14.3.0/bin/cc" "-m64" "/build/rustci3bkRW/symbols.o" "<126 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/source/bui>
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/i839kg98izahkn1iq17sn3wliliic7pm-binutils-2.44/bin/ld: skipping incompatible /nix/store/ynb4jjn454c1ylm1i09kr329ckpkhch2-libadwaita-aarch64-unknown-linux-gnu-1.8.2/lib/libadwaita-1>
          /nix/store/i839kg98izahkn1iq17sn3wliliic7pm-binutils-2.44/bin/ld: cannot find -ladwaita-1: No such file or directory
          /nix/store/i839kg98izahkn1iq17sn3wliliic7pm-binutils-2.44/bin/ld: skipping incompatible /nix/store/ynb4jjn454c1ylm1i09kr329ckpkhch2-libadwaita-aarch64-unknown-linux-gnu-1.8.2/lib/libadwaita-1>
          /nix/store/i839kg98izahkn1iq17sn3wliliic7pm-binutils-2.44/bin/ld: skipping incompatible /nix/store/lsl92sd7pxrpwimwpc4gmiqpvrx8dq8r-gtk4-aarch64-unknown-linux-gnu-4.20.3/lib/libgtk-4.so when >
          /nix/store/i839kg98izahkn1iq17sn3wliliic7pm-binutils-2.44/bin/ld: cannot find -lgtk-4: No such file or directory
...
```
with one more change (done analog to other rust packages such as `pwvucontrol`) it passes:

diff
```patch
--- a/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  glib,
   lib,
   fetchFromGitLab,
   gnome-desktop,
@@ -47,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     rustc
     desktop-file-utils
+    glib
     cargo
     rustPlatform.cargoSetupHook
     gettext
@@ -60,11 +62,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
+
   prePatch = ''
     cp -r ${pfs} subprojects/pfs
     chmod +w -R subprojects/pfs # Allow patches for subprojects to work
   '';
 
+  postPatch = ''
+    substituteInPlace src/meson.build --replace-fail \
+      "meson.project_build_root() / 'src' / cargo_target / pmp_exe_name" \
+      "meson.project_build_root() / 'src' / '${stdenv.hostPlatform.rust.cargoShortTarget}' / cargo_target / pmp_exe_name"
+
+    substituteInPlace subprojects/pfs/src/meson.build --replace-fail \
+      "meson.project_build_root() / 'src' / rust_target / 'libpfs.a'" \
+      "meson.project_build_root() / 'src' / '${stdenv.hostPlatform.rust.cargoShortTarget}' / rust_target / 'libpfs.a'"
+  '';
+
```
### Expected behaviour

Clean cross compilation

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.80, NixOS, 25.11 (Xantusia), 25.11.20260410.54170c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/m5dr0w2wb9lca77ar3idab31szd6mix7-source`

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Notify maintainers

@ArmelClo

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510098
