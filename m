From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yaegi: 0.16.1 -> 0.16.3
Date: Tue, 24 Nov 2026 20:34:14 +0000
Message-ID: <592699.patch.bd8440601061@nixpkgs.nixlore.dev>
In-Reply-To: <592699@nixpkgs.nixlore.dev>
References: <592699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592699/commits/bd84406010616c1d2bf5f4a665c4b6bd804c11b1
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ya/yaegi/package.nix | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ya/yaegi/package.nix b/pkgs/by-name/ya/yaegi/package.nix
index 624c4ee78266..8b400f8717b1 100644
--- a/pkgs/by-name/ya/yaegi/package.nix
+++ b/pkgs/by-name/ya/yaegi/package.nix
@@ -3,19 +3,19 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  testers,
-  yaegi,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "yaegi";
-  version = "0.16.1";
+  version = "0.16.3";
 
   src = fetchFromGitHub {
     owner = "traefik";
     repo = "yaegi";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-jpLx2z65KeCPC4AQgFmUUphmmiT4EeHwrYn3/rD4Rzg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AzWlp2yiDRdChmm72qUqDGzm09xVHcOZYHpS1tY/YR0=";
   };
 
   vendorHash = null;
@@ -30,18 +30,23 @@ buildGoModule (finalAttrs: {
     "-X=main.version=${finalAttrs.version}"
   ];
 
-  passthru.tests = {
-    version = testers.testVersion {
-      package = yaegi;
-      command = "yaegi version";
-    };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    # Yaegi v2 (v2.x tags) is a new, experimental engine; v0.x stays the stable line
+    extraArgs = [
+      "--version-regex"
+      "v(0\\..*)"
+    ];
   };
 
   meta = {
     description = "Go interpreter";
     mainProgram = "yaegi";
     homepage = "https://github.com/traefik/yaegi";
-    changelog = "https://github.com/traefik/yaegi/releases/tag/${finalAttrs.src.rev}";
+    changelog = "https://github.com/traefik/yaegi/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ kamadorueda ];
     # The last successful Darwin Hydra build was in 2023
