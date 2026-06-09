From: "Alex Spaulding" <aspauldingcode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macos-instantview: 3.22R0002 -> 3.24R0004
Date: Tue, 09 Jun 2026 19:27:32 +0000
Message-ID: <530053.patch.878b1d372036@nixpkgs.nixlore.dev>
In-Reply-To: <530053@nixpkgs.nixlore.dev>
References: <530053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530053/commits/878b1d372036a6d16287e4693f0e07f5f1ec8b1e
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the latest Silicon Motion release for macOS 13–26 Tahoe.
Fix install to copy only the app bundle and skip fixup so bundled
helper scripts keep their original shebangs.
---
 pkgs/by-name/ma/macos-instantview/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/macos-instantview/package.nix b/pkgs/by-name/ma/macos-instantview/package.nix
index 94a8178cb23c..ca3d2dac099f 100644
--- a/pkgs/by-name/ma/macos-instantview/package.nix
+++ b/pkgs/by-name/ma/macos-instantview/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "instantview";
-  version = "3.22R0002";
+  version = "3.24R0004";
 
   src = fetchurl {
     url = "https://www.siliconmotion.com/downloads/macOS_InstantView_V${finalAttrs.version}.dmg";
-    hash = "sha256-PdgX9zCrVYtNbuOCYKVo9cegCG/VY7QXetivVsUltbg=";
+    hash = "sha256-lozVykKK1edUQlwxNKy/GyMKjsQaXeR9XVoau72Bwhg=";
   };
 
   nativeBuildInputs = [ _7zz ];
@@ -19,6 +19,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontUnpack = true;
   dontConfigure = true;
   dontBuild = true;
+  dontFixup = true;
 
   installPhase = ''
     runHook preInstall
@@ -27,8 +28,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Extract the DMG using 7zip
     7zz x "$src" -oextracted -y
 
-    # Move the extracted contents to $out
-    cp -r extracted/* "$out/Applications/"
+    cp -r extracted/*.app "$out/Applications/"
 
     runHook postInstall
   '';
