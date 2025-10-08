From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.billiard: modernize
Date: Wed, 08 Oct 2025 17:43:33 +0000
Message-ID: <450006.patch.e429a6a2f342@nixpkgs.nixlore.dev>
In-Reply-To: <450006@nixpkgs.nixlore.dev>
References: <450006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450006/commits/e429a6a2f34231f7627ece18727c865d1ae990af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed restriction for Python version older than 3.7 and updated changelog URL to use the source tag.
---
 pkgs/development/python-modules/billiard/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/billiard/default.nix b/pkgs/development/python-modules/billiard/default.nix
index 44c04d42bc89..8909b676fa5d 100644
--- a/pkgs/development/python-modules/billiard/default.nix
+++ b/pkgs/development/python-modules/billiard/default.nix
@@ -5,7 +5,6 @@
   setuptools,
   pytestCheckHook,
   psutil,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "4.2.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "celery";
     repo = "billiard";
@@ -39,7 +36,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python multiprocessing fork with improvements and bugfixes";
     homepage = "https://github.com/celery/billiard";
-    changelog = "https://github.com/celery/billiard/blob/v${version}/CHANGES.txt";
+    changelog = "https://github.com/celery/billiard/blob/${src.tag}/CHANGES.txt";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ nickcao ];
   };
