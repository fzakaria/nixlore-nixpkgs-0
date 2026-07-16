From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.cucumber-tag-expressions: 9.1.0 -> 10.0.0
Date: Thu, 16 Jul 2026 03:46:33 +0000
Message-ID: <542456.patch.56578f40d886@nixpkgs.nixlore.dev>
In-Reply-To: <542456@nixpkgs.nixlore.dev>
References: <542456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542456/commits/56578f40d8868d91257faf9d40b33bf06fad3d16
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cucumber/tag-expressions/compare/v9.1.0...v10.0.0

Changelog: https://github.com/cucumber/tag-expressions/blob/v10.0.0/CHANGELOG.md
---
 .../python-modules/cucumber-tag-expressions/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cucumber-tag-expressions/default.nix b/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
index 745250882b32..b4f20a78cfe5 100644
--- a/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
+++ b/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
@@ -10,21 +10,21 @@
 
 buildPythonPackage rec {
   pname = "cucumber-tag-expressions";
-  version = "9.1.0";
+  version = "10.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cucumber";
     repo = "tag-expressions";
     tag = "v${version}";
-    hash = "sha256-jkuez7C3YDGmv484Lmc5PszVbnVXkcC12RryvTJkxxg=";
+    hash = "sha256-GXgFACoes5g8E+I24tYuI3KVzFhZaFB3Gr4TJXKBpQs=";
   };
 
   sourceRoot = "${src.name}/python";
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.10.0,<0.11.0" uv_build
+      --replace-fail "uv_build>=0.11.0,<0.12.0" uv_build
   '';
 
   build-system = [
