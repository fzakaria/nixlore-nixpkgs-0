From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.openapi-spec-validator: 0.7.2 -> 0.8.4
Date: Sun, 15 Mar 2026 18:31:40 +0000
Message-ID: <500171.patch.4c0bcddf32f5@nixpkgs.nixlore.dev>
In-Reply-To: <500171@nixpkgs.nixlore.dev>
References: <500171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500171/commits/4c0bcddf32f5d8cc1c8eaad9d8b23612c4835a51
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-openapi/openapi-spec-validator/compare/0.7.2...0.8.4

Changelog: https://github.com/p1c2u/openapi-spec-validator/releases/tag/0.8.4
---
 .../openapi-spec-validator/default.nix               | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/openapi-spec-validator/default.nix b/pkgs/development/python-modules/openapi-spec-validator/default.nix
index 10d82f26212c..658b97639a83 100644
--- a/pkgs/development/python-modules/openapi-spec-validator/default.nix
+++ b/pkgs/development/python-modules/openapi-spec-validator/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "openapi-spec-validator";
-  version = "0.7.2";
+  version = "0.8.4";
   pyproject = true;
 
   # no tests via pypi sdist
@@ -27,12 +27,16 @@ buildPythonPackage rec {
     owner = "python-openapi";
     repo = "openapi-spec-validator";
     tag = version;
-    hash = "sha256-APEx7+vc824DLmdzLvhfFVrcjPxVwwUwxkh19gjXEvc=";
+    hash = "sha256-KY9mDnF/R2UO8WZ0WyBzpZQsVBxzxnTK6zyqvUb+hVw=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  pythonRelaxDeps = [
+    "jsonschema"
+  ];
+
+  dependencies = [
     jsonschema
     jsonschema-path
     lazy-object-proxy
