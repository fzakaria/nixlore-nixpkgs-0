From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3Packages.argcomplete: 3.6.3 -> 3.7.2
Date: Sun, 23 Aug 2026 23:51:40 +0000
Message-ID: <555900.patch.bdd1e3b62fd8@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/bdd1e3b62fd8c5146581b892a01895165d8981a9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kislyuk/argcomplete/compare/v3.6.3...v3.7.2

Changelog: https://github.com/kislyuk/argcomplete/blob/v3.7.2/Changes.rst
---
 .../python-modules/argcomplete/default.nix           | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/argcomplete/default.nix b/pkgs/development/python-modules/argcomplete/default.nix
index a8a1afa8d5a1..713565f92f39 100644
--- a/pkgs/development/python-modules/argcomplete/default.nix
+++ b/pkgs/development/python-modules/argcomplete/default.nix
@@ -6,16 +6,16 @@
   hatch-vcs,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "argcomplete";
-  version = "3.6.3";
+  version = "3.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kislyuk";
     repo = "argcomplete";
-    tag = "v${version}";
-    hash = "sha256-GK78gW54cFE0yXra56wG8LnBL9CLbf0TuIgxFwA9zZY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WKIhWlftH9xgdklljAOmW4XYMbclGrCFTtsxws2FRzg=";
   };
 
   build-system = [
@@ -31,9 +31,9 @@ buildPythonPackage rec {
   meta = {
     description = "Bash tab completion for argparse";
     homepage = "https://kislyuk.github.io/argcomplete/";
-    changelog = "https://github.com/kislyuk/argcomplete/blob/${src.tag}/Changes.rst";
+    changelog = "https://github.com/kislyuk/argcomplete/blob/${finalAttrs.src.tag}/Changes.rst";
     downloadPage = "https://github.com/kislyuk/argcomplete";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ womfoo ];
   };
-}
+})
\ No newline at end of file
