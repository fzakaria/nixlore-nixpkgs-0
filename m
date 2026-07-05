From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] temporal: Restrict updateScript to stable versions with the releases API
Date: Sun, 05 Jul 2026 11:10:09 +0000
Message-ID: <538644.patch.65291eac4dad@nixpkgs.nixlore.dev>
In-Reply-To: <538644@nixpkgs.nixlore.dev>
References: <538644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538644/commits/65291eac4dadb222544b9e0626ada8be4ed29903
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temporal/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/temporal/package.nix b/pkgs/by-name/te/temporal/package.nix
index 5f7be6862021..5e16837ddee7 100644
--- a/pkgs/by-name/te/temporal/package.nix
+++ b/pkgs/by-name/te/temporal/package.nix
@@ -6,6 +6,7 @@
   testers,
   temporal,
   versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -62,10 +63,18 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  passthru.tests = {
-    inherit (nixosTests) temporal;
-    version = testers.testVersion {
-      package = temporal;
+  passthru = {
+    tests = {
+      inherit (nixosTests) temporal;
+      version = testers.testVersion {
+        package = temporal;
+      };
+    };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--use-github-releases"
+      ];
     };
   };
 
