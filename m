From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.textual-textarea: 0.17.3 -> 0.18.1
Date: Wed, 05 Aug 2026 21:36:54 +0000
Message-ID: <549681.patch.edcfc8d6b6f5@nixpkgs.nixlore.dev>
In-Reply-To: <549681@nixpkgs.nixlore.dev>
References: <549681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549681/commits/edcfc8d6b6f5433c53a0eb5686124d30c92878ea
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/textual-textarea/compare/v0.17.3...v0.18.1

Changelog: https://github.com/tconbeer/textual-textarea/releases/tag/v0.18.1
---
 .../python-modules/textual-textarea/default.nix       | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
index e81057c43528..1b8ddf277862 100644
--- a/pkgs/development/python-modules/textual-textarea/default.nix
+++ b/pkgs/development/python-modules/textual-textarea/default.nix
@@ -20,22 +20,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "textual-textarea";
-  version = "0.17.3";
+  version = "0.18.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tconbeer";
     repo = "textual-textarea";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m3aXTUKOklk6TJgxRV+KqxeHBL+Y7XDNCJaW12SLj0E=";
+    hash = "sha256-ixSzT6Mxh7n7pLlXnb9y2XJoSUwcETpJ9qylON0NxIo=";
   };
 
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [
-    "textual"
-  ];
-
   dependencies = [
     pyperclip
     textual
@@ -62,7 +59,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Text area (multi-line input) with syntax highlighting for Textual";
     homepage = "https://github.com/tconbeer/textual-textarea";
-    changelog = "https://github.com/tconbeer/textual-textarea/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/tconbeer/textual-textarea/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pcboy ];
   };
