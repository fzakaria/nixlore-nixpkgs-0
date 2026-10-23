From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] f3d: sort inputs
Date: Fri, 23 Oct 2026 07:23:54 +0000
Message-ID: <577695.patch.5e9fa1d2659d@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/5e9fa1d2659d4d4bf591f3ca00dcb1c96161bc8c
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f3/f3d/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index 30fc75864293..3d5d0726e410 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -2,19 +2,19 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  assimp,
+  autoPatchelfHook,
   cmake,
-  help2man,
+  fontconfig,
   gzip,
+  help2man,
   libxcb,
   libxt,
-  openusd,
   onetbb,
-  vtk,
-  autoPatchelfHook,
-  python3Packages,
   opencascade-occt,
-  assimp,
-  fontconfig,
+  openusd,
+  python3Packages,
+  vtk,
   withManual ? !stdenv.hostPlatform.isDarwin,
   withPythonBinding ? false,
   withUsd ? openusd.meta.available,
@@ -39,8 +39,8 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals withManual [
     # manpage
-    help2man
     gzip
+    help2man
   ]
   ++ lib.optionals stdenv.hostPlatform.isElf [
     # https://github.com/f3d-app/f3d/pull/1217
@@ -48,11 +48,11 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    vtk
-    opencascade-occt
     assimp
     fontconfig
     libxcb
+    opencascade-occt
+    vtk
   ]
   ++ lib.optionals withPythonBinding [
     python3Packages.python
@@ -61,8 +61,8 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals withUsd [
     libxt
-    openusd
     onetbb
+    openusd
   ];
 
   cmakeFlags = [
