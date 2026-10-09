From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/64] python3Packages.pyperf: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:56:12 +0000
Message-ID: <572090.patch.28420989b94a@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/28420989b94a57ceac0f4c76157c9ee38ccf5c4e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyperf/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyperf/default.nix b/pkgs/development/python-modules/pyperf/default.nix
index 7903a717fc30..3687b845235c 100644
--- a/pkgs/development/python-modules/pyperf/default.nix
+++ b/pkgs/development/python-modules/pyperf/default.nix
@@ -7,13 +7,14 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyperf";
   version = "2.10.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "pyperf";
+    inherit (finalAttrs) version;
     hash = "sha256-3ZPM/aeSFHJSk+lfH6bgDLSmStzxMmA5SG1OH5HKqmI=";
   };
 
@@ -23,9 +24,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ unittestCheckHook ];
 
-  unittestFlagsArray = [
-    "-s"
-    "pyperf/tests/"
+  unittestFlags = [
+    "--start-directory=pyperf/tests"
     "-v"
   ];
 
@@ -35,8 +35,8 @@ buildPythonPackage rec {
     description = "Python module to generate and modify perf";
     mainProgram = "pyperf";
     homepage = "https://pyperf.readthedocs.io/";
-    changelog = "https://github.com/psf/pyperf/releases/tag/${version}";
+    changelog = "https://github.com/psf/pyperf/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
