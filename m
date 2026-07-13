From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.websockets: 16.0 -> 16.1
Date: Mon, 13 Jul 2026 09:37:43 +0000
Message-ID: <541370.patch.b884e4d9e1db@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/b884e4d9e1dbbb6cdd73f0890610f43740ba3285
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aaugustin/websockets/blob/16.1/docs/project/changelog.rst
---
 pkgs/development/python-modules/websockets/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/websockets/default.nix b/pkgs/development/python-modules/websockets/default.nix
index 237f4d9fb994..f3b488e7302c 100644
--- a/pkgs/development/python-modules/websockets/default.nix
+++ b/pkgs/development/python-modules/websockets/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   unittestCheckHook,
+  pyprojectVersionPatchHook,
   pythonAtLeast,
   setuptools,
   werkzeug,
@@ -11,16 +12,18 @@
 
 buildPythonPackage rec {
   pname = "websockets";
-  version = "16.0";
+  version = "16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aaugustin";
     repo = "websockets";
     tag = version;
-    hash = "sha256-75FkU45qbOb+xbJO4VKqfWBTep+Toh6OWch2WXnU4bg=";
+    hash = "sha256-YbiDoL4edb6QGDOBRBJliRhEOs5UvZUgWO9f+ooyBcc=";
   };
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   build-system = [ setuptools ];
 
   disabledTests = [
