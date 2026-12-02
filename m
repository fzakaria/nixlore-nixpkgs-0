From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cucumber-expressions: 20.1.0 -> 20.2.0
Date: Wed, 02 Dec 2026 17:52:14 +0000
Message-ID: <596728.patch.44f8320a7c5b@nixpkgs.nixlore.dev>
In-Reply-To: <596728@nixpkgs.nixlore.dev>
References: <596728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596728/commits/44f8320a7c5b17a3d6394e3d07f5e0732dd1ebe3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cucumber/cucumber-expressions/compare/v20.1.0...v20.2.0

Changelog: https://github.com/cucumber/cucumber-expressions/blob/v20.2.0/CHANGELOG.md
---
 .../python-modules/cucumber-expressions/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cucumber-expressions/default.nix b/pkgs/development/python-modules/cucumber-expressions/default.nix
index 8cb7f74a2f3f..a8b7922c41ea 100644
--- a/pkgs/development/python-modules/cucumber-expressions/default.nix
+++ b/pkgs/development/python-modules/cucumber-expressions/default.nix
@@ -9,21 +9,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cucumber-expressions";
-  version = "20.1.0";
+  version = "20.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cucumber";
     repo = "cucumber-expressions";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g/u0+6rNl9uax5f2VwC2UaAjHh1jJQ95tA7mCN8cM9Y=";
+    hash = "sha256-s+O+L1bFaIhVLiTmjw33v1Az2fd9IvSVYzqx9lo8mJI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.12.0,<0.13.0" uv_build
+      --replace-fail "uv_build>=0.13.0,<0.14.0" uv_build
   '';
 
   build-system = [ uv-build ];
