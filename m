From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] websurfx: cleanup
Date: Sat, 21 Feb 2026 04:26:38 +0000
Message-ID: <492663.patch.f5bd47e1f36f@nixpkgs.nixlore.dev>
In-Reply-To: <492663@nixpkgs.nixlore.dev>
References: <492663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492663/commits/f5bd47e1f36fb882ce337e3c1c841453fb9e4039
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/websurfx/package.nix | 35 ++++++++++++----------------
 1 file changed, 15 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/we/websurfx/package.nix b/pkgs/by-name/we/websurfx/package.nix
index 54b3890cd643..825d7d43a640 100644
--- a/pkgs/by-name/we/websurfx/package.nix
+++ b/pkgs/by-name/we/websurfx/package.nix
@@ -1,34 +1,28 @@
 {
-  lib,
   fetchFromGitHub,
-  rustPlatform,
+  lib,
+  nix-update-script,
   openssl,
   pkg-config,
+  rustPlatform,
 }:
-let
-  version = "1.24.47";
-in
-rustPlatform.buildRustPackage {
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "websurfx";
-  inherit version;
+  version = "1.24.47";
 
   src = fetchFromGitHub {
     owner = "neon-mmd";
     repo = "websurfx";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-CIGq1uQl5RcxzoX7mnruFDNlgP5RlVLT6/e2ClGaQGE=";
   };
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-  ];
-
   cargoHash = "sha256-8zp8qsD2D9wSaeXY2JQuP4evXFDASOwMeOYe3HbHYp4=";
 
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
   postPatch = ''
     substituteInPlace src/handler.rs \
       --replace-fail "/etc/xdg" "$out/etc/xdg" \
@@ -38,11 +32,12 @@ rustPlatform.buildRustPackage {
   postInstall = ''
     mkdir -p $out/etc/xdg
     mkdir -p $out/opt/websurfx
-
-    cp -r websurfx $out/etc/xdg/
-    cp -r public $out/opt/websurfx/
+    cp -r websurfx $out/etc/xdg
+    cp -r public $out/opt/websurfx
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Open source alternative to searx";
     longDescription = ''
@@ -55,4 +50,4 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [ theobori ];
     mainProgram = "websurfx";
   };
-}
+})
