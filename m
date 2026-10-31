From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] python3Packages.scim2-models: 0.7.0 -> 0.12.4
Date: Sat, 31 Oct 2026 18:52:16 +0000
Message-ID: <581494.patch.45cebbf72318@nixpkgs.nixlore.dev>
In-Reply-To: <581494@nixpkgs.nixlore.dev>
References: <581494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581494/commits/45cebbf7231887779d57f52eb9190560d9258fa8
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-scim/scim2-models/compare/0.7.0...0.12.4

Changelog: https://github.com/python-scim/scim2-models/releases/tag/0.12.4
---
 .../python-modules/scim2-models/default.nix   | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/scim2-models/default.nix b/pkgs/development/python-modules/scim2-models/default.nix
index 47db4a85d543..763ddedaddc6 100644
--- a/pkgs/development/python-modules/scim2-models/default.nix
+++ b/pkgs/development/python-modules/scim2-models/default.nix
@@ -3,17 +3,15 @@
   buildPythonPackage,
   fetchFromGitHub,
   uv-build,
+  lark,
   pydantic,
   pytestCheckHook,
-  django,
-  fastapi,
-  flask,
-  httpx,
+  precis-i18n,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "scim2-models";
-  version = "0.7.0";
+  version = "0.12.4";
 
   pyproject = true;
 
@@ -21,24 +19,25 @@ buildPythonPackage (finalAttrs: {
     owner = "python-scim";
     repo = "scim2-models";
     tag = finalAttrs.version;
-    hash = "sha256-Es8FEQSGWSWRwACvJzmN3bO+1QionBIKPME9SH/D9EI=";
+    hash = "sha256-W3IdMFoq7jwoD3EAjT8x1MPSgHetgfXtEbjJt2h1dX4=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.8.9,<0.9.0" "uv_build"
+      --replace-fail "uv_build>=0.12.13,<0.14.0" "uv_build"
   '';
 
   build-system = [ uv-build ];
 
-  dependencies = [ pydantic ] ++ pydantic.optional-dependencies.email;
+  dependencies = [
+    lark
+    pydantic
+  ]
+  ++ pydantic.optional-dependencies.email;
 
   nativeCheckInputs = [
     pytestCheckHook
-    django
-    fastapi
-    flask
-    httpx
+    precis-i18n
   ];
 
   pythonImportsCheck = [ "scim2_models" ];
