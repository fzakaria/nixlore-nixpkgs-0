From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gpgme: add meta.pkgConfigModules
Date: Mon, 29 Dec 2025 13:50:37 +0000
Message-ID: <475048.patch.482b121e83b1@nixpkgs.nixlore.dev>
In-Reply-To: <475048@nixpkgs.nixlore.dev>
References: <475048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475048/commits/482b121e83b1a18428ff7fe3e0df35081f38f597
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpgme/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gp/gpgme/package.nix b/pkgs/by-name/gp/gpgme/package.nix
index b796a42c9421..cd68dd81ec3b 100644
--- a/pkgs/by-name/gp/gpgme/package.nix
+++ b/pkgs/by-name/gp/gpgme/package.nix
@@ -17,6 +17,7 @@
   libsForQt5,
   qt6Packages,
   python3,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -98,6 +99,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     inherit gpa;
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
     python = python3.pkgs.gpgme;
     qt5 = libsForQt5.qgpgme;
     qt6 = qt6Packages.qgpgme;
@@ -117,6 +122,10 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl21Plus
       gpl3Plus
     ];
+    pkgConfigModules = [
+      "gpgme"
+      "gpgme-glib"
+    ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
