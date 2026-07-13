From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dogpile-cache: update disabled tests for darwin
Date: Mon, 13 Jul 2026 16:18:14 +0000
Message-ID: <541520.patch.955995bbdc09@nixpkgs.nixlore.dev>
In-Reply-To: <541520@nixpkgs.nixlore.dev>
References: <541520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541520/commits/955995bbdc09229be959e6a80e859837a6882c38
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dogpile-cache/default.nix  | 22 +++----------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/dogpile-cache/default.nix b/pkgs/development/python-modules/dogpile-cache/default.nix
index ebea5ee74068..42bfe3fae843 100644
--- a/pkgs/development/python-modules/dogpile-cache/default.nix
+++ b/pkgs/development/python-modules/dogpile-cache/default.nix
@@ -7,9 +7,7 @@
   pytestCheckHook,
   mako,
   decorator,
-  stdenv,
   stevedore,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -28,7 +26,6 @@ buildPythonPackage rec {
   dependencies = [
     decorator
     stevedore
-    typing-extensions
   ];
 
   nativeCheckInputs = [
@@ -37,24 +34,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isLinux [
+  disabledTestPaths = [
     # flaky
     "tests/cache/test_dbm_backend.py"
-  ];
-
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # AssertionError: <dogpile.cache.api.NoValue object> != 'some value 1'
-    "test_expire_override"
-    # flaky
-    "test_get_value_plus_created_long_create"
-    "test_get_value_plus_created_registry_safe_cache_quick"
-    "test_get_value_plus_created_registry_safe_cache_slow"
-    "test_get_value_plus_created_registry_unsafe_cache"
-    "test_quick"
-    "test_region_set_get_value"
-    "test_region_set_multiple_values"
-    "test_return_while_in_progress"
-    "test_slow"
+    # timing sensitive
+    "tests/test_lock.py::ConcurrencyTest"
   ];
 
   meta = {
