From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rage: modernize
Date: Tue, 01 Dec 2026 19:50:41 +0000
Message-ID: <596232.patch.648300f2c39d@nixpkgs.nixlore.dev>
In-Reply-To: <596232@nixpkgs.nixlore.dev>
References: <596232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596232/commits/648300f2c39d09b40e60575e79670336fe8eeea1
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ra/rage/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ra/rage/package.nix b/pkgs/by-name/ra/rage/package.nix
index 49363aaa884f..949282a20742 100644
--- a/pkgs/by-name/ra/rage/package.nix
+++ b/pkgs/by-name/ra/rage/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "str4d";
     repo = "rage";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-WoMvIuZpDbkr8UWR09fIz0WPQAZxwHK2JxEd2OCCUqQ=";
   };
 
@@ -27,6 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-4jnK6WcnDvIY0E4ttyQlbztR0b1WLqfgnJck7pOMAPc=";
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     installShellFiles
   ];
@@ -46,11 +48,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Simple, secure and modern encryption tool with small explicit keys, no config options, and UNIX-style composability";
     homepage = "https://github.com/str4d/rage";
-    changelog = "https://github.com/str4d/rage/blob/v${finalAttrs.version}/rage/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ]; # either at your option
+    changelog = "https://github.com/str4d/rage/blob/${finalAttrs.src.tag}/rage/CHANGELOG.md";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ ryantm ];
     mainProgram = "rage";
   };
