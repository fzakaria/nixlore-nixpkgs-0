From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] fixed missed hash
Date: Tue, 25 Nov 2025 18:49:03 +0000
Message-ID: <465019.patch.55ff08b517d1@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/55ff08b517d1a78d1d410b647ac118096a07d8d0
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/media_kit_libs_linux_donutware.nix | 3 ++-
 pkgs/by-name/fl/fladder/package.nix                        | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fladder/media_kit_libs_linux_donutware.nix b/pkgs/by-name/fl/fladder/media_kit_libs_linux_donutware.nix
index 3fd29b784ed4..751651146848 100644
--- a/pkgs/by-name/fl/fladder/media_kit_libs_linux_donutware.nix
+++ b/pkgs/by-name/fl/fladder/media_kit_libs_linux_donutware.nix
@@ -9,6 +9,7 @@
   libgbm,
   libdrm,
   miMallocVersion,
+  miMallocHash,
 }:
 
 { version, src, ... }:
@@ -16,7 +17,7 @@
 let
   mimalloc = fetchurl {
     url = "https://github.com/microsoft/mimalloc/archive/refs/tags/v${miMallocVersion}.tar.gz";
-    hash = "sha256-Kxv/b3F/lyXHC/jXnkeG2hPeiicAWeS6C90mKue+Rus=";
+    hash = miMallocHash;
   };
 in
 stdenv.mkDerivation {
diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index a83726fce896..48644da0d217 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -54,6 +54,7 @@ flutter335.buildFlutterApplication rec {
   customSourceBuilders = {
     media_kit_libs_linux = callPackage ./media_kit_libs_linux_donutware.nix {
       miMallocVersion = "2.1.2";
+      miMallocHash = "sha256-Kxv/b3F/lyXHC/jXnkeG2hPeiicAWeS6C90mKue+Rus=";
     };
   };
 
