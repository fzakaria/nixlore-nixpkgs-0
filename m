From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.mdformat-myst: 0.2.0 -> 0.3.0
Date: Sat, 24 Jan 2026 23:53:35 +0000
Message-ID: <483504.patch.0f308bb8364c@nixpkgs.nixlore.dev>
In-Reply-To: <483504@nixpkgs.nixlore.dev>
References: <483504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483504/commits/0f308bb8364c6ce94936ccbb5a5ecc32b5d16c01
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/executablebooks/mdformat-myst/compare/v0.2.0...0.3.0

Changelog:
https://github.com/executablebooks/mdformat-myst/releases/tag/v0.3.0/CHANGELOG.md
---
 .../python-modules/mdformat-myst/default.nix  | 26 ++++++++++++-------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-myst/default.nix b/pkgs/development/python-modules/mdformat-myst/default.nix
index 01a5a327accb..5d6465b29b9a 100644
--- a/pkgs/development/python-modules/mdformat-myst/default.nix
+++ b/pkgs/development/python-modules/mdformat-myst/default.nix
@@ -2,26 +2,32 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   flit-core,
+
+  # dependencies
   mdformat,
   mdformat-footnote,
-  mdformat-frontmatter,
-  mdformat-tables,
+  mdformat-front-matters,
+  mdformat-gfm,
   mdit-py-plugins,
   ruamel-yaml,
+
+  # tests
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mdformat-myst";
-  version = "0.2.1";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "executablebooks";
     repo = "mdformat-myst";
-    tag = "v${version}";
-    hash = "sha256-Ty9QOsOTCNfhdLVuLfD0x63OFfHhODr14i/dhN+Sqnc=";
+    tag = finalAttrs.version;
+    hash = "sha256-y0zN47eK0UqTHx6ft/OrczAjdHdmPKIByCnz1c1JURQ=";
   };
 
   build-system = [ flit-core ];
@@ -29,8 +35,8 @@ buildPythonPackage rec {
   dependencies = [
     mdformat
     mdformat-footnote
-    mdformat-frontmatter
-    mdformat-tables
+    mdformat-front-matters
+    mdformat-gfm
     mdit-py-plugins
     ruamel-yaml
   ];
@@ -42,8 +48,8 @@ buildPythonPackage rec {
   meta = {
     description = "Mdformat plugin for MyST compatibility";
     homepage = "https://github.com/executablebooks/mdformat-myst";
-    changelog = "https://github.com/executablebooks/mdformat-myst/releases/tag/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/executablebooks/mdformat-myst/releases/tag/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mattkang ];
   };
-}
+})
