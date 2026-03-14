From: "FrdrCkII" <FrdrCKII@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] sjmcl: fix the IFD issue (Use cargoHash instead of cargoLock)
Date: Sat, 14 Mar 2026 07:05:04 +0000
Message-ID: <499766.patch.ac4de6cb0984@nixpkgs.nixlore.dev>
In-Reply-To: <499766@nixpkgs.nixlore.dev>
References: <499766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499766/commits/ac4de6cb0984c16e937e72278ff4311eb1663f89
X-GitHub-Login: FrdrCkII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sj/sjmcl-unwrapped/package.nix | 20 ++++++++++++++------
 pkgs/by-name/sj/sjmcl/package.nix           | 19 +++++--------------
 2 files changed, 19 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
index 0baa1554d1cd..c0519fca5c10 100644
--- a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
+++ b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
@@ -10,13 +10,13 @@
   wrapGAppsHook4,
   pkg-config,
   openssl,
+  glib-networking,
+  webkitgtk_4_1,
   cairo,
   gdk-pixbuf,
-  glib-networking,
   gtk3,
   libsoup_3,
   pango,
-  webkitgtk_4_1,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sjmcl-unwrapped";
@@ -31,9 +31,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
-  cargoLock.lockFile = "${finalAttrs.src}/${finalAttrs.cargoRoot}/Cargo.lock";
-  tauriBundleType = "deb";
-  doCheck = false;
+  cargoHash = "sha256-kui9FVuknNHtP30f08vvSjWJOaNIWvil/ruQqxtKqys=";
+
+  cargoBuildFlags = [
+    "--package"
+    "SJMCL"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags ++ [
+    "--all-targets"
+  ];
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
@@ -47,7 +53,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cargo-tauri.hook
     pkg-config
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wrapGAppsHook4
+  ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     openssl
diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix
index c6b4639bfa16..49ab5fad7d19 100644
--- a/pkgs/by-name/sj/sjmcl/package.nix
+++ b/pkgs/by-name/sj/sjmcl/package.nix
@@ -13,14 +13,17 @@ let
 in
 symlinkJoin {
   pname = "sjmcl";
-  inherit (sjmcl') version;
+  inherit (sjmcl') version meta;
 
   paths = [
     sjmcl'
     hicolor-icon-theme
   ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
   buildInputs = [
     desktop-file-utils
     hicolor-icon-theme
@@ -30,16 +33,4 @@ symlinkJoin {
     wrapProgram $out/bin/SJMCL \
       --prefix PATH : "${lib.makeBinPath ([ desktop-file-utils ] ++ jdks)}"
   '';
-
-  meta = {
-    inherit (sjmcl'.meta)
-      description
-      homepage
-      changelog
-      license
-      maintainers
-      mainProgram
-      platforms
-      ;
-  };
 }
