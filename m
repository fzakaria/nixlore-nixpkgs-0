From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.allure-python-commons-test: modernize
Date: Sun, 04 Jan 2026 09:59:48 +0000
Message-ID: <476806.patch.b08bed44c10a@nixpkgs.nixlore.dev>
In-Reply-To: <476806@nixpkgs.nixlore.dev>
References: <476806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476806/commits/b08bed44c10a9514ac9b7c2aa306daaff355a3a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/allure-python-commons-test/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/allure-python-commons-test/default.nix b/pkgs/development/python-modules/allure-python-commons-test/default.nix
index 8c961b8c5b29..4b5424b6fb1f 100644
--- a/pkgs/development/python-modules/allure-python-commons-test/default.nix
+++ b/pkgs/development/python-modules/allure-python-commons-test/default.nix
@@ -13,7 +13,7 @@
 buildPythonPackage rec {
   pname = "allure-python-commons-test";
   version = "2.15.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "allure_python_commons_test";
@@ -21,9 +21,9 @@ buildPythonPackage rec {
     hash = "sha256-eRjjsxiXm/7nMyaJS5pXhpNmrjOhnd1o7+F9ZwGzI/I=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     attrs
     pluggy
     six
