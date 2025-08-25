From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cachier: unbreak
Date: Mon, 25 Aug 2025 19:14:39 +0000
Message-ID: <436852.patch.1e11e207ce1c@nixpkgs.nixlore.dev>
In-Reply-To: <436852@nixpkgs.nixlore.dev>
References: <436852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436852/commits/1e11e207ce1c7e5d4cfe4c95cb16b609c6d6deb2
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cachier/default.nix          | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/python-modules/cachier/default.nix b/pkgs/development/python-modules/cachier/default.nix
index 60f46103311d..2c93fcc2d1d8 100644
--- a/pkgs/development/python-modules/cachier/default.nix
+++ b/pkgs/development/python-modules/cachier/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
@@ -9,6 +10,7 @@
   portalocker,
   pytestCheckHook,
   pytest-cov-stub,
+  sqlalchemy,
   pymongo,
   dnspython,
   pymongo-inmemory,
@@ -46,6 +48,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
+    sqlalchemy
     pymongo
     dnspython
     pymongo-inmemory
@@ -67,9 +70,23 @@ buildPythonPackage rec {
     # don't test formatting
     "test_flake8"
 
+    # slow, spawns 800+ threads
+    "test_inotify_instance_limit_reached"
+
     # timing sensitive
     "test_being_calc_next_time"
     "test_pickle_being_calculated"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # sensitive to host file system
+    # Unhandled exception in FSEventsEmitter -  RuntimeError: Cannot add watch - it is already scheduled
+    "test_bad_cache_file"
+    "test_delete_cache_file"
+  ];
+
+  disabledTestPaths = [
+    # Keeps breaking due to concurrent access or failing to close the db between tests.
+    "tests/test_sql_core.py"
   ];
 
   preBuild = ''
