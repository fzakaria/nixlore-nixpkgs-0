From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pytimeparse: migrate to finalAttrs
Date: Sat, 10 Oct 2026 12:12:46 +0000
Message-ID: <572468.patch.20eae6a1a1b3@nixpkgs.nixlore.dev>
In-Reply-To: <572468@nixpkgs.nixlore.dev>
References: <572468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572468/commits/20eae6a1a1b3a0c7fcff3b543099d17653acf388
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytimeparse/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytimeparse/default.nix b/pkgs/development/python-modules/pytimeparse/default.nix
index 07f4a69bf34a..83bdf3c863f9 100644
--- a/pkgs/development/python-modules/pytimeparse/default.nix
+++ b/pkgs/development/python-modules/pytimeparse/default.nix
@@ -6,19 +6,20 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytimeparse";
   version = "1.1.9";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-HxwL7c++SBt498sR26fYEDlFWvi6AU6vxt8GDJwKsVY=";
   };
 
   build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
+
   enabledTestPaths = [ "pytimeparse/tests/testtimeparse.py" ];
 
   pythonImportsCheck = [ "pytimeparse" ];
@@ -26,8 +27,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library to parse various kinds of time expressions";
     homepage = "https://github.com/wroberts/pytimeparse";
-    changelog = "https://github.com/wroberts/pytimeparse/releases/tag/${version}";
+    changelog = "https://github.com/wroberts/pytimeparse/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
