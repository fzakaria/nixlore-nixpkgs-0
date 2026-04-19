From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.latex2mathml: 3.79.0 -> 3.81.0
Date: Sun, 19 Apr 2026 14:37:40 +0000
Message-ID: <511409.patch.48e5964b4464@nixpkgs.nixlore.dev>
In-Reply-To: <511409@nixpkgs.nixlore.dev>
References: <511409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511409/commits/48e5964b4464256bb9b948d8b531c9ef824ef80f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/latex2mathml/default.nix    | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/latex2mathml/default.nix b/pkgs/development/python-modules/latex2mathml/default.nix
index b3d77daf2b5a..9ab55f770a71 100644
--- a/pkgs/development/python-modules/latex2mathml/default.nix
+++ b/pkgs/development/python-modules/latex2mathml/default.nix
@@ -2,34 +2,40 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  hatchling,
+  uv-build,
   pytestCheckHook,
   pytest-cov-stub,
   multidict,
-  xmljson,
+  syrupy,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "latex2mathml";
-  version = "3.79.0";
+  version = "3.81.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "roniemartinez";
     repo = "latex2mathml";
     tag = finalAttrs.version;
-    hash = "sha256-/ixS6TlovxOZgBqDq1t6KzcG6EKBSYwf3c+drHjQec4=";
+    hash = "sha256-NY8SVEN9i8OcT8YS8887/TgLuIYAsS26me2BqGW0ubs=";
   };
 
-  build-system = [ hatchling ];
+  build-system = [ uv-build ];
 
   nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
     multidict
-    xmljson
+    syrupy
   ];
 
+  # nixpkgs is only at uv_build 0.10.0
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.10.11,<0.11.0' 'uv_build'
+  '';
+
   pythonImportsCheck = [ "latex2mathml" ];
 
   meta = {
