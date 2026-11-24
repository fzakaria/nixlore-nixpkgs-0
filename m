From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.beaker: 1.13.0 -> 1.14.1
Date: Tue, 24 Nov 2026 07:07:51 +0000
Message-ID: <592453.patch.e626e2fcbc98@nixpkgs.nixlore.dev>
In-Reply-To: <592453@nixpkgs.nixlore.dev>
References: <592453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592453/commits/e626e2fcbc989a28d06ac5d62ff0c6807cca5302
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bbangert/beaker/compare/1.13.0...1.14.1

Changelog: https://github.com/bbangert/beaker/blob/1.14.1/CHANGELOG
---
 .../python-modules/beaker/default.nix         | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/beaker/default.nix b/pkgs/development/python-modules/beaker/default.nix
index bd556adcaef3..7c8cb7cbf50f 100644
--- a/pkgs/development/python-modules/beaker/default.nix
+++ b/pkgs/development/python-modules/beaker/default.nix
@@ -3,50 +3,50 @@
   buildPythonPackage,
   fetchFromGitHub,
   glibcLocales,
-  pylibmc,
   python-memcached,
   redis,
   pymongo,
-  mock,
   webtest,
   sqlalchemy,
-  pycrypto,
   cryptography,
+  pycryptodome,
   pytestCheckHook,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "beaker";
-  version = "1.13.0";
+  version = "1.14.1";
   pyproject = true;
 
-  # The pypy release do not contains the tests
   src = fetchFromGitHub {
     owner = "bbangert";
     repo = "beaker";
     tag = version;
-    hash = "sha256-HzjhOPXElwKoJLrhGIbVn798tbX/kaS1EpQIX+vXCtE=";
+    hash = "sha256-LvpsknCAXVoRFCy1jlrlqeAPpHhEbtCXuQuBf+vBJDs=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     sqlalchemy
-    pycrypto
     cryptography
   ];
 
+  optional-dependencies = {
+    cryptography = [ cryptography ];
+    pycryptodome = [ pycryptodome ];
+  };
+
   nativeCheckInputs = [
     glibcLocales
     python-memcached
-    mock
-    pylibmc
     pymongo
     redis
     webtest
     pytestCheckHook
-  ];
+  ]
+  ++ lib.concatAttrValues optional-dependencies;
 
   # Can not run memcached tests because it immediately tries to connect.
   # Disable external tests because they need to connect to a live database.
@@ -55,9 +55,12 @@ buildPythonPackage rec {
     "tests/test_managers/test_ext_*"
   ];
 
+  pythonImportsCheck = [ "beaker" ];
+
   meta = {
     description = "Session and Caching library with WSGI Middleware";
     homepage = "https://github.com/bbangert/beaker";
+    changelog = "https://github.com/bbangert/beaker/blob/${version}/CHANGELOG";
     license = lib.licenses.bsd3;
     maintainers = [ ];
     knownVulnerabilities = [ "CVE-2013-7489" ];
