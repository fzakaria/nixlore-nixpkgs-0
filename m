From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pitchfork: 2.24.0 -> 2.32.2
Date: Sun, 25 Oct 2026 08:55:44 +0000
Message-ID: <578689.patch.af80f5718526@nixpkgs.nixlore.dev>
In-Reply-To: <578689@nixpkgs.nixlore.dev>
References: <578689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578689/commits/af80f57185260e401ceaf00389ad0f7b908dfa38
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
Co-authored-by: Esteve Fernandez <esteve@apache.org>
---
 pkgs/by-name/pi/pitchfork/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/pitchfork/package.nix b/pkgs/by-name/pi/pitchfork/package.nix
index 3047529dea49..ad96f7ac2486 100644
--- a/pkgs/by-name/pi/pitchfork/package.nix
+++ b/pkgs/by-name/pi/pitchfork/package.nix
@@ -5,7 +5,9 @@
   nodejs,
   pnpm_10,
   pnpmConfigHook,
+  pkg-config,
   rustPlatform,
+  sqlite,
   stdenv,
 }:
 
@@ -48,7 +50,7 @@ rustPlatform.buildRustPackage (
   in
   {
     pname = "pitchfork";
-    version = "2.24.0";
+    version = "2.32.2";
 
     __structuredAttrs = true;
 
@@ -56,10 +58,10 @@ rustPlatform.buildRustPackage (
       owner = "jdx";
       repo = "pitchfork";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-T8VB47SdwIVSjoZLr5gxL7BXC1TVehicmTSjqUQRIGA=";
+      hash = "sha256-uWyhsGCr3vSdy8EwLj0Orb8br+pQEH19r1+CbvVTrQw=";
     };
 
-    cargoHash = "sha256-01rGoLun4cfyBn5rPwTPd2iGDUlyBJV2e1/5Xbsfobc=";
+    cargoHash = "sha256-0UBgpmDFUouT9vtw0G/StZBgICCQiP5jfEUqtac5kM8=";
 
     cargoDeps = rustPlatform.fetchCargoVendor {
       inherit (finalAttrs) pname src version;
@@ -71,9 +73,12 @@ rustPlatform.buildRustPackage (
       inherit pnpm;
       sourceRoot = "${finalAttrs.src.name}/ui";
       fetcherVersion = 3;
-      hash = "sha256-zh0JlHe6NDpsuDKsGq5Eto8Rx7gGLc7ayxV/NIhm4EQ=";
+      hash = "sha256-/XbMChPNLO9aHly6PATVRpaMTpvQz01fNQbG7vsraMo=";
     };
 
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ sqlite ];
+
     preBuild = ''
       mkdir -p ui/dist
       cp -r ${webui}/. ui/dist/
