From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-limiter: fix build
Date: Sat, 21 Feb 2026 17:48:25 +0000
Message-ID: <492828.patch.93ecb454fb45@nixpkgs.nixlore.dev>
In-Reply-To: <492828@nixpkgs.nixlore.dev>
References: <492828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492828/commits/93ecb454fb4588dd4fecf569600654c0c433e49c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-limiter/default.nix  | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/flask-limiter/default.nix b/pkgs/development/python-modules/flask-limiter/default.nix
index 9c0133fe30c7..9e2599004147 100644
--- a/pkgs/development/python-modules/flask-limiter/default.nix
+++ b/pkgs/development/python-modules/flask-limiter/default.nix
@@ -3,20 +3,20 @@
   asgiref,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   flask,
+  hatchling,
+  hatch-vcs,
   hiro,
   limits,
   ordered-set,
   pymemcache,
   pymongo,
+  pytest-check,
   pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
   redis,
   rich,
-  setuptools,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -31,30 +31,25 @@ buildPythonPackage rec {
     hash = "sha256-lrq4WCc2gxm039nXW6tiDt7laJFEICO0x9jw71UUwaI=";
   };
 
-  patches = [
-    # permit use of rich < 15 -- remove when updating past 3.12
-    (fetchpatch {
-      url = "https://github.com/alisaifee/flask-limiter/commit/008a5c89f249e18e5375f16d79efc3ac518e9bcc.patch";
-      hash = "sha256-dvTPVnuPs7xCRfUBBA1bgeWGuevFUZ+Kgl9MBHdgfKU=";
-    })
-  ];
-
   postPatch = ''
     # flask-restful is unmaintained and breaks regularly, don't depend on it
     substituteInPlace tests/test_views.py \
       --replace-fail "import flask_restful" ""
   '';
 
-  build-system = [ setuptools ];
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
 
   dependencies = [
     flask
     limits
     ordered-set
-    rich
   ];
 
   optional-dependencies = {
+    cli = [ rich ];
     redis = limits.optional-dependencies.redis;
     memcached = limits.optional-dependencies.memcached;
     mongodb = limits.optional-dependencies.mongodb;
@@ -62,6 +57,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     asgiref
+    pytest-check
     pytest-cov-stub
     pytest-mock
     pytestCheckHook
@@ -69,7 +65,8 @@ buildPythonPackage rec {
     redis
     pymemcache
     pymongo
-  ];
+  ]
+  ++ optional-dependencies.cli;
 
   disabledTests = [
     # flask-restful is unmaintained and breaks regularly
