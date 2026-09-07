From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.qxlsx: 1.5.0 -> 1.5.1.1
Date: Mon, 07 Sep 2026 23:34:33 +0000
Message-ID: <561086.patch.bc5062d4f194@nixpkgs.nixlore.dev>
In-Reply-To: <561086@nixpkgs.nixlore.dev>
References: <561086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561086/commits/bc5062d4f19421edaffa15571269dbcc85213d25
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/QtExcel/QXlsx/compare/v1.5.0...v1.5.1.1
---
 pkgs/development/libraries/qxlsx/default.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/qxlsx/default.nix b/pkgs/development/libraries/qxlsx/default.nix
index ada190623d39..9671b342e4e7 100644
--- a/pkgs/development/libraries/qxlsx/default.nix
+++ b/pkgs/development/libraries/qxlsx/default.nix
@@ -2,37 +2,33 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   qtbase,
 }:
 
 stdenv.mkDerivation rec {
   pname = "qxlsx";
-  version = "1.5.0";
+  version = "1.5.1.1";
 
   src = fetchFromGitHub {
     owner = "QtExcel";
     repo = "QXlsx";
     rev = "v${version}";
-    hash = "sha256-twOlAiLE0v7+9nWo/Gd+oiKT1umL3UnG1Xa0zDG7u7s=";
+    hash = "sha256-jhTRI/6bBNc8cai9AUe9B2PDXwIpTGP4Csa3nZfmLts=";
   };
 
-  patches = [
-    # Fix for Qt 6.10, can likely be removed when version bump passes v1.5.0.
-    (fetchpatch {
-      url = "https://github.com/QtExcel/QXlsx/commit/90d762625750c6b2c73f6cd96b633e9158aed72e.patch";
-      hash = "sha256-/0xLrkjuJGZRocK1EyBhuaUmg0usueQz2F340DkQhb0=";
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
+
   buildInputs = [ qtbase ];
 
   preConfigure = ''
     cd QXlsx
   '';
 
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
   dontWrapQtApps = true;
 
   meta = {
