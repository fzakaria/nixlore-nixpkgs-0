From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapfast: 0.19.0 -> 0.21.1
Date: Tue, 27 Oct 2026 09:17:39 +0000
Message-ID: <579595.patch.30fc4472ba17@nixpkgs.nixlore.dev>
In-Reply-To: <579595@nixpkgs.nixlore.dev>
References: <579595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579595/commits/30fc4472ba178021e07ff9efbb367647317ad453
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapfast/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zapfast/package.nix b/pkgs/by-name/za/zapfast/package.nix
index 48aacdff553b..cc2682bd55f2 100644
--- a/pkgs/by-name/za/zapfast/package.nix
+++ b/pkgs/by-name/za/zapfast/package.nix
@@ -11,6 +11,7 @@
   nix-update-script,
   rcodesign,
   alsa-lib,
+  pipewire,
   libGL,
   libx11,
   libxkbcommon,
@@ -35,7 +36,7 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "zapfast";
-  version = "0.19.0";
+  version = "0.21.1";
 
   __structuredAttrs = true;
 
@@ -43,15 +44,16 @@ rustPlatform.buildRustPackage rec {
     owner = "crmne";
     repo = "zapfast";
     tag = "v${version}";
-    hash = "sha256-FDB9iAkDL2uaHKpSam1ehc8yGbrYbZy2A5NqE2oXs8Q=";
+    hash = "sha256-nY1v8fY+4vOLFOEwHRnhY3lTlrQRLyljilLHE97/kGY=";
   };
 
-  cargoHash = "sha256-VOpJLNyR8yl2NbEg17rCw/Uzci9d65pdwChlyj7o0H0=";
+  cargoHash = "sha256-s4VlJGDoDSr/WeGprNbg6ewqywpMbwXk2gEei3nCsqI=";
 
   nativeBuildInputs = [
     pkg-config
     cmake
     perl
+    rustPlatform.bindgenHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -62,6 +64,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
       alsa-lib
+      pipewire
       libGL
       libx11
     ]
@@ -92,6 +95,9 @@ rustPlatform.buildRustPackage rec {
 
       install -Dm644 packaging/icons/zapfast.svg \
         $out/share/icons/hicolor/scalable/apps/zapfast.svg
+
+      install -Dm644 packaging/flatpak/rocks.zapfast.ZapFast.metainfo.xml \
+        $out/share/metainfo/rocks.zapfast.ZapFast.metainfo.xml
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       app="$out/Applications/ZapFast.app/Contents"
