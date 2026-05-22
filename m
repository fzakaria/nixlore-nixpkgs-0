From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cucumber-expressions: 19.0.0 -> 19.0.1
Date: Fri, 22 May 2026 22:32:56 +0000
Message-ID: <523177.patch.b84836826e27@nixpkgs.nixlore.dev>
In-Reply-To: <523177@nixpkgs.nixlore.dev>
References: <523177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523177/commits/b84836826e27e90e5eccb036cb7eb6e5ea13b04b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cucumber/cucumber-expressions/compare/v19.0.0...v19.0.1

Changelog: https://github.com/cucumber/cucumber-expressions/blob/v19.0.1/CHANGELOG.md
---
 .../python-modules/cucumber-expressions/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cucumber-expressions/default.nix b/pkgs/development/python-modules/cucumber-expressions/default.nix
index 757b5eded4bd..548b0e83a5df 100644
--- a/pkgs/development/python-modules/cucumber-expressions/default.nix
+++ b/pkgs/development/python-modules/cucumber-expressions/default.nix
@@ -9,21 +9,21 @@
 
 buildPythonPackage rec {
   pname = "cucumber-expressions";
-  version = "19.0.0";
+  version = "19.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cucumber";
     repo = "cucumber-expressions";
     tag = "v${version}";
-    hash = "sha256-0KuHvByHYx7/mjySfWIKp1+ZYw+XNO25eoo5DhPcUsY=";
+    hash = "sha256-RosIA8LaXdpnqJYfowB4d1gWZTd8OfuetiBLNYX5dRc=";
   };
 
   sourceRoot = "${src.name}/python";
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.0,<0.10.0" uv_build
+      --replace-fail "uv_build>=0.11.0,<0.12.0" uv_build
   '';
 
   build-system = [ uv-build ];
