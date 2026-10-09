From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/64] python3Packages.mmtf-python: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:56:03 +0000
Message-ID: <572090.patch.f0aa3e8e7259@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/f0aa3e8e725965906ab9fe75b4243da920fd6c19
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mmtf-python/default.nix        | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mmtf-python/default.nix b/pkgs/development/python-modules/mmtf-python/default.nix
index 9e40d8a76adc..f32ed8e198f4 100644
--- a/pkgs/development/python-modules/mmtf-python/default.nix
+++ b/pkgs/development/python-modules/mmtf-python/default.nix
@@ -7,13 +7,14 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mmtf-python";
   version = "1.1.3";
   format = "setuptools";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "mmtf-python";
+    inherit (finalAttrs) version;
     hash = "sha256-EqAv4bcTHworjORbRvHgzdKLmBj+RJlVTCaISYfqDDI=";
   };
 
@@ -24,9 +25,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ unittestCheckHook ];
 
-  unittestFlagsArray = [
-    "-s mmtf/tests"
-    "-p \"*_tests.py\""
+  unittestFlags = [
+    "--start-directory=mmtf/tests"
+    "--pattern=*_tests.py"
   ];
 
   pythonImportsCheck = [ "mmtf" ];
@@ -34,8 +35,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python implementation of the MMTF API, decoder and encoder";
     homepage = "https://github.com/rcsb/mmtf-python";
-    changelog = "https://github.com/rcsb/mmtf-python/releases/tag/v${version}";
+    changelog = "https://github.com/rcsb/mmtf-python/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ natsukium ];
   };
-}
+})
