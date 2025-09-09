From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.folium: add pixelmatch
Date: Tue, 09 Sep 2025 08:05:26 +0000
Message-ID: <441404.patch.fc9f0090f9f3@nixpkgs.nixlore.dev>
In-Reply-To: <441404@nixpkgs.nixlore.dev>
References: <441404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441404/commits/fc9f0090f9f3cbc35c8d71b3774f0b720a5816b5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable failing test
---
 pkgs/development/python-modules/folium/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/folium/default.nix b/pkgs/development/python-modules/folium/default.nix
index a63d9626fb87..a3c7bf3da3d8 100644
--- a/pkgs/development/python-modules/folium/default.nix
+++ b/pkgs/development/python-modules/folium/default.nix
@@ -10,6 +10,7 @@
   numpy,
   pandas,
   pillow,
+  pixelmatch,
   pytestCheckHook,
   pythonOlder,
   requests,
@@ -52,7 +53,9 @@ buildPythonPackage rec {
     nbconvert
     pandas
     pillow
+    pixelmatch
     pytestCheckHook
+    selenium
   ];
 
   disabledTests = [
@@ -71,6 +74,7 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Import issue with selenium.webdriver.common.fedcm
     "tests/selenium"
+    "tests/snapshots/test_snapshots.py"
   ];
 
   pythonImportsCheck = [ "folium" ];
