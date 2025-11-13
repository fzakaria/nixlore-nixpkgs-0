From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xjadeo: 0.8.14 -> 0.8.14-unstable-2025-09-30
Date: Thu, 13 Nov 2025 13:52:01 +0000
Message-ID: <461251.patch.62a13663c32f@nixpkgs.nixlore.dev>
In-Reply-To: <461251@nixpkgs.nixlore.dev>
References: <461251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461251/commits/62a13663c32fc895f09d24dd7bcb8ec85b833242
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes: https://github.com/NixOS/nixpkgs/issues/461167
---
 pkgs/by-name/xj/xjadeo/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/xj/xjadeo/package.nix b/pkgs/by-name/xj/xjadeo/package.nix
index 6ba651e7244a..935e1ea1bd51 100644
--- a/pkgs/by-name/xj/xjadeo/package.nix
+++ b/pkgs/by-name/xj/xjadeo/package.nix
@@ -15,15 +15,15 @@
   xorg,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "xjadeo";
-  version = "0.8.14";
+  version = "0.8.14-unstable-2025-09-30";
 
   src = fetchFromGitHub {
     owner = "x42";
     repo = "xjadeo";
-    rev = "v${version}";
-    sha256 = "sha256-GTg0W3D0BRSxsmeVsB4On3MfwncScEGFJGVJK7wflCM=";
+    rev = "88dbd570148f05956ce9dcc49d4957250d516c7c";
+    hash = "sha256-SFP1uYaPEN9eqB4xaN6V17OGQrOF4ZyBM8NiZ+tSuYY=";
   };
 
   nativeBuildInputs = [
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     portmidi
   ];
 
-  meta = with lib; {
+  meta = {
     description = "X Jack Video Monitor";
     longDescription = ''
       Xjadeo is a software video player that displays a video-clip in sync with
@@ -58,8 +58,8 @@ stdenv.mkDerivation rec {
       synchronizing movie frames with external events.
     '';
     homepage = "https://xjadeo.sourceforge.net";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ mitchmindtree ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ mitchmindtree ];
   };
 }
