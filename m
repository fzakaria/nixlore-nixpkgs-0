From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zimg: enable strictDeps, structuredAttrs, modernize
Date: Thu, 26 Nov 2026 10:06:03 +0000
Message-ID: <593530.patch.a13f1a3be7fb@nixpkgs.nixlore.dev>
In-Reply-To: <593530@nixpkgs.nixlore.dev>
References: <593530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593530/commits/a13f1a3be7fb62c1bda8d072a3aba42e54bf5313
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zimg/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zimg/package.nix b/pkgs/by-name/zi/zimg/package.nix
index 4dc0d5cb078b..2a4c0856d1c2 100644
--- a/pkgs/by-name/zi/zimg/package.nix
+++ b/pkgs/by-name/zi/zimg/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -12,8 +13,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "sekrit-twc";
     repo = "zimg";
-    rev = "release-${finalAttrs.version}";
-    sha256 = "sha256-T+/wuTxPK+PLofqJm3dujGqGGXhpdGQLjAttTQPsgOI=";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-T+/wuTxPK+PLofqJm3dujGqGGXhpdGQLjAttTQPsgOI=";
   };
 
   outputs = [
@@ -26,11 +27,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Scaling, colorspace conversion and dithering library";
     homepage = "https://github.com/sekrit-twc/zimg";
     license = lib.licenses.wtfpl;
     platforms = with lib.platforms; unix ++ windows;
     maintainers = with lib.maintainers; [ rnhmjoj ];
+    pkgConfigModules = [ "zimg" ];
   };
 })
