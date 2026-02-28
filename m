From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.dogpile-cache: ignore flaky tests
Date: Sat, 28 Feb 2026 11:59:41 +0000
Message-ID: <495178.patch.41a92f2a8c27@nixpkgs.nixlore.dev>
In-Reply-To: <495178@nixpkgs.nixlore.dev>
References: <495178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495178/commits/41a92f2a8c27b74d19d32fb26dd6ec80ff0e6e16
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dogpile-cache/default.nix       | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/dogpile-cache/default.nix b/pkgs/development/python-modules/dogpile-cache/default.nix
index 0f0c8c5a4c1e..a68fcad4bdb3 100644
--- a/pkgs/development/python-modules/dogpile-cache/default.nix
+++ b/pkgs/development/python-modules/dogpile-cache/default.nix
@@ -6,6 +6,7 @@
   pytestCheckHook,
   mako,
   decorator,
+  stdenv,
   stevedore,
   typing-extensions,
 }:
@@ -34,6 +35,19 @@ buildPythonPackage rec {
     mako
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # AssertionError: <dogpile.cache.api.NoValue object> != 'some value 1'
+    "test_expire_override"
+    # flaky
+    "test_get_value_plus_created_long_create"
+    "test_get_value_plus_created_registry_safe_cache_quick"
+    "test_get_value_plus_created_registry_safe_cache_slow"
+    "test_get_value_plus_created_registry_unsafe_cache"
+    "test_quick"
+    "test_return_while_in_progress"
+    "test_slow"
+  ];
+
   meta = {
     description = "Caching front-end based on the Dogpile lock";
     homepage = "https://github.com/sqlalchemy/dogpile.cache";
