From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/31] linuxPackages.prl-tools: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:38 +0000
Message-ID: <511832.patch.e206707fef96@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/e206707fef96743663590f95b961561636e79e92
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prl-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prl-tools/package.nix b/pkgs/by-name/pr/prl-tools/package.nix
index 75f7e3548a9e..92d7627deed8 100644
--- a/pkgs/by-name/pr/prl-tools/package.nix
+++ b/pkgs/by-name/pr/prl-tools/package.nix
@@ -12,7 +12,7 @@
   lib,
   makeWrapper,
   netcat,
-  p7zip,
+  _7zz,
   perl,
   stdenv,
   timetrap,
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoPatchelfHook
     bbe
     makeWrapper
-    p7zip
+    _7zz
     perl
     undmg
   ];
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     undmg $src
     export sourceRoot=prl-tools-build
-    7z x "Parallels Desktop.app/Contents/Resources/Tools/prl-tools-lin${lib.optionalString stdenv.hostPlatform.isAarch64 "-arm"}.iso" -o$sourceRoot
+    7zz x "Parallels Desktop.app/Contents/Resources/Tools/prl-tools-lin${lib.optionalString stdenv.hostPlatform.isAarch64 "-arm"}.iso" -o$sourceRoot
     runHook postUnpack
   '';
 
