From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mim-solvers: enable multithread
Date: Fri, 05 Jun 2026 21:15:59 +0000
Message-ID: <528586.patch.b2afa58a06df@nixpkgs.nixlore.dev>
In-Reply-To: <528586@nixpkgs.nixlore.dev>
References: <528586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528586/commits/b2afa58a06df354b0f868b9542bac2c46bd16aca
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mim-solvers/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mim-solvers/package.nix b/pkgs/by-name/mi/mim-solvers/package.nix
index 28bd2bf43e02..bd3ac880fd01 100644
--- a/pkgs/by-name/mi/mim-solvers/package.nix
+++ b/pkgs/by-name/mi/mim-solvers/package.nix
@@ -28,7 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
+  buildInputs = lib.optional (
+    stdenv.hostPlatform.isDarwin && crocoddyl.withMultithread
+  ) llvmPackages.openmp;
 
   propagatedBuildInputs = [
     crocoddyl
@@ -38,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false)
     (lib.cmakeBool "BUILD_WITH_PROXSUITE" true)
+    (lib.cmakeBool "BUILD_WITH_MULTITHREADS" crocoddyl.withMultithread)
   ];
 
   nativeCheckInputs = [
