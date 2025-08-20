From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-services: modernize
Date: Wed, 20 Aug 2025 19:46:10 +0000
Message-ID: <435372.patch.c5ad55629128@nixpkgs.nixlore.dev>
In-Reply-To: <435372@nixpkgs.nixlore.dev>
References: <435372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435372/commits/c5ad55629128935845fc5719acf2e08b1ce94ce9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pytest-services/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-services/default.nix b/pkgs/development/python-modules/pytest-services/default.nix
index c45a7649629f..edc37a706137 100644
--- a/pkgs/development/python-modules/pytest-services/default.nix
+++ b/pkgs/development/python-modules/pytest-services/default.nix
@@ -6,7 +6,6 @@
   pylibmc,
   pytest,
   pytestCheckHook,
-  pythonOlder,
   requests,
   setuptools-scm,
   toml,
@@ -19,8 +18,6 @@ buildPythonPackage rec {
   version = "2.2.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "pytest-dev";
     repo = "pytest-services";
@@ -28,14 +25,14 @@ buildPythonPackage rec {
     hash = "sha256-kWgqb7+3/hZKUz7B3PnfxHZq6yU3JUeJ+mruqrMD/NE=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools-scm
     toml
   ];
 
   buildInputs = [ pytest ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     requests
     psutil
     zc-lockfile
