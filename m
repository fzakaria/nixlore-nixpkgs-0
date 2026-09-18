From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.catkin-pkg: migrate to finalAttrs
Date: Fri, 18 Sep 2026 06:46:58 +0000
Message-ID: <564457.patch.0cd245dce4a5@nixpkgs.nixlore.dev>
In-Reply-To: <564457@nixpkgs.nixlore.dev>
References: <564457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564457/commits/0cd245dce4a51b611a312a4f1b791dc8d4a26306
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/catkin-pkg/default.nix            | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/catkin-pkg/default.nix b/pkgs/development/python-modules/catkin-pkg/default.nix
index d45e5b5ac22f..3b29e0ca8d79 100644
--- a/pkgs/development/python-modules/catkin-pkg/default.nix
+++ b/pkgs/development/python-modules/catkin-pkg/default.nix
@@ -9,7 +9,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "catkin-pkg";
   version = "1.1.1";
 
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ros-infrastructure";
     repo = "catkin_pkg";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-g259RzK7CfFOUJNAXUolrAgRUoKkvlKRy3LyCmrya2E=";
   };
 
@@ -37,12 +37,10 @@ buildPythonPackage rec {
   disabledTestPaths = [ "test/test_flake8.py" ];
 
   meta = {
-    changelog = "https://github.com/ros-infrastructure/catkin_pkg/blob/${src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/ros-infrastructure/catkin_pkg/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     description = "Library for retrieving information about catkin packages";
     homepage = "http://wiki.ros.org/catkin_pkg";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      wentasah
-    ];
+    maintainers = with lib.maintainers; [ wentasah ];
   };
-}
+})
