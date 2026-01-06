From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.click-threading: modernize
Date: Tue, 06 Jan 2026 08:05:27 +0000
Message-ID: <477379.patch.dd789aae8e62@nixpkgs.nixlore.dev>
In-Reply-To: <477379@nixpkgs.nixlore.dev>
References: <477379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477379/commits/dd789aae8e62d6b491aaf5a3857f88aa9787a62b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../click-threading/default.nix               | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/click-threading/default.nix b/pkgs/development/python-modules/click-threading/default.nix
index b69c7f7c93aa..20c96efd5f3e 100644
--- a/pkgs/development/python-modules/click-threading/default.nix
+++ b/pkgs/development/python-modules/click-threading/default.nix
@@ -1,36 +1,34 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  pytest,
   click,
-  isPy3k,
-  futures ? null,
+  fetchPypi,
+  pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "click-threading";
   version = "0.5.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-rc/mI8AqWVwQfDFAcvZ6Inj+TrQLcsDRoskDzHivNDk=";
   };
 
-  nativeCheckInputs = [ pytest ];
-  propagatedBuildInputs = [ click ] ++ lib.optional (!isPy3k) futures;
+  build-system = [ setuptools ];
+
+  dependencies = [ click ];
 
-  checkPhase = ''
-    py.test
-  '';
+  nativeCheckInputs = [ pytestCheckHook ];
 
-  # Tests are broken on 3.x
-  doCheck = !isPy3k;
+  pythonImportsCheck = [ "click_threading" ];
 
   meta = {
-    homepage = "https://github.com/click-contrib/click-threading/";
     description = "Multithreaded Click apps made easy";
+    homepage = "https://github.com/click-contrib/click-threading/";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
