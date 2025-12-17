From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] typst: Add wrapper tester
Date: Wed, 17 Dec 2025 20:35:16 +0000
Message-ID: <471798.patch.3f2c4c2dc5be@nixpkgs.nixlore.dev>
In-Reply-To: <471798@nixpkgs.nixlore.dev>
References: <471798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471798/commits/3f2c4c2dc5bef0d528ce0936dee79e0cb553e747
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typst/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
index 7bd3f87194e2..84cc6e766bef 100644
--- a/pkgs/by-name/ty/typst/package.nix
+++ b/pkgs/by-name/ty/typst/package.nix
@@ -8,6 +8,7 @@
   nix-update-script,
   versionCheckHook,
   callPackage,
+  testers,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -69,6 +70,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru = {
+    tests.wrapped = testers.testVersion {
+      package = finalAttrs.finalPackage.withPackages (p: [
+        p.note-me
+        p.abiding-ifacconf
+      ]);
+    };
     updateScript = nix-update-script { };
     packages = callPackage ./typst-packages.nix { };
     wrapper = callPackage ./wrapper.nix {
