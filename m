From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] libtorrent-rasterbar: 2_0_x -> 2_1_x
Date: Sat, 05 Sep 2026 16:06:05 +0000
Message-ID: <560248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves https://github.com/NixOS/nixpkgs/issues/551573

Assisted-by: ChatGPT-6

Differences to 2_0_x:
```patch
@@ -17,14 +17,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtorrent-rasterbar";
-  version = "2.0.13";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "arvidn";
     repo = "libtorrent";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-0L7C3IY/XA+/vLJjZr47aFdYypevhMn1tzZNvDtOjbw=";
+    hash = "sha256-hQdwzGhDt9V0pJHRPSSCUshX80sWnIpPnuiO0zkb8Cg=";
   };
 
   nativeBuildInputs = [
@@ -43,18 +43,16 @@ stdenv.mkDerivation (finalAttrs: {
     ./python-destdir.patch
   ];
 
-  # https://github.com/arvidn/libtorrent/issues/6865
   postPatch = ''
     substituteInPlace cmake/Modules/GeneratePkgConfig/target-compile-settings.cmake.in \
       --replace-fail \
         'set(_INSTALL_LIBDIR "@CMAKE_INSTALL_LIBDIR@")' \
         'set(_INSTALL_LIBDIR "@CMAKE_INSTALL_LIBDIR@")
-         set(_INSTALL_FULL_LIBDIR "@CMAKE_INSTALL_FULL_LIBDIR@")'
-  ''
-  # a: libdir=''${prefix}//nix/store/...
-  # b: libdir=/nix/store/...
-  # https://github.com/NixOS/nixpkgs/issues/144170
-  + ''
+         set(_INSTALL_FULL_LIBDIR "@CMAKE_INSTALL_FULL_LIBDIR@")' \
+      --replace-fail \
+        'set(_INSTALL_INCLUDEDIR "@CMAKE_INSTALL_INCLUDEDIR@")' \
+        'set(_INSTALL_INCLUDEDIR "@CMAKE_INSTALL_FULL_INCLUDEDIR@")'
+
     substituteInPlace cmake/Modules/GeneratePkgConfig/pkg-config.cmake.in \
       --replace-fail '$'{prefix}/@_INSTALL_LIBDIR@ @_INSTALL_FULL_LIBDIR@
   '';
@@ -62,17 +60,19 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     moveToOutput "include" "$dev"
     moveToOutput "lib/${python3.libPrefix}" "$python"
+
+    pc="$(find "$out" -type f -name 'libtorrent-rasterbar.pc' -print -quit)"
+
+    substituteInPlace "$pc" \
+      --replace-fail "$out/$dev" "$dev"
+
+    mkdir -p "$dev/lib/pkgconfig"
+    mv "$pc" "$dev/lib/pkgconfig/libtorrent-rasterbar.pc"
   '';
 
   postFixup = ''
     substituteInPlace "$dev/lib/cmake/LibtorrentRasterbar/LibtorrentRasterbarTargets-release.cmake" \
       --replace-fail "\''${_IMPORT_PREFIX}/lib" "$out/lib"
-  ''
-  # a: Cflags: ... -I/nix/store/x//nix/store/x-dev/include ...
-  # b: Cflags: ... -I/nix/store/x-dev/include ...
-  + ''
-    substituteInPlace $dev/lib/pkgconfig/libtorrent-rasterbar.pc \
-      --replace-fail "$out/$dev" "$dev"
   '';
 
   outputs = [

```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560248
base-commit: 51fec2b7483fe3a3facec562f4d347ed94e14b59
