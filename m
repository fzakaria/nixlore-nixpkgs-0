From: "robert jakub" <rj@project2.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python31{3,4}.pkgs.meshcore: 2.2.5 -> 2.2.8
Date: Mon, 02 Mar 2026 14:53:52 +0000
Message-ID: <495860.patch.f831f8edadf4@nixpkgs.nixlore.dev>
In-Reply-To: <495860@nixpkgs.nixlore.dev>
References: <495860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495860/commits/f831f8edadf49aa6eac8222e6f7a32d64c4f7ade
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meshcore/default.nix       | 26 +++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/meshcore/default.nix b/pkgs/development/python-modules/meshcore/default.nix
index 3a45c35ad729..9d5a7330b5bb 100644
--- a/pkgs/development/python-modules/meshcore/default.nix
+++ b/pkgs/development/python-modules/meshcore/default.nix
@@ -1,25 +1,24 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-
-  # build-system
+  fetchFromGitHub,
   hatchling,
-
   # dependencies
   bleak,
   pycayennelpp,
-  pyserial-asyncio,
+  pyserial-asyncio-fast,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "meshcore";
-  version = "2.2.5";
+  version = "2.2.8";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-FYGBUKaoOAiDwrJyNW+rrQurEH87lDjP1mW8nKA9HRc=";
+  src = fetchFromGitHub {
+    owner = "meshcore-dev";
+    repo = "meshcore_py";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-S3hyA2TsgEHwB0gv5xFMTbwnAoGbceq0C5+8MBedD70=";
   };
 
   build-system = [ hatchling ];
@@ -27,7 +26,7 @@ buildPythonPackage rec {
   dependencies = [
     bleak
     pycayennelpp
-    pyserial-asyncio
+    pyserial-asyncio-fast
   ];
 
   pythonImportsCheck = [ "meshcore" ];
@@ -35,7 +34,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for communicating with meshcore companion radios";
     homepage = "https://github.com/meshcore-dev/meshcore_py";
+    changelog = "https://github.com/meshcore-dev/meshcore_py/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.haylin ];
+    maintainers = with lib.maintainers; [ haylin ];
   };
-}
+})
