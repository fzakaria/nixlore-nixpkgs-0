From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lpd8editor: 0.0.16 -> 0.0.18
Date: Sun, 10 May 2026 12:59:46 +0000
Message-ID: <518695.patch.a0c70f7db3ef@nixpkgs.nixlore.dev>
In-Reply-To: <518695@nixpkgs.nixlore.dev>
References: <518695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518695/commits/a0c70f7db3ef4cf3e91a0ead6a840266abd06cb0
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lpd8editor/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lp/lpd8editor/package.nix b/pkgs/by-name/lp/lpd8editor/package.nix
index 34a8c5a0b7f1..f5a6822948d6 100644
--- a/pkgs/by-name/lp/lpd8editor/package.nix
+++ b/pkgs/by-name/lp/lpd8editor/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  qt5,
+  qt6Packages,
   stdenv,
   gitMinimal,
   fetchFromGitHub,
@@ -10,24 +10,26 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lpd8editor";
-  version = "0.0.16";
+  version = "0.0.18";
 
   src = fetchFromGitHub {
     owner = "charlesfleche";
     repo = "lpd8editor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lRp2RhNiIf1VrryfKqYFSbKG3pktw3M7B49fXVoj+C8=";
+    hash = "sha256-ru6uyoBWWab/D1YLfJ8qXlFOazSJXQER7jgOgjHYrvc=";
   };
 
   buildInputs = [
-    qt5.qttools
+    qt6Packages.qtbase
+    qt6Packages.qtsvg
+    qt6Packages.qttools
     alsa-lib
   ];
 
   nativeBuildInputs = [
     cmake
     gitMinimal
-    qt5.wrapQtAppsHook
+    qt6Packages.wrapQtAppsHook
   ];
 
   meta = {
