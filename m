From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rosbags: 0.11.0 -> 0.11.9
Date: Wed, 04 Nov 2026 12:34:15 +0000
Message-ID: <583173.patch.e4da4c25a7a8@nixpkgs.nixlore.dev>
In-Reply-To: <583173@nixpkgs.nixlore.dev>
References: <583173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583173/commits/e4da4c25a7a88b18b744aa309bd7743b70c4e1e4
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/ternaris/rosbags/-/compare/v0.11.0...v0.11.9

Changelog: https://gitlab.com/ternaris/rosbags/-/blob/v0.11.9/CHANGES.rst
---
 .../python-modules/rosbags/default.nix        | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/rosbags/default.nix b/pkgs/development/python-modules/rosbags/default.nix
index 5d48479bb73d..153ac2e46943 100644
--- a/pkgs/development/python-modules/rosbags/default.nix
+++ b/pkgs/development/python-modules/rosbags/default.nix
@@ -3,12 +3,15 @@
   fetchFromGitLab,
   buildPythonPackage,
   pythonAtLeast,
+  pythonOlder,
 
   # build-system
   setuptools,
   setuptools-scm,
 
   # dependencies
+  apsw,
+  backports-zstd,
   lz4,
   numpy,
   ruamel-yaml,
@@ -23,16 +26,16 @@
   declinate,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "rosbags";
-  version = "0.11.0";
+  version = "0.11.9";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "ternaris";
     repo = "rosbags";
-    tag = "v${version}";
-    hash = "sha256-CSRJIGLhQwuaGatfWIbnYNdjUva+klBYPyDbjHfUNlM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EPRmlAm44TVAcYTGzKob5GsxjMNJQ4RA9XY65c3Lbeo=";
   };
 
   build-system = [
@@ -41,13 +44,15 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    apsw
     lz4
     numpy
     ruamel-yaml
     typing-extensions
     zstandard
   ]
-  ++ lib.optional (pythonAtLeast "3.14") safelz4;
+  ++ lib.optional (pythonAtLeast "3.14") safelz4
+  ++ lib.optional (pythonOlder "3.14") backports-zstd;
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -62,8 +67,8 @@ buildPythonPackage rec {
   meta = {
     description = "Pure Python library to read, modify, convert, and write rosbag files";
     homepage = "https://gitlab.com/ternaris/rosbags";
-    changelog = "https://gitlab.com/ternaris/rosbags/-/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://gitlab.com/ternaris/rosbags/-/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nim65s ];
   };
-}
+})
