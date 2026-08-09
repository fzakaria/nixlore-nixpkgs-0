From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] pcb2gcode: drop
Date: Sun, 09 Aug 2026 15:06:56 +0000
Message-ID: <550819.patch.2a59da8e348b@nixpkgs.nixlore.dev>
In-Reply-To: <550819@nixpkgs.nixlore.dev>
References: <550819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550819/commits/2a59da8e348b1cdff8dbc134a1521a260fce0168
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on the deprecated gtk2 via gerbv.

Tracking: https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/by-name/pc/pcb2gcode/boost-1.89.patch | 20 -------
 pkgs/by-name/pc/pcb2gcode/package.nix      | 64 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 3 files changed, 1 insertion(+), 84 deletions(-)
 delete mode 100644 pkgs/by-name/pc/pcb2gcode/boost-1.89.patch
 delete mode 100644 pkgs/by-name/pc/pcb2gcode/package.nix

diff --git a/pkgs/by-name/pc/pcb2gcode/boost-1.89.patch b/pkgs/by-name/pc/pcb2gcode/boost-1.89.patch
deleted file mode 100644
index 42e070046374..000000000000
--- a/pkgs/by-name/pc/pcb2gcode/boost-1.89.patch
+++ /dev/null
@@ -1,20 +0,0 @@
---- a/src/units.hpp
-+++ b/src/units.hpp
-@@ -370,7 +370,7 @@
- }
- 
- namespace BoardSide {
--enum BoardSide {
-+enum BoardSide : int {
-   AUTO,
-   FRONT,
-   BACK
-@@ -433,7 +433,7 @@
- } // namespace Software
- 
- namespace MillFeedDirection {
--enum MillFeedDirection {
-+enum MillFeedDirection : int {
-   ANY,
-   CLIMB,
-   CONVENTIONAL
diff --git a/pkgs/by-name/pc/pcb2gcode/package.nix b/pkgs/by-name/pc/pcb2gcode/package.nix
deleted file mode 100644
index 784d1da3ef47..000000000000
--- a/pkgs/by-name/pc/pcb2gcode/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  boost,
-  glibmm,
-  gtkmm2,
-  gerbv,
-  geos,
-  librsvg,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pcb2gcode";
-  version = "3.0.4";
-
-  src = fetchFromGitHub {
-    owner = "pcb2gcode";
-    repo = "pcb2gcode";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-tuVEtynzC9VBBm5tNNkdSr8Rrj3Oy5QOI6jNTmsIXbs=";
-  };
-
-  patches = [
-    ./boost-1.89.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "PCB2GCODE_COMPILE_WARNING_AS_ERROR" false)
-  ];
-
-  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    export CXXFLAGS="$CXXFLAGS -fpermissive -Wno-error=c++20-extensions -Wno-error=invalid-constexpr"
-  '';
-
-  buildInputs = [
-    boost
-    glibmm
-    gtkmm2
-    gerbv
-    geos
-    librsvg
-  ];
-
-  meta = {
-    description = "Command-line tool for isolation, routing and drilling of PCBs";
-    longDescription = ''
-      pcb2gcode is a command-line software for the isolation, routing and drilling of PCBs.
-      It takes Gerber files as input and it outputs gcode files, suitable for the milling of PCBs.
-      It also includes an Autoleveller, useful for the automatic dynamic calibration of the milling depth.
-    '';
-    homepage = "https://github.com/pcb2gcode/pcb2gcode";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ kritnich ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ff7e34064594..2c3269cd1c76 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1911,6 +1911,7 @@ mapAliases {
   patchelfStable = throw "'patchelfStable' has been renamed to/replaced by 'patchelf'"; # Converted to throw 2025-10-27
   path-of-building = lib.warnOnInstantiate "'path-of-building' has been replaced by 'rusty-path-of-building'" rusty-path-of-building; # Added 2025-10-30
   paup = throw "'paup' has been renamed to/replaced by 'paup-cli'"; # Converted to throw 2025-10-27
+  pcb2gcode = throw "'pcb2gcode' has been removed as it depended on the deprecated gtk2 via gerbv"; # Added 2026-08-09
   pcb = throw "'pcb' has been removed as it is unmaintained upstream."; # Added 2026-07-26
   pcmanx-gtk2 = throw "'pcmanx-gtk2' has been removed has gtk2 has reach end of life"; # Added 2026-03-19
   pcmciaUtils = warnAlias "'pcmciaUtils' has been renamed to 'pcmciautils'" pcmciautils; # Added 2026-02-12
