From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] p11-kit: enable structuredAttrs, use finalAttrs
Date: Mon, 10 Aug 2026 12:11:04 +0000
Message-ID: <551108.patch.2e74bd02e036@nixpkgs.nixlore.dev>
In-Reply-To: <551108@nixpkgs.nixlore.dev>
References: <551108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551108/commits/2e74bd02e0365bb9cf2759a9dc4b471481438906
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p1/p11-kit/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/p1/p11-kit/package.nix b/pkgs/by-name/p1/p11-kit/package.nix
index b381001bf6d5..ad924c449eed 100644
--- a/pkgs/by-name/p1/p11-kit/package.nix
+++ b/pkgs/by-name/p1/p11-kit/package.nix
@@ -14,14 +14,14 @@
   libintl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "p11-kit";
   version = "0.26.2";
 
   src = fetchFromGitHub {
     owner = "p11-glue";
     repo = "p11-kit";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-qFanbp0KPc6+CN4s5mMQNduzcxt/SrMcYWvIMZ0XnGY=";
     fetchSubmodules = true;
   };
@@ -82,6 +82,8 @@ stdenv.mkDerivation rec {
     fi
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for loading and sharing PKCS#11 modules";
     longDescription = ''
@@ -91,8 +93,8 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://p11-glue.github.io/p11-glue/p11-kit.html";
     changelog = [
-      "https://github.com/p11-glue/p11-kit/raw/${version}/NEWS"
-      "https://github.com/p11-glue/p11-kit/releases/tag/${version}"
+      "https://github.com/p11-glue/p11-kit/raw/${finalAttrs.version}/NEWS"
+      "https://github.com/p11-glue/p11-kit/releases/tag/${finalAttrs.version}"
     ];
     platforms = lib.platforms.all;
     badPlatforms = [
@@ -101,6 +103,6 @@ stdenv.mkDerivation rec {
     ];
     license = lib.licenses.bsd3;
     mainProgram = "p11-kit";
-    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "p11-kit_project" version;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "p11-kit_project" finalAttrs.version;
   };
-}
+})
