From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyzipper: modernize
Date: Fri, 15 May 2026 02:41:29 +0000
Message-ID: <520301.patch.318f39c0b670@nixpkgs.nixlore.dev>
In-Reply-To: <520301@nixpkgs.nixlore.dev>
References: <520301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520301/commits/318f39c0b6701bfb839034f5e2768fc18afb46f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyzipper/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyzipper/default.nix b/pkgs/development/python-modules/pyzipper/default.nix
index a1530e622e17..cf6072db1445 100644
--- a/pkgs/development/python-modules/pyzipper/default.nix
+++ b/pkgs/development/python-modules/pyzipper/default.nix
@@ -8,7 +8,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyzipper";
   version = "0.4.0";
   pyproject = true;
@@ -16,15 +16,15 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "danifus";
     repo = "pyzipper";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-an+DmsyoIAwYvYXGFnJ/3+KIf6sqNJlA7uJp0leV18I=";
   };
 
   __darwinAllowLocalNetworking = true;
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ pycryptodomex ];
+  dependencies = [ pycryptodomex ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -50,8 +50,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python zipfile extensions";
     homepage = "https://github.com/danifus/pyzipper";
-    changelog = "https://github.com/danifus/pyzipper/blob/v${version}/HISTORY.rst";
+    changelog = "https://github.com/danifus/pyzipper/blob/v${finalAttrs.src.tag}/HISTORY.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
