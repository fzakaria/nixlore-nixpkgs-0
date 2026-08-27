From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libopus: switch to fetchFromGitLab and fetch models separately
Date: Thu, 27 Aug 2026 09:03:59 +0000
Message-ID: <556975.patch.9f39f06d61fe@nixpkgs.nixlore.dev>
In-Reply-To: <556975@nixpkgs.nixlore.dev>
References: <556975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556975/commits/9f39f06d61fe35db0b379e7a59f8567197cedb4f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libopus/package.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libopus/package.nix b/pkgs/by-name/li/libopus/package.nix
index 94c4d9d1fa4b..054dab4bf9d9 100644
--- a/pkgs/by-name/li/libopus/package.nix
+++ b/pkgs/by-name/li/libopus/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
+  fetchzip,
   gitUpdater,
   meson,
   python3,
@@ -16,13 +17,24 @@
   testers,
 }:
 
+let
+  models = fetchzip (finalAttrs: {
+    pname = "opus-models";
+    version = "a5177ec6fb7d15058e99e57029746100121f68e4890b1467d4094aa336b6013e";
+    url = "https://media.xiph.org/opus/models/opus_data-${finalAttrs.version}.tar.gz";
+    hash = "sha256-aCOYMJoOGgdFCYZdFlUKiXjzssQKlQnCsTD3i5gGzCA=";
+  });
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libopus";
   version = "1.6.1";
 
-  src = fetchurl {
-    url = "https://downloads.xiph.org/releases/opus/opus-${finalAttrs.version}.tar.gz";
-    hash = "sha256-b/y1kyB76SWE3xWzJGbtZLvsmRCfAHyCIF8BlFckEaE=";
+  src = fetchFromGitLab {
+    domain = "gitlab.xiph.org";
+    owner = "xiph";
+    repo = "opus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I1f+J//ZJBMj88+PQhsYBjz3fm4Ll3ckZD+fYa6/3Y0=";
   };
 
   patches = [
@@ -32,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs meson/
+    echo 'PACKAGE_VERSION="${finalAttrs.version}"' > package_version
+    ln -s ${models}/* ./dnn/
   '';
 
   outputs = [
@@ -62,6 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
       rev-prefix = "v";
     };
 
+    inherit models;
+
     tests = {
       inherit ffmpeg-headless;
 
