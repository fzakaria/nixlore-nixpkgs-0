From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.sunpy: 7.1.2 -> 8.0.0
Date: Thu, 09 Jul 2026 00:07:30 +0000
Message-ID: <539760.patch.78df2e6667ce@nixpkgs.nixlore.dev>
In-Reply-To: <539760@nixpkgs.nixlore.dev>
References: <539760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539760/commits/78df2e6667ceebc3b5f5ea652f1f52813763840b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sunpy/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sunpy/default.nix b/pkgs/development/python-modules/sunpy/default.nix
index be52a3357bf8..23c9cddd7a95 100644
--- a/pkgs/development/python-modules/sunpy/default.nix
+++ b/pkgs/development/python-modules/sunpy/default.nix
@@ -55,12 +55,13 @@
   pytest-astropy,
   pytest-mock,
   pytestCheckHook,
+  responses,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "sunpy";
-  version = "7.1.2";
+  version = "8.0.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -68,7 +69,7 @@ buildPythonPackage (finalAttrs: {
     owner = "sunpy";
     repo = "sunpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-saq3vYJMKogXSBxKn/tqlSnE96K10EM27femC+Qx0Gw=";
+    hash = "sha256-VR0FvIkskjL1rvc0xOp+DSS+ocTJAAk4NYkO8+kpqmA=";
   };
 
   build-system = [
@@ -157,6 +158,7 @@ buildPythonPackage (finalAttrs: {
     pytest-astropy
     pytest-mock
     pytestCheckHook
+    responses
     writableTmpDirAsHomeHook
   ]
   ++ finalAttrs.passthru.optional-dependencies.all;
@@ -202,7 +204,9 @@ buildPythonPackage (finalAttrs: {
     "sunpy/net/jsoc/tests/test_jsoc.py"
     "sunpy/physics/differential_rotation.py"
     "sunpy/physics/tests/test_differential_rotation.py"
+    "sunpy/net/soar/tests/test_sunpy_soar.py"
     "sunpy/visualization"
+
     # Requires cdflib
     "sunpy/io/tests/test_cdf.py"
     "sunpy/timeseries"
