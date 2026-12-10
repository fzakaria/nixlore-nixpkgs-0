From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zxtune: fetch from GitHub
Date: Thu, 10 Dec 2026 20:31:24 +0000
Message-ID: <600488.patch.943f6f2479e6@nixpkgs.nixlore.dev>
In-Reply-To: <600488@nixpkgs.nixlore.dev>
References: <600488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600488/commits/943f6f2479e696339cfbff53ab4f75a73e3dabcc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/zx/zxtune/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/zx/zxtune/package.nix b/pkgs/by-name/zx/zxtune/package.nix
index 1ba61105ab5e..8b9912ee46e6 100644
--- a/pkgs/by-name/zx/zxtune/package.nix
+++ b/pkgs/by-name/zx/zxtune/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   config,
-  fetchFromBitbucket,
+  fetchFromGitHub,
   dos2unix,
   gitUpdater,
   boost,
@@ -55,10 +55,10 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" ];
 
-  src = fetchFromBitbucket {
-    owner = "zxtune";
+  src = fetchFromGitHub {
+    owner = "vitamin-caig";
     repo = "zxtune";
-    rev = "r${version}";
+    tag = "r${version}";
     hash = "sha256-903dvy7XegZzoP/+0ZTWQDg3nWib6k1g+05vGRfcenI=";
   };
 
@@ -187,7 +187,7 @@ stdenv.mkDerivation rec {
       Nintendo DS, Sega Master System, and more. Powered by vgmstream, OpenMPT,
       sidplay, and many other libraries.
     '';
-    homepage = "https://zxtune.bitbucket.io/";
+    homepage = "https://github.com/vitamin-caig/zxtune";
     license = lib.licenses.gpl3;
     # zxtune supports mac and windows, but more work will be needed to
     # integrate with the custom make system (see platformName above)
