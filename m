From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ircd-hybrid: 8.2.46 -> 8.2.47
Date: Mon, 20 Apr 2026 05:11:17 +0000
Message-ID: <511641.patch.a7b486be9b08@nixpkgs.nixlore.dev>
In-Reply-To: <511641@nixpkgs.nixlore.dev>
References: <511641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511641/commits/a7b486be9b08894f891a16e25b083d3bfd69591a
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/ircd-hybrid/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ir/ircd-hybrid/package.nix b/pkgs/by-name/ir/ircd-hybrid/package.nix
index 4d608618a122..ba5626b7179e 100644
--- a/pkgs/by-name/ir/ircd-hybrid/package.nix
+++ b/pkgs/by-name/ir/ircd-hybrid/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  jansson,
   openssl,
   zlib,
   libxcrypt,
@@ -9,14 +10,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ircd-hybrid";
-  version = "8.2.46";
+  version = "8.2.47";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/ircd-hybrid/ircd-hybrid-${finalAttrs.version}.tgz";
-    sha256 = "sha256-pdXI8YiPqC+97XoxNFb1plm4cfLOB+b/getajXPzx0s=";
+  src = fetchFromGitHub {
+    owner = "ircd-hybrid";
+    repo = "ircd-hybrid";
+    tag = finalAttrs.version;
+    hash = "sha256-A6YWKtwqCWfP3fvuSxXFer21T+RMOfR+OhKiYbQpUao=";
   };
 
   buildInputs = [
+    jansson
     openssl
     zlib
     libxcrypt
@@ -32,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "IPv6-capable IRC server";
+    maintainers = with lib.maintainers; [ tbutter ];
     platforms = lib.platforms.unix;
     homepage = "https://www.ircd-hybrid.org/";
   };
