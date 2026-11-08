From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] lstr: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 21:26:02 +0000
Message-ID: <585126.patch.c93a9e289861@nixpkgs.nixlore.dev>
In-Reply-To: <585126@nixpkgs.nixlore.dev>
References: <585126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585126/commits/c93a9e2898614f08e460627ef4094bc39d1b6db7
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ls/lstr/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ls/lstr/package.nix b/pkgs/by-name/ls/lstr/package.nix
index 81def2cedee0..071fca845d68 100644
--- a/pkgs/by-name/ls/lstr/package.nix
+++ b/pkgs/by-name/ls/lstr/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   gitMinimal,
+  libgit2,
   openssl,
   versionCheckHook,
 }:
@@ -13,6 +14,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lstr";
   version = "0.4.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "bgreenwell";
     repo = "lstr";
@@ -24,7 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ (lib.getDev openssl) ];
+  buildInputs = [
+    (lib.getDev openssl)
+    libgit2
+  ];
 
   nativeCheckInputs = [ gitMinimal ];
 
@@ -35,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Fast, minimalist directory tree viewer written in Rust";
     homepage = "https://github.com/bgreenwell/lstr";
-    changelog = "https://github.com/bgreenwell/lstr/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/bgreenwell/lstr/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       DieracDelta
