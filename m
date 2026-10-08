From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] qt6Packages.qca: 2.3.10 -> 2.3.12, adopt, build with debug info
Date: Thu, 08 Oct 2026 18:10:50 +0000
Message-ID: <571813.patch.798e2e52f4c4@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/798e2e52f4c4945f1d52ea5f6ad34767c832b09c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qca/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qca/default.nix b/pkgs/development/libraries/qca/default.nix
index c6fa19a0033f..05c2ec004f24 100644
--- a/pkgs/development/libraries/qca/default.nix
+++ b/pkgs/development/libraries/qca/default.nix
@@ -14,11 +14,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "qca";
-  version = "2.3.10";
+  version = "2.3.12";
 
   src = fetchurl {
     url = "mirror://kde/stable/qca/${version}/qca-${version}.tar.xz";
-    sha256 = "sha256-HFtyLak9VZNlcZImuxIccm7DwNxMZ96jTx5Q5ODRSgI=";
+    sha256 = "sha256-1KKzqgJy1z6gxM0hQJYBd/o03cIDDlmkjs+4DHV1csM=";
   };
 
   buildInputs = [
@@ -36,6 +36,8 @@ stdenv.mkDerivation rec {
   # tells CMake to use this CA bundle file if it is accessible
   preConfigure = "export QC_CERTSTORE_PATH=/etc/ssl/certs/ca-certificates.crt";
 
+  separateDebugInfo = true;
+
   cmakeFlags = [
     (lib.cmakeBool "QT6" isQt6)
     # tricks CMake into using this CA bundle file if it is not accessible (in a sandbox)
@@ -45,7 +47,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Qt Cryptographic Architecture";
     homepage = "https://invent.kde.org/libraries/qca";
-    maintainers = [ ];
+    teams = [ lib.teams.qt-kde ];
     license = lib.licenses.lgpl21Plus;
     platforms = with lib.platforms; unix;
   };
