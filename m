From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cucumber-expressions: 20.0.0 -> 20.1.0
Date: Wed, 28 Oct 2026 22:34:17 +0000
Message-ID: <580260.patch.812450cfe5d9@nixpkgs.nixlore.dev>
In-Reply-To: <580260@nixpkgs.nixlore.dev>
References: <580260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580260/commits/812450cfe5d9c6363668b3296f048d53b8cd4882
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cucumber/cucumber-expressions/compare/v20.0.0...v20.1.0

Changelog: https://github.com/cucumber/cucumber-expressions/blob/v20.1.0/CHANGELOG.md
---
 .../python-modules/cucumber-expressions/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cucumber-expressions/default.nix b/pkgs/development/python-modules/cucumber-expressions/default.nix
index cc794395545c..8cb7f74a2f3f 100644
--- a/pkgs/development/python-modules/cucumber-expressions/default.nix
+++ b/pkgs/development/python-modules/cucumber-expressions/default.nix
@@ -9,21 +9,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cucumber-expressions";
-  version = "20.0.0";
+  version = "20.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cucumber";
     repo = "cucumber-expressions";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aPxD6snSQCA0y5tagvMy95bVtsk0qGf4KglTsuCGolU=";
+    hash = "sha256-g/u0+6rNl9uax5f2VwC2UaAjHh1jJQ95tA7mCN8cM9Y=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.11.0,<0.12.0" uv_build
+      --replace-fail "uv_build>=0.12.0,<0.13.0" uv_build
   '';
 
   build-system = [ uv-build ];
