From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.paste: use finalAttrs
Date: Tue, 24 Nov 2026 07:07:49 +0000
Message-ID: <592453.patch.b87969af9a22@nixpkgs.nixlore.dev>
In-Reply-To: <592453@nixpkgs.nixlore.dev>
References: <592453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592453/commits/b87969af9a22dcd509cb3e525110770153464e8a
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paste/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/paste/default.nix b/pkgs/development/python-modules/paste/default.nix
index 6a373193cb28..83f5e3ebf6be 100644
--- a/pkgs/development/python-modules/paste/default.nix
+++ b/pkgs/development/python-modules/paste/default.nix
@@ -6,7 +6,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "paste";
   version = "3.11.0";
   pyproject = true;
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pasteorg";
     repo = "paste";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-5eQU9pHazxKX9zMEd7oghKCke//uN4BVnmwYMR5lnSE=";
   };
 
@@ -38,8 +38,8 @@ buildPythonPackage rec {
   meta = {
     description = "Tools for using a Web Server Gateway Interface stack";
     homepage = "https://pythonpaste.readthedocs.io/";
-    changelog = "https://github.com/pasteorg/paste/blob/${version}/docs/news.txt";
+    changelog = "https://github.com/pasteorg/paste/blob/${finalAttrs.version}/docs/news.txt";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
