From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] gerbolyze: 3.1.9 -> 3.2.0
Date: Thu, 16 Apr 2026 08:20:04 +0000
Message-ID: <510525.patch.6f538fd61f1c@nixpkgs.nixlore.dev>
In-Reply-To: <510525@nixpkgs.nixlore.dev>
References: <510525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510525/commits/6f538fd61f1c46e8e2487c967a6a82f7b28c14db
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gerbolyze/package.nix | 27 +++++++++++----------------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ge/gerbolyze/package.nix b/pkgs/by-name/ge/gerbolyze/package.nix
index 4c0a6793ed48..690e38ca3313 100644
--- a/pkgs/by-name/ge/gerbolyze/package.nix
+++ b/pkgs/by-name/ge/gerbolyze/package.nix
@@ -8,12 +8,12 @@
 }:
 
 let
-  version = "3.1.9";
+  version = "3.2.0";
   src = fetchFromGitHub {
     owner = "jaseg";
     repo = "gerbolyze";
     tag = "v${version}";
-    hash = "sha256-bisLln3Y239HuJt0MkrCU+6vLLbEDxfTjEJMkcbE/wE=";
+    hash = "sha256-T3e0qoVD98u2lgCmQvof2SOqV8WkBkZrhnccURlJqsA=";
     fetchSubmodules = true;
   };
 
@@ -39,15 +39,16 @@ let
     };
   };
 in
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   inherit version src;
   pname = "gerbolyze";
   pyproject = true;
 
-  build-system = with python3Packages; [ setuptools ];
+  build-system = with python3Packages; [ uv-build ];
 
   pythonRemoveDeps = [
     # we already provide svg-flatten through a binary on the PATH
+    "resvg-wasi"
     "svg-flatten-wasi"
   ];
 
@@ -58,20 +59,9 @@ python3Packages.buildPythonApplication rec {
     python-slugify
     lxml
     gerbonara
+    resvg
   ];
 
-  preConfigure = ''
-    # setup.py tries to execute a call to git in a subprocess, this avoids it.
-    substituteInPlace setup.py \
-      --replace-fail "version = get_version()," \
-                     "version = '${version}'," \
-
-    # setup.py tries to execute a call to git in a subprocess, this avoids it.
-    substituteInPlace setup.py \
-      --replace-fail "long_description=format_readme_for_pypi()," \
-                     "long_description='\n'.join(Path('README.rst').read_text().splitlines()),"
-  '';
-
   pythonImportsCheck = [ "gerbolyze" ];
 
   nativeCheckInputs = [
@@ -89,6 +79,11 @@ python3Packages.buildPythonApplication rec {
     }"
   ];
 
+  preCheck = ''
+    substituteInPlace tests/test_integration.py \
+      --replace-fail "'gerbolyze'" "'${placeholder "out"}/bin/gerbolyze'"
+  '';
+
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
   };
