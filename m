From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] mim-solvers: use jrl-cmakemodules docs helper
Date: Wed, 08 Jul 2026 09:35:39 +0000
Message-ID: <539525.patch.4cf5a4f64681@nixpkgs.nixlore.dev>
In-Reply-To: <539525@nixpkgs.nixlore.dev>
References: <539525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539525/commits/4cf5a4f646818a98aa4775e27a149a028e4785fd
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mim-solvers/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mi/mim-solvers/package.nix b/pkgs/by-name/mi/mim-solvers/package.nix
index bd3ac880fd01..66c702dd4a70 100644
--- a/pkgs/by-name/mi/mim-solvers/package.nix
+++ b/pkgs/by-name/mi/mim-solvers/package.nix
@@ -1,12 +1,10 @@
 {
-  cmake,
   crocoddyl,
   ctestCheckHook,
   fetchFromGitHub,
-  fetchpatch,
+  jrl-cmakemodules,
   lib,
   llvmPackages,
-  pkg-config,
   proxsuite,
   stdenv,
   nix-update-script,
@@ -23,21 +21,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-t21zzUo+Oiqvr3lYN9v1lCeoki3I1FWPqo3gWzM6Kdw=";
   };
 
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
+  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
 
-  buildInputs = lib.optional (
-    stdenv.hostPlatform.isDarwin && crocoddyl.withMultithread
-  ) llvmPackages.openmp;
+  buildInputs = [
+    jrl-cmakemodules
+  ]
+  ++ lib.optional (stdenv.hostPlatform.isDarwin && crocoddyl.withMultithread) llvmPackages.openmp;
 
   propagatedBuildInputs = [
     crocoddyl
     proxsuite
   ];
 
-  cmakeFlags = [
+  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
     (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false)
     (lib.cmakeBool "BUILD_WITH_PROXSUITE" true)
     (lib.cmakeBool "BUILD_WITH_MULTITHREADS" crocoddyl.withMultithread)
