From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] corallium: 2.1.1 -> 2.4.0
Date: Tue, 06 Oct 2026 12:07:37 +0000
Message-ID: <570856.patch.dfd707a18914@nixpkgs.nixlore.dev>
In-Reply-To: <570856@nixpkgs.nixlore.dev>
References: <570856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570856/commits/dfd707a189145da946fda41f76a92386132797cd
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch from poetry-core to uv_build and refresh dependencies to match
the new upstream packaging. Upstream also declares a bogus
self-dependency, which trips the python runtime deps check; drop it in
postPatch. copier-template-tester 3.0.0 requires corallium >= 2.3.0.

Assisted-by: Goose + GLM 5.3 Flash
---
 .../python-modules/corallium/default.nix      | 28 +++++++++++++------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/corallium/default.nix b/pkgs/development/python-modules/corallium/default.nix
index 8378e4ee4dba..44f4d5ff44b4 100644
--- a/pkgs/development/python-modules/corallium/default.nix
+++ b/pkgs/development/python-modules/corallium/default.nix
@@ -3,36 +3,48 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
-  poetry-core,
-  pydantic,
-  python,
   rich,
   tomli,
+  typing-extensions,
+  uv-build,
 }:
 buildPythonPackage rec {
   pname = "corallium";
-  version = "2.1.1";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KyleKing";
     repo = "corallium";
     tag = version;
-    hash = "sha256-0P8qmX+1zigL4jaA4TTuqAzFkyhQUfdGmPLxkFnT0qE=";
+    hash = "sha256-BtePG2XcukAytbNyIfH3rBesx7nu7J1TLtfbzZO37Os=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.26,<2.0" "uv_build"
+    # Upstream declares a bogus self-dependency which breaks the runtime deps check
+    substituteInPlace pyproject.toml --replace-fail "'corallium>=2.0.1'," ""
+  '';
+
   build-system = [
-    poetry-core
+    uv-build
   ];
 
   dependencies = [
     beartype
-    pydantic
     rich
+    tomli
+    typing-extensions
   ];
 
+  # Top-level __init__ pulls the full subpackage tree; no optional deps needed
+  pythonImportsCheck = [ "corallium" ];
+
+  # tests/ requires dev deps (structlog, pytest-*) not worth packaging here
+
   meta = {
-    description = "Shared functionality for calcipy-ecosystem";
+    description = "Shared functionality for the calcipy-ecosystem";
     homepage = "https://corallium.kyleking.me";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yajo ];
