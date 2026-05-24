From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-fx: migrate to finalAttrs
Date: Sun, 24 May 2026 20:28:37 +0000
Message-ID: <523757.patch.3ddcc9cf6f44@nixpkgs.nixlore.dev>
In-Reply-To: <523757@nixpkgs.nixlore.dev>
References: <523757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523757/commits/3ddcc9cf6f44c4e7361e9d1b49fa99f1ecb07d29
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-fx/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-fx/default.nix b/pkgs/development/python-modules/python-fx/default.nix
index c3f51a2e3936..7940ff348526 100644
--- a/pkgs/development/python-modules/python-fx/default.nix
+++ b/pkgs/development/python-modules/python-fx/default.nix
@@ -26,7 +26,7 @@
   yamale,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-fx";
   version = "0.4.0";
   pyproject = true;
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "cielong";
     repo = "pyfx";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-a9gKdM6InH0KP0yrDOo6W90ClMVshbVxLjtiG9yiq1s=";
   };
 
@@ -88,9 +88,9 @@ buildPythonPackage rec {
   meta = {
     description = "Module to view JSON in a TUI";
     homepage = "https://github.com/cielong/pyfx";
-    changelog = "https://github.com/cielong/pyfx/releases/tag/${src.tag}";
+    changelog = "https://github.com/cielong/pyfx/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "pyfx";
   };
-}
+})
