From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.powerapi: modernize
Date: Sun, 14 Dec 2025 19:31:50 +0000
Message-ID: <470825.patch.d9b56b84eadd@nixpkgs.nixlore.dev>
In-Reply-To: <470825@nixpkgs.nixlore.dev>
References: <470825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470825/commits/d9b56b84eaddfa5183338c2172f0d8c9aa52480e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/powerapi/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/powerapi/default.nix b/pkgs/development/python-modules/powerapi/default.nix
index aeae78b3f09f..86f9a5807fca 100644
--- a/pkgs/development/python-modules/powerapi/default.nix
+++ b/pkgs/development/python-modules/powerapi/default.nix
@@ -10,7 +10,6 @@
   pytest-cov-stub,
   pytest-timeout,
   pytestCheckHook,
-  pythonOlder,
   pyzmq,
   setproctitle,
   setuptools,
@@ -21,8 +20,6 @@ buildPythonPackage rec {
   version = "2.10.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "powerapi-ng";
     repo = "powerapi";
@@ -58,7 +55,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python framework for building software-defined power meters";
     homepage = "https://github.com/powerapi-ng/powerapi";
-    changelog = "https://github.com/powerapi-ng/powerapi/releases/tag/v${version}";
+    changelog = "https://github.com/powerapi-ng/powerapi/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
