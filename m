From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-services: 2.2.2 -> 2.3.0
Date: Wed, 18 Nov 2026 23:47:22 +0000
Message-ID: <590160.patch.e5abab3cb4d0@nixpkgs.nixlore.dev>
In-Reply-To: <590160@nixpkgs.nixlore.dev>
References: <590160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590160/commits/e5abab3cb4d080728dadc52217a052ecec05c7cc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytest-dev/pytest-services/compare/v2.2.2...v2.3.0

Changelog: https://github.com/pytest-dev/pytest-services/blob/v2.3.0/CHANGES.rst
---
 .../pytest-services/default.nix               | 28 +++++++++++--------
 pkgs/top-level/python-packages.nix            |  4 ++-
 2 files changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-services/default.nix b/pkgs/development/python-modules/pytest-services/default.nix
index c9b7d27c89bf..7fbed0512b31 100644
--- a/pkgs/development/python-modules/pytest-services/default.nix
+++ b/pkgs/development/python-modules/pytest-services/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  memcached,
   psutil,
   pylibmc,
   pytest,
@@ -9,20 +10,20 @@
   requests,
   setuptools-scm,
   toml,
-  mysqlclient,
+  xvfb,
   zc-lockfile,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytest-services";
-  version = "2.2.2";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytest-dev";
     repo = "pytest-services";
-    tag = "v${version}";
-    hash = "sha256-kWgqb7+3/hZKUz7B3PnfxHZq6yU3JUeJ+mruqrMD/NE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6FyyotxVkGijtxt9//6iivWfdcU0xOMmbuyTlbgflgo=";
   };
 
   build-system = [
@@ -38,19 +39,22 @@ buildPythonPackage rec {
     zc-lockfile
   ];
 
+  optional-dependencies = {
+    memcached = [ pylibmc ];
+  };
+
   nativeCheckInputs = [
-    mysqlclient
-    pylibmc
+    memcached
     pytestCheckHook
-  ];
+    xvfb
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "pytest_services" ];
 
   disabledTests = [
     # Tests require binaries and additional parts
-    "test_memcached"
     "test_mysql"
-    "test_xvfb"
   ];
 
   # Tests use sockets
@@ -59,8 +63,8 @@ buildPythonPackage rec {
   meta = {
     description = "Services plugin for pytest testing framework";
     homepage = "https://github.com/pytest-dev/pytest-services";
-    changelog = "https://github.com/pytest-dev/pytest-services/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/pytest-dev/pytest-services/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5397bad75eec..8e22089f0bf7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16989,7 +16989,9 @@ self: super: with self; {
 
   pytest-server-fixtures = callPackage ../development/python-modules/pytest-server-fixtures { };
 
-  pytest-services = callPackage ../development/python-modules/pytest-services { };
+  pytest-services = callPackage ../development/python-modules/pytest-services {
+    inherit (pkgs) memcached;
+  };
 
   pytest-shared-session-scope =
     callPackage ../development/python-modules/pytest-shared-session-scope
