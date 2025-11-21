From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.plexapi: modernize
Date: Fri, 21 Nov 2025 14:58:04 +0000
Message-ID: <463775.patch.b8a681ecf252@nixpkgs.nixlore.dev>
In-Reply-To: <463775@nixpkgs.nixlore.dev>
References: <463775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463775/commits/b8a681ecf2520793b1924fcda78315a909403d8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plexapi/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/plexapi/default.nix b/pkgs/development/python-modules/plexapi/default.nix
index c17dd19df0f2..fb3599fca048 100644
--- a/pkgs/development/python-modules/plexapi/default.nix
+++ b/pkgs/development/python-modules/plexapi/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   requests,
   setuptools,
   tqdm,
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "4.17.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "pkkid";
     repo = "python-plexapi";
@@ -39,7 +36,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python bindings for the Plex API";
     homepage = "https://github.com/pkkid/python-plexapi";
-    changelog = "https://github.com/pkkid/python-plexapi/releases/tag/${version}";
+    changelog = "https://github.com/pkkid/python-plexapi/releases/tag/${src.tag}";
     license = licenses.bsd3;
     maintainers = [ ];
   };
