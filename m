From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tldr: 3.3.0 -> 3.4.3
Date: Tue, 27 Jan 2026 21:25:48 +0000
Message-ID: <484512.patch.12590cdc65a8@nixpkgs.nixlore.dev>
In-Reply-To: <484512@nixpkgs.nixlore.dev>
References: <484512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484512/commits/12590cdc65a81a25fc03f622a6f17d7c215900b0
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tldr/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/tl/tldr/package.nix b/pkgs/by-name/tl/tldr/package.nix
index d3ca9c8cd38b..2d03455de2bf 100644
--- a/pkgs/by-name/tl/tldr/package.nix
+++ b/pkgs/by-name/tl/tldr/package.nix
@@ -6,26 +6,24 @@
   python3Packages,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tldr";
-  version = "3.3.0";
+  version = "3.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tldr-pages";
     repo = "tldr-python-client";
-    tag = version;
-    hash = "sha256-lc0Jen8vW4BNg784td1AZa2GTYvXC1d83FnAe5RZqpY=";
+    tag = finalAttrs.version;
+    hash = "sha256-YdVmgV7N67XswcGlUN1hhXpRXGMHhY34VBxfr7i/MBs=";
   };
 
   build-system = with python3Packages; [
-    setuptools
-    wheel
+    hatchling
   ];
 
   dependencies = with python3Packages; [
     termcolor
-    colorama
     shtab
   ];
 
@@ -56,7 +54,7 @@ python3Packages.buildPythonApplication rec {
       through a man page for the correct flags.
     '';
     homepage = "https://tldr.sh";
-    changelog = "https://github.com/tldr-pages/tldr-python-client/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/tldr-pages/tldr-python-client/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       taeer
@@ -65,4 +63,4 @@ python3Packages.buildPythonApplication rec {
     ];
     mainProgram = "tldr";
   };
-}
+})
