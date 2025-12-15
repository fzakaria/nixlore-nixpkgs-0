From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] python3Packages.pandas-ta: use fetchurl, mark unfree
Date: Mon, 15 Dec 2025 23:15:29 +0000
Message-ID: <471180.patch.cbd852d6d86e@nixpkgs.nixlore.dev>
In-Reply-To: <471180@nixpkgs.nixlore.dev>
References: <471180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471180/commits/cbd852d6d86e3bfded37ac8467173e862b2f2c13
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pandas-ta/default.nix        | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pandas-ta/default.nix b/pkgs/development/python-modules/pandas-ta/default.nix
index 1a047254dc49..654957d1431e 100644
--- a/pkgs/development/python-modules/pandas-ta/default.nix
+++ b/pkgs/development/python-modules/pandas-ta/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchurl,
   nix-update-script,
   numpy,
   pandas,
@@ -14,16 +14,14 @@
 
 buildPythonPackage rec {
   pname = "pandas-ta";
-  version = "0.3.14";
+  version = "0.3.14b";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  src = fetchFromGitHub {
-    owner = "twopirllc";
-    repo = "pandas-ta";
-    tag = version;
-    hash = "sha256-1s4/u0oN596VIJD94Tb0am3P+WGosRv9ihD+OIMdIBE=";
+  src = fetchurl {
+    url = "https://www.pandas-ta.dev/assets/zip/pandas_ta-${version}.tar.gz";
+    hash = "sha256-D6Na7IMdKBXqMLhxaIqNIKdrKIp74tJswAw1zYwJqZM=";
   };
 
   postPatch = ''
@@ -51,9 +49,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Technical Analysis Indicators";
-    homepage = "https://github.com/twopirllc/pandas-ta";
-    changelog = "https://github.com/twopirllc/pandas-ta/blob/${version}";
-    license = lib.licenses.mit;
+    homepage = "https://www.pandas-ta.dev/";
+    license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ derdennisop ];
   };
 }
