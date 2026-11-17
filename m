From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anyzig: 2026_11_03 -> 2026_11_12
Date: Tue, 17 Nov 2026 15:27:46 +0000
Message-ID: <589557.patch.9c8b13276177@nixpkgs.nixlore.dev>
In-Reply-To: <589557@nixpkgs.nixlore.dev>
References: <589557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589557/commits/9c8b132761770c1285b65a52048fd30fc2010bd2
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/marler8997/anyzig/releases/tag/v2026_11_12
Diff: https://github.com/marler8997/anyzig/compare/v2026_11_03...v2026_11_12
---
 pkgs/by-name/an/anyzig/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anyzig/package.nix b/pkgs/by-name/an/anyzig/package.nix
index 9c0e245cf429..cc2645af91c0 100644
--- a/pkgs/by-name/an/anyzig/package.nix
+++ b/pkgs/by-name/an/anyzig/package.nix
@@ -13,7 +13,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "any${anyzigExe}";
-  version = "2026_11_03";
+  version = "2026_11_12";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "marler8997";
     repo = "anyzig";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ripM/SMZNvfRcQyq5hM+kcQH3yQik1WVmACAWhOK/eE=";
+    hash = "sha256-THFys3LpRGtp4Al6nWj+JgIC19mMeQ1Ug9oJDJ0oKE4=";
   };
 
   nativeBuildInputs = [ zig ];
@@ -30,11 +30,18 @@ stdenv.mkDerivation (finalAttrs: {
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) version src;
     pname = "anyzig";
-    hash = "sha256-UHKvzdYb7akR87WucYdCa/hlfo+KQxV8BSug7BbIkHk=";
+    fetchAll = true;
+    hash = "sha256-PXCto7lmw3BgMC1E5GiQqQN1aa98z0xgqkku1UivdSM=";
   };
 
   postConfigure = ''
     ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
+
+    # anyzig's build.zig needs to patch the standard library, so we point
+    # ZIG_LIB_DIR to a writable copy taken from the zig package
+    export ZIG_LIB_DIR="$NIX_BUILD_TOP/zig-lib"
+    cp -r ${zig}/lib/zig "$ZIG_LIB_DIR"
+    chmod -R +w "$ZIG_LIB_DIR"
   '';
 
   zigBuildFlags = lib.optionals (anyzigExe != "zig") [ "install-${anyzigExe}" ];
