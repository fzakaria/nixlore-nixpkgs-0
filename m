From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] glab: enable `versionCheckHook`
Date: Fri, 18 Jul 2025 20:54:47 +0000
Message-ID: <426485.patch.595e2e9581b6@nixpkgs.nixlore.dev>
In-Reply-To: <426485@nixpkgs.nixlore.dev>
References: <426485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426485/commits/595e2e9581b660f9dd37f7e7983e9298b0986fb4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glab/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index b0430bff803d..960ca9c5b5fd 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -7,6 +7,7 @@
   stdenv,
   nix-update-script,
   writableTmpDirAsHomeHook,
+  versionCheckHook,
   gitMinimal,
 }:
 
@@ -39,7 +40,10 @@ buildGoModule (finalAttrs: {
     ldflags+=" -X main.commit=$(cat COMMIT)"
   '';
 
-  nativeBuildInputs = [ installShellFiles makeBinaryWrapper ];
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ];
 
   subPackages = [ "cmd/glab" ];
 
@@ -56,15 +60,21 @@ buildGoModule (finalAttrs: {
       --set-default GLAB_SEND_TELEMETRY 0
   '';
 
-  nativeCheckInputs = [
-    gitMinimal
-    writableTmpDirAsHomeHook
-  ];
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   preCheck = ''
     git init
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    gitMinimal
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckProgramArg = "version";
+  versionCheckKeepEnvironment = [ "HOME" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
