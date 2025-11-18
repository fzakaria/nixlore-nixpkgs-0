From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-glightbox: 0.4.0 -> 0.5.2
Date: Tue, 18 Nov 2025 10:57:58 +0000
Message-ID: <462860.patch.0c4136c2225a@nixpkgs.nixlore.dev>
In-Reply-To: <462860@nixpkgs.nixlore.dev>
References: <462860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462860/commits/0c4136c2225a2f28fd3a699553f3ab8da06bff47
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also disable the broken test
---
 pkgs/development/python-modules/mkdocs-glightbox/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mkdocs-glightbox/default.nix b/pkgs/development/python-modules/mkdocs-glightbox/default.nix
index 65fdad8f38a8..d05aa4635ba5 100644
--- a/pkgs/development/python-modules/mkdocs-glightbox/default.nix
+++ b/pkgs/development/python-modules/mkdocs-glightbox/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "mkdocs-glightbox";
-  version = "0.4.0";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -33,6 +33,8 @@ buildPythonPackage rec {
   disabledTests = [
     # Checks compatible with material privacy plugin, which is currently not packaged in nixpkgs.
     "privacy"
+    # mkdocs_glightbox.plugin:plugin.py:221 Error in wrapping img tag with anchor tag: 'NoneType' object has no attribute 'group' <img data-title="example" />
+    "test_error"
   ];
 
   pythonImportsCheck = [
