From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] crocoddyl: enable multithread
Date: Fri, 05 Jun 2026 21:15:58 +0000
Message-ID: <528586.patch.55adea6c165f@nixpkgs.nixlore.dev>
In-Reply-To: <528586@nixpkgs.nixlore.dev>
References: <528586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528586/commits/55adea6c165fdc97ac8628b851837776e6cdcd34
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crocoddyl/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/cr/crocoddyl/package.nix b/pkgs/by-name/cr/crocoddyl/package.nix
index b94bca7cd5cc..da6255b7b1e1 100644
--- a/pkgs/by-name/cr/crocoddyl/package.nix
+++ b/pkgs/by-name/cr/crocoddyl/package.nix
@@ -7,10 +7,13 @@
   ffmpeg,
   ipopt,
   lapack,
+  llvmPackages,
   lib,
   pinocchio,
   pkg-config,
   stdenv,
+
+  withMultithread ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -45,6 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
     pinocchio
   ];
 
+  buildInputs = lib.optionals (stdenv.hostPlatform.isDarwin && withMultithread) [
+    llvmPackages.openmp
+  ];
+
   checkInputs = [
     ffmpeg
   ];
@@ -53,8 +60,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
     (lib.cmakeBool "BUILD_EXAMPLES" false)
     (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false)
+    (lib.cmakeBool "BUILD_WITH_MULTITHREADS" withMultithread)
   ];
 
+  passthru = { inherit withMultithread; };
+
   prePatch = ''
     substituteInPlace \
       examples/CMakeLists.txt \
