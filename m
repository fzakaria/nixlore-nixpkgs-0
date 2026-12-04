From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vhs: 0.12.1 -> 2.0.0
Date: Fri, 04 Dec 2026 21:41:11 +0000
Message-ID: <597677.patch.5aaa082f90e1@nixpkgs.nixlore.dev>
In-Reply-To: <597677@nixpkgs.nixlore.dev>
References: <597677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597677/commits/5aaa082f90e19fb38d13e3b77b0941bc80158b36
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

where's the 1.0 line of versioning lol?
---
 pkgs/by-name/vh/vhs/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/vh/vhs/package.nix b/pkgs/by-name/vh/vhs/package.nix
index 925714117259..a41310eae93a 100644
--- a/pkgs/by-name/vh/vhs/package.nix
+++ b/pkgs/by-name/vh/vhs/package.nix
@@ -5,23 +5,21 @@
   installShellFiles,
   fetchFromGitHub,
   ffmpeg,
-  ttyd,
-  chromium,
   makeBinaryWrapper,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "vhs";
-  version = "0.12.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "vhs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9O9f/3B42BhhJ5LWNyHrQtaOKwVnAZR309Dvbpx3d4g=";
+    hash = "sha256-FWep70PjlYVqNIOEU2wrw6/Qgmi0xOCAs2rbY1gaY5Q=";
   };
 
-  vendorHash = "sha256-ZGlXyM4oRZSCY/Ulc55NcFylHnQKqA/TXjpcWGdmhwo=";
+  vendorHash = "sha256-Sq5R+z4DyMiyIzb6+7IEq2F5DIvmVSJj2NpqIgQeHhE=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -36,13 +34,9 @@ buildGoModule (finalAttrs: {
 
   postInstall = ''
     wrapProgram $out/bin/vhs --prefix PATH : ${
-      lib.makeBinPath (
-        [
-          ffmpeg
-          ttyd
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isLinux [ chromium ]
-      )
+      lib.makeBinPath [
+        ffmpeg
+      ]
     }
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
