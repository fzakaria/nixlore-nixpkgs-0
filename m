From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dillo-plus: fix build with gcc15
Date: Fri, 10 Apr 2026 23:06:02 +0000
Message-ID: <508781.patch.673ff919b040@nixpkgs.nixlore.dev>
In-Reply-To: <508781@nixpkgs.nixlore.dev>
References: <508781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508781/commits/673ff919b040629533ebb4a2352c13e858cac9bc
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dillo-plus/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/dillo-plus/package.nix b/pkgs/by-name/di/dillo-plus/package.nix
index f1caa7955ea2..4015fd519db2 100644
--- a/pkgs/by-name/di/dillo-plus/package.nix
+++ b/pkgs/by-name/di/dillo-plus/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchDebianPatch,
   fltk,
   giflib,
   libjpeg,
@@ -23,6 +24,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7DZ+Ruu1sb+yKHSigdFEVe0xkrsQXSQ2esPhujD3Qrc=";
   };
 
+  patches = [
+    (fetchDebianPatch {
+      pname = "dillo";
+      version = "3.0.5";
+      debianRevision = "7.2";
+      patch = "gcc-15.patch";
+      hash = "sha256-DFtR5h8N/vl0Lv5tRHgO2Lz0719ORGog02r0zSYMVYU=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
   ];
@@ -51,6 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fgaz ];
     mainProgram = "dillo";
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux;
   };
 })
