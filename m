From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mplayer: embed version, add versionCheckHook
Date: Sat, 30 May 2026 17:38:32 +0000
Message-ID: <526049.patch.060ccf1e4033@nixpkgs.nixlore.dev>
In-Reply-To: <526049@nixpkgs.nixlore.dev>
References: <526049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526049/commits/060ccf1e4033fadf229bb7eee644093db8d01227
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mplayer/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
index b54747b99a42..ad384520cefe 100644
--- a/pkgs/applications/video/mplayer/default.nix
+++ b/pkgs/applications/video/mplayer/default.nix
@@ -66,6 +66,7 @@
   libjpeg,
   useUnfreeCodecs ? false,
   buildPackages,
+  versionCheckHook,
 }:
 
 assert xineramaSupport -> x11Support;
@@ -117,7 +118,7 @@ let
 
 in
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mplayer";
   version = "1.5-unstable-2024-12-21";
 
@@ -128,6 +129,7 @@ stdenv.mkDerivation {
   };
 
   prePatch = ''
+    echo "${finalAttrs.version}" > VERSION
     sed -i /^_install_strip/d configure
 
     rm -rf ffmpeg
@@ -283,6 +285,10 @@ stdenv.mkDerivation {
     fi
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--help";
+  doInstallCheck = true;
+
   __structuredAttrs = true;
 
   meta = {
@@ -299,4 +305,4 @@ stdenv.mkDerivation {
       "aarch64-linux"
     ];
   };
-}
+})
