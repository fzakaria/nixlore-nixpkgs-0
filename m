From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nxpmicro-mfgtools: 1.5.139 -> 1.5.243
Date: Sun, 03 May 2026 21:10:43 +0000
Message-ID: <516237.patch.3e5d38a7148a@nixpkgs.nixlore.dev>
In-Reply-To: <516237@nixpkgs.nixlore.dev>
References: <516237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516237/commits/3e5d38a7148ab2ea974d7dc7efa54be6af796dcc
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nx/nxpmicro-mfgtools/package.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/nx/nxpmicro-mfgtools/package.nix b/pkgs/by-name/nx/nxpmicro-mfgtools/package.nix
index 55ba6bf2ab6d..9075a8fa12ba 100644
--- a/pkgs/by-name/nx/nxpmicro-mfgtools/package.nix
+++ b/pkgs/by-name/nx/nxpmicro-mfgtools/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   bzip2,
@@ -10,28 +9,21 @@
   libusb1,
   libzip,
   openssl,
+  tinyxml-2,
   zstd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nxpmicro-mfgtools";
-  version = "1.5.139";
+  version = "1.5.243";
 
   src = fetchFromGitHub {
     owner = "nxp-imx";
     repo = "mfgtools";
     rev = "uuu_${finalAttrs.version}";
-    sha256 = "sha256-t5usUGbcdLQlqPpZkNDeGncka9VfkpO7U933Kw/Sm7U=";
+    sha256 = "sha256-+m3r/QxOnTjemqIaZ/2cxDHtHlw7qxu9PbTsQYyMaEY=";
   };
 
-  patches = [
-    # build: support cmake 4.0
-    (fetchpatch {
-      url = "https://github.com/nxp-imx/mfgtools/commit/311ee9b3cca0275fbb5eb5228c56edbb518afd67.patch?full_index=1";
-      hash = "sha256-o4cPfXsPxk88zy5lARX8rcmQncsAkZegOxlAIyoFUpQ=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -43,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     libusb1
     libzip
     openssl
+    tinyxml-2
     zstd
   ];
 
