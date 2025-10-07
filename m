From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymicro-vad: 1.0.2 -> 2.0.0
Date: Tue, 07 Oct 2025 23:28:08 +0000
Message-ID: <449705.patch.a62d31233dae@nixpkgs.nixlore.dev>
In-Reply-To: <449705@nixpkgs.nixlore.dev>
References: <449705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449705/commits/a62d31233dae5b9e857565bfb9a5ecf760ab6409
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rhasspy/pymicro-vad/releases/tag/2.0.0
---
 .../python-modules/pymicro-vad/default.nix         | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pymicro-vad/default.nix b/pkgs/development/python-modules/pymicro-vad/default.nix
index 8c796390bf15..ff5070517be7 100644
--- a/pkgs/development/python-modules/pymicro-vad/default.nix
+++ b/pkgs/development/python-modules/pymicro-vad/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
 
   # build-system
-  pybind11,
   setuptools,
 
   # tests
@@ -13,27 +12,28 @@
 
 buildPythonPackage rec {
   pname = "pymicro-vad";
-  version = "1.0.2";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "pymicro-vad";
-    tag = version;
-    hash = "sha256-yKy/oD6nl2qZW64+aAHZRAEFextCXT6RpMfPThB8DXE=";
+    tag = "v${version}";
+    hash = "sha256-CGtyb4RQj5+c6P/JqbW2y6KHYj+UbraRVqeWxeYX0Z8=";
   };
 
   build-system = [
-    pybind11
     setuptools
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "pymicro_vad" ];
 
   meta = {
-    changelog = "https://github.com/rhasspy/pymicro-vad/releases/tag/${version}";
+    changelog = "https://github.com/rhasspy/pymicro-vad/releases/tag/${src.tag}";
     description = "Self-contained voice activity detector";
     homepage = "https://github.com/rhasspy/pymicro-vad";
     license = lib.licenses.asl20;
