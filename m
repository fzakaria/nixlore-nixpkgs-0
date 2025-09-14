From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airwin2rack: 2.13.0-unstable-2025-04-07 -> 2.13.0-unstable-2025-09-14
Date: Sun, 14 Sep 2025 23:01:36 +0000
Message-ID: <443019.patch.42339f4d0d1b@nixpkgs.nixlore.dev>
In-Reply-To: <443019@nixpkgs.nixlore.dev>
References: <443019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443019/commits/42339f4d0d1b8e17b17207c8aaaa5511342aff82
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwin2rack/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index 3203ae4a60d1..ad870d41515e 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -13,7 +13,7 @@
   libGLU,
   libjack2,
   juce,
-  webkitgtk_4_0,
+  webkitgtk_4_1,
   libsysprof-capture,
   pcre2,
   util-linux,
@@ -23,9 +23,12 @@
   libxkbcommon,
   libdatrie,
   libepoxy,
-  libsoup_2_4,
+  libsoup_3,
   lerc,
   sqlite,
+  libdeflate,
+  xz,
+  libwebp,
   glib,
   gtk3-x11,
   curl,
@@ -53,7 +56,7 @@ let
 
   vcvRackSdk = srcOnly vcv-rack;
   pname = "airwin2rack";
-  version = "2.13.0-unstable-2025-04-07";
+  version = "2.13.0-unstable-2025-09-14";
 in
 stdenv.mkDerivation {
   inherit pname;
@@ -62,8 +65,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "baconpaul";
     repo = "airwin2rack";
-    rev = "595eb7c7ccec5f9e662f8d620579a91dab60c1ff";
-    hash = "sha256-gBphJ6WSPw6DOQk64w8GmLrtuYSF7NFEf6xK1oxOF3w=";
+    rev = "fc75563323bd9d8e46b1d58d89830e0bf760f0e8";
+    hash = "sha256-7jCDNbGMfJBo2xvRsDYdlEKSpAiRDNm6N4jTYCu+kKs=";
     fetchSubmodules = true;
   };
 
@@ -107,7 +110,7 @@ stdenv.mkDerivation {
     libGLU
     libjack2
     freetype
-    webkitgtk_4_0
+    webkitgtk_4_1
     glib
     gtk3-x11
     curl
@@ -120,9 +123,12 @@ stdenv.mkDerivation {
     libxkbcommon
     libdatrie
     libepoxy
-    libsoup_2_4
+    libsoup_3
     lerc
     sqlite
+    libdeflate
+    xz # liblzma
+    libwebp
   ]
   ++ lib.optionals enableVCVRack [
     vcv-rack
