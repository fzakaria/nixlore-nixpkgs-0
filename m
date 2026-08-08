From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mpi4py: switch to finalAttrs
Date: Sat, 08 Aug 2026 12:52:28 +0000
Message-ID: <550476.patch.b0f2f7c9502f@nixpkgs.nixlore.dev>
In-Reply-To: <550476@nixpkgs.nixlore.dev>
References: <550476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550476/commits/b0f2f7c9502f449bbc1d41634975e8dcda314851
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpi4py/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index 83eaf43ce68e..4401c0a5f3a9 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -13,7 +13,7 @@
   mpich,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mpi4py";
   version = "4.1.2";
   pyproject = true;
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     repo = "mpi4py";
     owner = "mpi4py";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-h9RZr+xLmp+cVvrPkew3AOJLE8okd4A/2oqhsSmVBXU=";
   };
 
@@ -69,7 +69,7 @@ buildPythonPackage rec {
     mpiexec -n 1 python test/main.py -v
     echo 'Testing mpi4py (np=2)'
     mpiexec -n 2 python test/main.py -v -f -e spawn${
-      lib.concatMapStrings (test: " -x ${test}") disabledTests
+      lib.concatMapStrings (test: " -x ${test}") finalAttrs.disabledTests
     }
 
     runHook postCheck
@@ -86,8 +86,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python bindings for the Message Passing Interface standard";
     homepage = "https://github.com/mpi4py/mpi4py";
-    changelog = "https://github.com/mpi4py/mpi4py/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/mpi4py/mpi4py/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ doronbehar ];
   };
-}
+})
