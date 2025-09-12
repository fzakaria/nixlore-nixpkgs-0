From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.flake8-import-order: fetch src from GitHub
Date: Fri, 12 Sep 2025 13:17:38 +0000
Message-ID: <442369.patch.9b7b290696db@nixpkgs.nixlore.dev>
In-Reply-To: <442369@nixpkgs.nixlore.dev>
References: <442369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442369/commits/9b7b290696dbe0a7a5f599d52ff7dbb35082a1f7
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flake8-import-order/default.nix    | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/flake8-import-order/default.nix b/pkgs/development/python-modules/flake8-import-order/default.nix
index 021db4025821..b64afe82c6b7 100644
--- a/pkgs/development/python-modules/flake8-import-order/default.nix
+++ b/pkgs/development/python-modules/flake8-import-order/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   flake8,
   pycodestyle,
   pylama,
@@ -14,10 +14,11 @@ buildPythonPackage rec {
   version = "0.19.2";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit version;
-    pname = "flake8_import_order";
-    hash = "sha256-Ezs8VUl2MeQjUHT8mKlQeLuoF4MjefIqMfCtJFW8sLI=";
+  src = fetchFromGitHub {
+    owner = "PyCQA";
+    repo = "flake8-import-order";
+    tag = version;
+    hash = "sha256-mXw3+pQMr2Ut1prj9sCZc4jyErDOyWJgq6OBPU1nZxs=";
   };
 
   build-system = [ setuptools ];
