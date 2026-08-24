From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.expiring-dict: disable flaky tests on Darwin
Date: Mon, 24 Aug 2026 16:02:27 +0000
Message-ID: <556118.patch.e90d82447eb9@nixpkgs.nixlore.dev>
In-Reply-To: <556118@nixpkgs.nixlore.dev>
References: <556118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556118/commits/e90d82447eb997c2c978f6f83a8bc967605a3528
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-5)
---
 .../python-modules/expiring-dict/default.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/expiring-dict/default.nix b/pkgs/development/python-modules/expiring-dict/default.nix
index 5da8b3aff24f..4e12f819729d 100644
--- a/pkgs/development/python-modules/expiring-dict/default.nix
+++ b/pkgs/development/python-modules/expiring-dict/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   setuptools,
@@ -26,6 +27,15 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Flaky real-time assertions: https://github.com/dparker2/py-expiring-dict/issues/5
+    "test_class_ttl"
+    "test_set_ttl"
+    "test_class_ttl_twice"
+    "test_class_reset_ttl_with_reinsert"
+    "test_class_ttl_reinsert_after_delete"
+  ];
+
   meta = {
     description = "Python dict with TTL support for auto-expiring caches";
     homepage = "https://github.com/dparker2/py-expiring-dict";
