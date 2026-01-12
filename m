From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] Revert "gpgme: add pkgConfigModules metadata"
Date: Mon, 12 Jan 2026 08:28:41 +0000
Message-ID: <479279.patch.f7bf342247e3@nixpkgs.nixlore.dev>
In-Reply-To: <479279@nixpkgs.nixlore.dev>
References: <479279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479279/commits/f7bf342247e329812751e714591776e479d3cd0b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0776d352270a13659eb231f8609e445537c939f2.

Reason for revert: Already implemented as part of #475048.
---
 pkgs/by-name/gp/gpgme/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/gp/gpgme/package.nix b/pkgs/by-name/gp/gpgme/package.nix
index de01b2703dba..259870655bcd 100644
--- a/pkgs/by-name/gp/gpgme/package.nix
+++ b/pkgs/by-name/gp/gpgme/package.nix
@@ -17,7 +17,6 @@
   libsForQt5,
   qt6Packages,
   python3,
-  testers,
 }:
 
 stdenv.mkDerivation rec {
@@ -96,9 +95,6 @@ stdenv.mkDerivation rec {
     python = python3.pkgs.gpgme;
     qt5 = libsForQt5.qgpgme;
     qt6 = qt6Packages.qgpgme;
-    pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
-    };
   };
 
   meta = {
@@ -117,9 +113,5 @@ stdenv.mkDerivation rec {
     ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ dotlambda ];
-    pkgConfigModules = [
-      "gpgme-glib"
-      "gpgme"
-    ];
   };
 }
