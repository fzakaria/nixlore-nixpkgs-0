From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cucumber-expressions: 18.1.0 -> 19.0.0
Date: Sat, 28 Feb 2026 04:18:07 +0000
Message-ID: <495079.patch.67ed87f988b2@nixpkgs.nixlore.dev>
In-Reply-To: <495079@nixpkgs.nixlore.dev>
References: <495079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495079/commits/67ed87f988b219319079c79190bb50b678afe492
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cucumber/cucumber-expressions/compare/v18.1.0...v19.0.0

Changelog: https://github.com/cucumber/cucumber-expressions/blob/v19.0.0/CHANGELOG.md
---
 .../python-modules/cucumber-expressions/default.nix      | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cucumber-expressions/default.nix b/pkgs/development/python-modules/cucumber-expressions/default.nix
index 1624c6f45fd2..757b5eded4bd 100644
--- a/pkgs/development/python-modules/cucumber-expressions/default.nix
+++ b/pkgs/development/python-modules/cucumber-expressions/default.nix
@@ -9,18 +9,23 @@
 
 buildPythonPackage rec {
   pname = "cucumber-expressions";
-  version = "18.1.0";
+  version = "19.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cucumber";
     repo = "cucumber-expressions";
     tag = "v${version}";
-    hash = "sha256-X/ukgf5+Tn0G9E40W8KsVfo3f0NYEOnYWag4IXmHjY8=";
+    hash = "sha256-0KuHvByHYx7/mjySfWIKp1+ZYw+XNO25eoo5DhPcUsY=";
   };
 
   sourceRoot = "${src.name}/python";
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.0,<0.10.0" uv_build
+  '';
+
   build-system = [ uv-build ];
 
   pythonImportsCheck = [ "cucumber_expressions" ];
