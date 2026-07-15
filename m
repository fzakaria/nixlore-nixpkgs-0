From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tsid: enable daqp
Date: Wed, 15 Jul 2026 12:40:35 +0000
Message-ID: <542223.patch.b97abb7615df@nixpkgs.nixlore.dev>
In-Reply-To: <542223@nixpkgs.nixlore.dev>
References: <542223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542223/commits/b97abb7615df063319d1a3db64e3c8f02b20eba3
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsid/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ts/tsid/package.nix b/pkgs/by-name/ts/tsid/package.nix
index 0f2be1591577..94990693cd2c 100644
--- a/pkgs/by-name/ts/tsid/package.nix
+++ b/pkgs/by-name/ts/tsid/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   jrl-cmakemodules,
   lib,
+  daqp,
   llvmPackages,
   osqp-eigen,
   pinocchio,
@@ -23,6 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
     (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false)
+    (lib.cmakeBool "BUILD_WITH_DAQP" true)
     (lib.cmakeBool "BUILD_WITH_OSQP" true)
     (lib.cmakeBool "BUILD_WITH_PROXQP" true)
     (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
@@ -41,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
   propagatedBuildInputs = [
+    daqp
     eiquadprog
     osqp-eigen
     pinocchio
