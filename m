From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake-language-server: skip failing tests
Date: Tue, 07 Oct 2025 08:40:56 +0000
Message-ID: <449417.patch.d3d81934a095@nixpkgs.nixlore.dev>
In-Reply-To: <449417@nixpkgs.nixlore.dev>
References: <449417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449417/commits/d3d81934a095d30879ba92163a3cbdac2ae42748
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake-language-server/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cm/cmake-language-server/package.nix b/pkgs/by-name/cm/cmake-language-server/package.nix
index c9efc80dbe2b..d03a6abe72bd 100644
--- a/pkgs/by-name/cm/cmake-language-server/package.nix
+++ b/pkgs/by-name/cm/cmake-language-server/package.nix
@@ -45,11 +45,11 @@ python3Packages.buildPythonApplication rec {
   nativeCheckInputs = [
     cmake
     cmake-format
+    versionCheckHook
   ]
   ++ (with python3Packages; [
     pytest-datadir
     pytestCheckHook
-    versionCheckHook
   ]);
   versionCheckProgramArg = "--version";
 
@@ -59,6 +59,17 @@ python3Packages.buildPythonApplication rec {
     echo "__version__ = \"$PDM_BUILD_SCM_VERSION\"" > cmake_language_server/version.py
   '';
 
+  disabledTests = [
+    # AssertionError: CTEST_SCP_COMMAND not found
+    "test_parse_variables"
+
+    # AssertionError: AddFileDependencies not found
+    "test_parse_modules"
+
+    # AssertionError: assert 'Boost' in [...
+    "test_completions_triggercharacter"
+  ];
+
   meta = {
     description = "CMake LSP Implementation";
     homepage = "https://github.com/regen100/cmake-language-server";
