From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pyecharts: modernize
Date: Wed, 17 Dec 2025 09:23:30 +0000
Message-ID: <471603.patch.cbba0059dd19@nixpkgs.nixlore.dev>
In-Reply-To: <471603@nixpkgs.nixlore.dev>
References: <471603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471603/commits/cbba0059dd1984e88f52c0b4913b03182ccab6dd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyecharts/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyecharts/default.nix b/pkgs/development/python-modules/pyecharts/default.nix
index b3d04bbfc070..d2b09be15f82 100644
--- a/pkgs/development/python-modules/pyecharts/default.nix
+++ b/pkgs/development/python-modules/pyecharts/default.nix
@@ -8,7 +8,6 @@
   pillow,
   prettytable,
   pytestCheckHook,
-  pythonOlder,
   requests,
   setuptools,
   simplejson,
@@ -19,8 +18,6 @@ buildPythonPackage rec {
   version = "2.0.9";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "pyecharts";
     repo = "pyecharts";
@@ -60,7 +57,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python Echarts Plotting Library";
     homepage = "https://github.com/pyecharts/pyecharts";
-    changelog = "https://github.com/pyecharts/pyecharts/releases/tag/v${version}";
+    changelog = "https://github.com/pyecharts/pyecharts/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
