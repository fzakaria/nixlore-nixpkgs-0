From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-manifest: disable failing tests, modernize with finalAttrs
Date: Thu, 03 Sep 2026 16:47:45 +0000
Message-ID: <559589.patch.10750937b65d@nixpkgs.nixlore.dev>
In-Reply-To: <559589@nixpkgs.nixlore.dev>
References: <559589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559589/commits/10750937b65dc73b312d27439168f178512c689c
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/check-manifest/default.nix    | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/check-manifest/default.nix b/pkgs/development/python-modules/check-manifest/default.nix
index 60a11b371a55..20f304aeba46 100644
--- a/pkgs/development/python-modules/check-manifest/default.nix
+++ b/pkgs/development/python-modules/check-manifest/default.nix
@@ -10,7 +10,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "check-manifest";
   version = "0.51";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mgedmin";
     repo = "check-manifest";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-tT6xQZwqJIsyrO9BjWweIeNgYaopziewerVBk0mFVYg=";
   };
 
@@ -40,6 +40,14 @@ buildPythonPackage rec {
   disabledTests = [
     # Test wants to setup a venv
     "test_build_sdist_pep517_isolated"
+
+    # Tests wants to read/write in a restricted area
+    "test_get_ignore_from_manifest"
+    "test_read_"
+
+    # Tests wants to write in argv
+    "test_extra_ignore_args"
+    "test_ignore_bad_ideas_args"
   ];
 
   pythonImportsCheck = [ "check_manifest" ];
@@ -47,9 +55,9 @@ buildPythonPackage rec {
   meta = {
     description = "Check MANIFEST.in in a Python source package for completeness";
     homepage = "https://github.com/mgedmin/check-manifest";
-    changelog = "https://github.com/mgedmin/check-manifest/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/mgedmin/check-manifest/blob/${finalAttrs.version}/CHANGES.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lewo ];
     mainProgram = "check-manifest";
   };
-}
+})
