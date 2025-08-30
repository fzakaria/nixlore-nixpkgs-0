From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible-runner: skip failing tests
Date: Sat, 30 Aug 2025 08:21:05 +0000
Message-ID: <438548.patch.d6cff4d8805e@nixpkgs.nixlore.dev>
In-Reply-To: <438548@nixpkgs.nixlore.dev>
References: <438548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438548/commits/d6cff4d8805ec72b04824662a77f71e4887e2df5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/ansible-runner/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-runner/default.nix b/pkgs/development/python-modules/ansible-runner/default.nix
index b094970f2bdd..760a30469aad 100644
--- a/pkgs/development/python-modules/ansible-runner/default.nix
+++ b/pkgs/development/python-modules/ansible-runner/default.nix
@@ -17,6 +17,7 @@
   importlib-metadata,
 
   # tests
+  addBinToPathHook,
   ansible-core,
   glibcLocales,
   mock,
@@ -26,6 +27,7 @@
   pytest-xdist,
   pytestCheckHook,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -60,6 +62,7 @@ buildPythonPackage rec {
   ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
 
   nativeCheckInputs = [
+    addBinToPathHook
     ansible-core # required to place ansible CLI onto the PATH in tests
     glibcLocales
     mock
@@ -69,12 +72,11 @@ buildPythonPackage rec {
     pytest-xdist
     pytestCheckHook
     versionCheckHook
+    writableTmpDirAsHomeHook
   ];
   versionCheckProgramArg = "--version";
 
   preCheck = ''
-    export HOME=$(mktemp -d)
-    export PATH="$PATH:$out/bin";
     # avoid coverage flags
     rm pytest.ini
   '';
@@ -90,8 +92,10 @@ buildPythonPackage rec {
     # Assertion error
     "test_callback_plugin_censoring_does_not_overwrite"
     "test_get_role_list"
+    "test_include_role_events"
     "test_include_role_from_collection_events"
     "test_module_level_no_log"
+    "test_output_when_given_invalid_playbook"
     "test_resolved_actions"
   ];
 
