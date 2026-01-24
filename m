From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.mdformat-mkdocs: 4.4.2 -> 5.1.3
Date: Sat, 24 Jan 2026 23:53:34 +0000
Message-ID: <483504.patch.fdccb06c986c@nixpkgs.nixlore.dev>
In-Reply-To: <483504@nixpkgs.nixlore.dev>
References: <483504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483504/commits/fdccb06c986cc32f4c552b66245d0519015b3eb2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KyleKing/mdformat-mkdocs/compare/v4.4.2...v5.1.3

Changelog: https://github.com/KyleKing/mdformat-mkdocs/releases/tag/v5.1.3
---
 .../mdformat-mkdocs/default.nix               | 32 ++++++++++++-------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-mkdocs/default.nix b/pkgs/development/python-modules/mdformat-mkdocs/default.nix
index c824dd32655e..cd0aa4e37545 100644
--- a/pkgs/development/python-modules/mdformat-mkdocs/default.nix
+++ b/pkgs/development/python-modules/mdformat-mkdocs/default.nix
@@ -2,13 +2,15 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  flit-core,
+
+  # build-system
+  uv-build,
+
   mdformat-beautysh,
   mdformat-footnote,
-  mdformat-frontmatter,
+  mdformat-front-matters,
   mdformat-gfm,
   mdformat-simple-breaks,
-  mdformat-tables,
   mdformat,
   mdit-py-plugins,
   more-itertools,
@@ -16,19 +18,26 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mdformat-mkdocs";
-  version = "4.4.2";
+  version = "5.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KyleKing";
     repo = "mdformat-mkdocs";
-    tag = "v${version}";
-    hash = "sha256-u3IHqllknX6ilReXRVyZoDfqid8Ioe+zvC3wPh04HXo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PklT9LlaIQFG194zhHQhzR8kVe084Q+1Bo9180eOMd0=";
   };
 
-  build-system = [ flit-core ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.10" "uv_build"
+  '';
+
+  build-system = [
+    uv-build
+  ];
 
   dependencies = [
     mdformat
@@ -42,10 +51,9 @@ buildPythonPackage rec {
       mdformat-beautysh
       # mdformat-config
       mdformat-footnote
-      mdformat-frontmatter
+      mdformat-front-matters
       # mdformat-ruff
       mdformat-simple-breaks
-      mdformat-tables
       # mdformat-web
       # mdformat-wikilink
     ];
@@ -66,8 +74,8 @@ buildPythonPackage rec {
   meta = {
     description = "Mdformat plugin for MkDocs";
     homepage = "https://github.com/KyleKing/mdformat-mkdocs";
-    changelog = "https://github.com/KyleKing/mdformat-mkdocs/releases/tag/${src.tag}";
+    changelog = "https://github.com/KyleKing/mdformat-mkdocs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ aldoborrero ];
   };
-}
+})
