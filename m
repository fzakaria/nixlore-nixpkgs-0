From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtdialog: fix 404 src
Date: Sun, 21 Dec 2025 04:48:40 +0000
Message-ID: <472883.patch.798e255e3f26@nixpkgs.nixlore.dev>
In-Reply-To: <472883@nixpkgs.nixlore.dev>
References: <472883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472883/commits/798e255e3f26a8b63168e9e57cc310648f3f90fd
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtdialog/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gt/gtdialog/package.nix b/pkgs/by-name/gt/gtdialog/package.nix
index 4ccf48e8f648..55ed478ceb4e 100644
--- a/pkgs/by-name/gt/gtdialog/package.nix
+++ b/pkgs/by-name/gt/gtdialog/package.nix
@@ -1,22 +1,24 @@
 {
   lib,
   stdenv,
-  fetchurl,
   cdk,
   unzip,
   gtk2,
   glib,
   ncurses,
   pkg-config,
+  fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gtdialog";
   version = "1.4";
 
-  src = fetchurl {
-    url = "https://foicica.com/gtdialog/download/gtdialog_${version}.zip";
-    sha256 = "sha256-0+WBr1IZIhQjxOsKO/yuXjaTRWPObhMdGqgibcpXGtI=";
+  src = fetchFromGitHub {
+    owner = "orbitalquark";
+    repo = "gtdialog";
+    rev = "gtdialog_${finalAttrs.version}";
+    hash = "sha256-BJZP91HzGBm/G5sbKi3jyKQ2LD7l/PC1AoljthNxWtU=";
   };
 
   nativeBuildInputs = [
@@ -41,4 +43,4 @@ stdenv.mkDerivation rec {
     homepage = "http://foicica.com/gtdialog";
     downloadPage = "http://foicica.com/gtdialog/download";
   };
-}
+})
