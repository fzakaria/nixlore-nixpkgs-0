From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gpgmepp: add meta.pkgConfigModules
Date: Mon, 29 Dec 2025 13:50:39 +0000
Message-ID: <475048.patch.2464ce8eea6b@nixpkgs.nixlore.dev>
In-Reply-To: <475048@nixpkgs.nixlore.dev>
References: <475048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475048/commits/2464ce8eea6bc898c7306ea46e1706c7bdd41a67
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpgmepp/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gp/gpgmepp/package.nix b/pkgs/by-name/gp/gpgmepp/package.nix
index ff8477098a01..d0f6ce2ae37d 100644
--- a/pkgs/by-name/gp/gpgmepp/package.nix
+++ b/pkgs/by-name/gp/gpgmepp/package.nix
@@ -5,6 +5,7 @@
   lib,
   libgpg-error,
   stdenv,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -41,12 +42,20 @@ stdenv.mkDerivation (finalAttrs: {
     libgpg-error
   ];
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
+  };
+
   meta = {
     changelog = "https://dev.gnupg.org/source/gpgmepp/browse/master/NEWS;gpgmepp-${finalAttrs.version}?as=remarkup";
     description = "C++ bindings/wrapper for GPGME";
     homepage = "https://dev.gnupg.org/source/gpgmepp";
     license = lib.licenses.lgpl21Plus;
     maintainers = [ lib.maintainers.dotlambda ];
+    pkgConfigModules = [ "gpgmepp" ];
     platforms = lib.platforms.unix;
   };
 })
