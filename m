From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blobby: 1.1.1 -> 1.1.1-untagged-2025-07-26
Date: Sat, 03 Jan 2026 14:53:09 +0000
Message-ID: <476617.patch.ab50b7345f13@nixpkgs.nixlore.dev>
In-Reply-To: <476617@nixpkgs.nixlore.dev>
References: <476617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476617/commits/ab50b7345f13041275cb5d1a9a496912c74235cd
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blobby/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bl/blobby/package.nix b/pkgs/by-name/bl/blobby/package.nix
index e61cc1d52f35..ceb650d1daba 100644
--- a/pkgs/by-name/bl/blobby/package.nix
+++ b/pkgs/by-name/bl/blobby/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   SDL2,
   SDL2_image,
   libGLU,
@@ -17,11 +17,13 @@
 
 stdenv.mkDerivation {
   pname = "blobby-volley";
-  version = "1.1.1";
+  version = "1.1.1-unstable-2025-07-26";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/blobby/Blobby%20Volley%202%20%28Linux%29/1.1.1/blobby2-linux-1.1.1.tar.gz";
-    sha256 = "sha256-NX7lE+adO1D2f8Bj1Ky3lZpf6Il3gX8KqxTMxw2yFLo=";
+  src = fetchFromGitHub {
+    owner = "danielknobe";
+    repo = "blobbyvolley2";
+    rev = "9bc797f0fade4766f2d98f8cf4db0a8a7b82a950";
+    sha256 = "sha256-0e1YOwHX2x/snkyH1qeQowJr1YGdExstUoCBOhG1kBU=";
   };
 
   nativeBuildInputs = [
@@ -39,10 +41,6 @@ stdenv.mkDerivation {
     zlib
   ];
 
-  preConfigure = ''
-    sed -e '1i#include <iostream>' -i src/NetworkMessage.cpp
-  '';
-
   inherit unzip;
 
   postInstall = ''
