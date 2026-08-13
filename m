From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aligator: 0.19.0 -> 0.19.1
Date: Thu, 13 Aug 2026 07:02:37 +0000
Message-ID: <552149.patch.92d274a01793@nixpkgs.nixlore.dev>
In-Reply-To: <552149@nixpkgs.nixlore.dev>
References: <552149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552149/commits/92d274a0179389d2fdd2aaa165c9ff144ef3a791
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Simple-Robotics/aligator/blob/v0.19.1/CHANGELOG.md
---
 pkgs/by-name/al/aligator/package.nix | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/al/aligator/package.nix b/pkgs/by-name/al/aligator/package.nix
index cacad509d7e8..d58e34e3d1b0 100644
--- a/pkgs/by-name/al/aligator/package.nix
+++ b/pkgs/by-name/al/aligator/package.nix
@@ -22,29 +22,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aligator";
-  version = "0.19.0";
+  version = "0.19.1";
 
   src = fetchFromGitHub {
     owner = "Simple-Robotics";
     repo = "aligator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8DO+lfM4mk4bA/IOEJlLaOp9snCUBHiw7RRcYEwJC7c=";
+    hash = "sha256-OeLeNXLPUDs907DHDOUE3r0G39e+nxF7HTSQjXYEryE=";
   };
 
-  # aligator 0.19.0 expect gbenchmark 1.9.5, which is not merged yet:
-  # https://github.com/NixOS/nixpkgs/pull/506375
-  postPatch = ''
-    substituteInPlace \
-        bench/lqr.cpp \
-        bench/se2-car.cpp \
-        bench/talos-walk.cpp \
-        bench/croc-talos-arm.cpp \
-        bench/gar-riccati.cpp \
-      --replace-fail \
-        "benchmark::Benchmark" \
-        "benchmark::internal::Benchmark"
-  '';
-
   outputs = [
     "doc"
     "out"
@@ -77,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false)
     (lib.cmakeBool "BUILD_WITH_PINOCCHIO_SUPPORT" true)
     (lib.cmakeBool "BUILD_CROCODDYL_COMPAT" true)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "BUILD_WITH_OPENMP_SUPPORT" true)
     (lib.cmakeBool "BUILD_WITH_CHOLMOD_SUPPORT" true)
     (lib.cmakeBool "GENERATE_PYTHON_STUBS" false) # this need git at configure time
