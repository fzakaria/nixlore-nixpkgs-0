From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nushell: use versionCheckHook instead of testers.testVersion
Date: Mon, 02 Feb 2026 14:44:03 +0000
Message-ID: <486297.patch.2b7b8f66a80a@nixpkgs.nixlore.dev>
In-Reply-To: <486297@nixpkgs.nixlore.dev>
References: <486297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486297/commits/2b7b8f66a80a608eacbb2a0be75a867eb67c41a1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index 044715171857..64cca8384587 100644
--- a/pkgs/by-name/nu/nushell/package.nix
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -13,10 +13,9 @@
   libgit2,
   withDefaultFeatures ? true,
   additionalFeatures ? (p: p),
-  testers,
-  nushell,
   nix-update-script,
   curlMinimal,
+  versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
@@ -91,6 +90,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
 
   nativeCheckInputs = [
+    versionCheckHook
     writableTmpDirAsHomeHook
   ];
   checkInputs =
@@ -99,9 +99,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     shellPath = "/bin/nu";
-    tests.version = testers.testVersion {
-      package = nushell;
-    };
     updateScript = nix-update-script { };
   };
 
