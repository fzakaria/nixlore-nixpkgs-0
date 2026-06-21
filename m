From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] rusty-v8: add fitting nix-update invocation as updateScript
Date: Sun, 21 Jun 2026 14:24:45 +0000
Message-ID: <533935.patch.4485b98f8c53@nixpkgs.nixlore.dev>
In-Reply-To: <533935@nixpkgs.nixlore.dev>
References: <533935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533935/commits/4485b98f8c533b97471e1f4b5f132ccbf44680da
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It restricts the version selection to the correct major version and
overrides the file to the place where the version and hashes are set.
---
 pkgs/build-support/build-rusty-v8/default.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/build-rusty-v8/default.nix b/pkgs/build-support/build-rusty-v8/default.nix
index 51a897908dad..ebddb9b2cacd 100644
--- a/pkgs/build-support/build-rusty-v8/default.nix
+++ b/pkgs/build-support/build-rusty-v8/default.nix
@@ -48,6 +48,7 @@
   xcbuild,
   apple-sdk_15,
   symlinkJoin,
+  nix-update-script,
 
   llvmPackages ? rustc.llvmPackages,
 }:
@@ -215,10 +216,20 @@ let
       runHook postInstall
     '';
 
-    passthru.tests = {
-      build-with-unit-tests = derivation.overrideAttrs (_: {
-        doCheck = true;
-      });
+    passthru = {
+      tests = {
+        build-with-unit-tests = derivation.overrideAttrs (_: {
+          doCheck = true;
+        });
+      };
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--version-regex"
+          "v(${lib.versions.major version}\\..*\\..*)"
+          "--override-filename"
+          "pkgs/by-name/ru/rusty-v8_${lib.versions.major version}/package.nix"
+        ];
+      };
     };
 
     requiredSystemFeatures = [ "big-parallel" ];
