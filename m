From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cucumber-tag-expressions: 8.1.0 -> 9.1.0
Date: Sat, 28 Feb 2026 05:36:14 +0000
Message-ID: <495101.patch.3e694e834491@nixpkgs.nixlore.dev>
In-Reply-To: <495101@nixpkgs.nixlore.dev>
References: <495101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495101/commits/3e694e83449140b7decdc01ceafdf3037b81cdcd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cucumber/tag-expressions/compare/v8.1.0...v9.1.0

Changelog: https://github.com/cucumber/tag-expressions/blob/v9.1.0/CHANGELOG.md
---
 .../python-modules/cucumber-tag-expressions/default.nix  | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cucumber-tag-expressions/default.nix b/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
index dc11e4570d3f..745250882b32 100644
--- a/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
+++ b/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
@@ -10,18 +10,23 @@
 
 buildPythonPackage rec {
   pname = "cucumber-tag-expressions";
-  version = "8.1.0";
+  version = "9.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cucumber";
     repo = "tag-expressions";
     tag = "v${version}";
-    hash = "sha256-3uePEu+4StDP2IV3u/AUZLxxbVVegW7ZSUllWnXU8w0=";
+    hash = "sha256-jkuez7C3YDGmv484Lmc5PszVbnVXkcC12RryvTJkxxg=";
   };
 
   sourceRoot = "${src.name}/python";
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.10.0,<0.11.0" uv_build
+  '';
+
   build-system = [
     uv-build
   ];
