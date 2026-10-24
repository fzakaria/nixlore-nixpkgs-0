From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.confight: enable tests
Date: Sat, 24 Oct 2026 10:06:56 +0000
Message-ID: <578250.patch.a554d3839bb1@nixpkgs.nixlore.dev>
In-Reply-To: <578250@nixpkgs.nixlore.dev>
References: <578250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578250/commits/a554d3839bb140df5914457d3f0e081d4abedaf8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/confight/default.nix         | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/confight/default.nix b/pkgs/development/python-modules/confight/default.nix
index 02289082c845..98f5031a9db6 100644
--- a/pkgs/development/python-modules/confight/default.nix
+++ b/pkgs/development/python-modules/confight/default.nix
@@ -2,6 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pyhamcrest,
+  pytestCheckHook,
   setuptools,
   toml,
 }:
@@ -22,9 +24,22 @@ buildPythonPackage rec {
 
   dependencies = [ toml ];
 
+  nativeCheckInputs = [
+    pyhamcrest
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [ "confight" ];
 
-  doCheck = false;
+  preCheck = ''
+    export PATH="$PATH:$out/bin";
+  '';
+
+  disabledTests = [
+    # CLI output issue
+    "test_it_should_print_help"
+    "test_it_should_show_config"
+  ];
 
   meta = {
     description = "Python context manager for managing pid files";
