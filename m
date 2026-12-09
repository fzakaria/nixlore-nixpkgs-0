From: "Jonas Franke" <info@jonasfranke.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jinja2-cli: 0.8.2 -> 1.0.1
Date: Wed, 09 Dec 2026 12:10:22 +0000
Message-ID: <599798.patch.843f87cb7181@nixpkgs.nixlore.dev>
In-Reply-To: <599798@nixpkgs.nixlore.dev>
References: <599798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599798/commits/843f87cb71815f3cbf1cd1b4bd99770ad8c9f51d
X-GitHub-Login: JonasFranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5.5 Medium
---
 pkgs/by-name/ji/jinja2-cli/package.nix | 29 +++++++++++++++-----------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
index e004bd18c20c..4272e7e6ccc3 100644
--- a/pkgs/by-name/ji/jinja2-cli/package.nix
+++ b/pkgs/by-name/ji/jinja2-cli/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   extras ? [
     "hjson"
@@ -11,29 +11,34 @@
   ],
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "jinja2-cli";
-  version = "0.8.2";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mattrobenolt";
     repo = "jinja2-cli";
-    rev = version;
-    hash = "sha256-67gYt0nZX+VTVaoSxVXGzbRiXD7EMsVBFWC8wHo+Vw0=";
+    rev = "v${version}";
+    hash = "sha256-VEAJ/HHAtWd2QqZLm32mIf0YwQ67weum1sI47sKz3Hs=";
   };
 
-  nativeBuildInputs = [
-    python3.pkgs.setuptools
-    python3.pkgs.wheel
+  build-system = [
+    python3Packages.uv-build
   ];
 
+  # Upstream pins uv_build version
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.0,<0.10.0" "uv_build"
+  '';
+
   nativeCheckInputs = [
-    python3.pkgs.pytestCheckHook
+    python3Packages.pytestCheckHook
   ];
 
-  propagatedBuildInputs =
-    with python3.pkgs;
+  dependencies =
+    with python3Packages;
     [
       jinja2
     ]
@@ -41,7 +46,7 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [ "jinja2cli" ];
 
-  optional-dependencies = with python3.pkgs; {
+  optional-dependencies = with python3Packages; {
     hjson = [ hjson ];
     json5 = [ json5 ];
     toml = [ toml ];
