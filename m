From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pesde: modernise
Date: Fri, 04 Dec 2026 23:47:49 +0000
Message-ID: <597723.patch.e2a8d88d373c@nixpkgs.nixlore.dev>
In-Reply-To: <597723@nixpkgs.nixlore.dev>
References: <597723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597723/commits/e2a8d88d373c6310158b37f8bdd1b9e2fc620bb2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e151f1449465ee2c08b5e69b01173886ea18b4a)
---
 pkgs/by-name/pe/pesde/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/pesde/package.nix b/pkgs/by-name/pe/pesde/package.nix
index 49f7c5a2c17b..a1de6759b329 100644
--- a/pkgs/by-name/pe/pesde/package.nix
+++ b/pkgs/by-name/pe/pesde/package.nix
@@ -6,6 +6,7 @@
   openssl,
   dbus,
   libgit2,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage {
@@ -32,8 +33,11 @@ rustPlatform.buildRustPackage {
   ];
   buildFeatures = [ "bin" ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
-    description = "Package manager for the Luau programming language, supporting multiple runtimes including Roblox and Lune.";
+    description = "Package manager for the Luau programming language, supporting multiple runtimes including Roblox and Lune";
     homepage = "https://github.com/pesde-pkg/pesde";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
