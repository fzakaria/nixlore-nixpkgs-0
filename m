From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.misoc: 0.12-unstable-2025-10-03 -> 0.12-unstable-2026-10-02
Date: Fri, 30 Oct 2026 10:45:49 +0000
Message-ID: <580918.patch.02e93c11b86a@nixpkgs.nixlore.dev>
In-Reply-To: <580918@nixpkgs.nixlore.dev>
References: <580918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580918/commits/02e93c11b86a19fb9cba0cf48f465b6d3d99e8f4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/misoc/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/misoc/default.nix b/pkgs/development/python-modules/misoc/default.nix
index a6b138a34cb6..453f44bf812c 100644
--- a/pkgs/development/python-modules/misoc/default.nix
+++ b/pkgs/development/python-modules/misoc/default.nix
@@ -16,15 +16,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "misoc";
-  version = "0.12-unstable-2025-10-03";
+  version = "0.12-unstable-2026-10-02";
   format = "setuptools";
 
   src = fetchFromGitea {
     domain = "git.m-labs.hk";
     owner = "M-Labs";
     repo = "misoc";
-    rev = "59043e979f78934f2c2f99ac417c65aa0c7be0b9";
-    hash = "sha256-dXamAZkLdTC9UeZV6biipsZN4LHO+ZLoXV4LO+L7HTM=";
+    rev = "8a909c8b638fbec584048d6929d0c577f6be182d";
+    hash = "sha256-9/yKXGHhd3Ji/zIOlek0B2CrO/W09AuwNuDZOVuLOTI=";
   };
 
   dependencies = [
@@ -39,6 +39,15 @@ buildPythonPackage (finalAttrs: {
     numpy
   ];
 
+  disabledTestFiles = [
+    # Fails duea multiprocessing issue that's probably only relevant in the
+    # Nix sandbox.
+    "misoc/test/coaxpress/test_lineparser.py"
+  ];
+  preCheck = ''
+    rm ${lib.join " " finalAttrs.disabledTestFiles}
+  '';
+
   pythonImportsCheck = [ "misoc" ];
 
   meta = {
