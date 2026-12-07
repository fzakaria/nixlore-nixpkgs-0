From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gcsfuse: 3.11.6 -> 3.13.1
Date: Mon, 07 Dec 2026 21:50:30 +0000
Message-ID: <598953.patch.c544dd5b7cc6@nixpkgs.nixlore.dev>
In-Reply-To: <598953@nixpkgs.nixlore.dev>
References: <598953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598953/commits/c544dd5b7cc6c5a8f1cdf9c9007f663dbccf8f40
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/gc/gcsfuse/package.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gc/gcsfuse/package.nix b/pkgs/by-name/gc/gcsfuse/package.nix
index 372984645f08..e2ba9c4e04fd 100644
--- a/pkgs/by-name/gc/gcsfuse/package.nix
+++ b/pkgs/by-name/gc/gcsfuse/package.nix
@@ -2,21 +2,23 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   stdenv,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "gcsfuse";
-  version = "3.11.6";
+  version = "3.13.1";
 
   src = fetchFromGitHub {
     owner = "googlecloudplatform";
     repo = "gcsfuse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Py3K5cLtWB6/SwtckbEbH5xjtOdXatFc4BFoKCKn41E=";
+    hash = "sha256-MqYyNGr5A0gUiFXPHe5UcP+pVJyPaLI3/1UeJOczm14=";
   };
 
-  vendorHash = "sha256-kEg2U5RCGo0PxFBsSEa5wSnL1K6UsBFWcSpdENxz+58=";
+  vendorHash = "sha256-MlX6b+Zkl18UH2+ff7GDeLO2vXaoPvRwr08QFViOy3k=";
 
   subPackages = [
     "."
@@ -26,7 +28,7 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X main.gcsfuseVersion=${finalAttrs.version}"
+    "-X github.com/googlecloudplatform/gcsfuse/v3/common.gcsfuseVersion=${finalAttrs.version}"
   ];
 
   checkFlags =
@@ -44,7 +46,19 @@ buildGoModule (finalAttrs: {
     ln -s $out/bin/mount_gcsfuse $out/bin/mount.fuse.gcsfuse
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    # upstream also has tags like v700.0.7 and v999.999.000
+    extraArgs = [
+      "--version-regex"
+      "v(3\\..*)"
+    ];
+  };
+
   meta = {
+    mainProgram = "gcsfuse";
     description = "User-space file system for interacting with Google Cloud Storage";
     homepage = "https://cloud.google.com/storage/docs/gcs-fuse";
     changelog = "https://github.com/GoogleCloudPlatform/gcsfuse/releases/tag/v${finalAttrs.version}";
