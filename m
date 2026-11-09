From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.swh-journal: 2.0.0 -> 3.0.0
Date: Mon, 09 Nov 2026 21:27:11 +0000
Message-ID: <585705.patch.904f6691061c@nixpkgs.nixlore.dev>
In-Reply-To: <585705@nixpkgs.nixlore.dev>
References: <585705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585705/commits/904f6691061c0a5d704fe8d09e343d1a93611478
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swh-journal/default.nix    | 27 ++++++++++++++-----
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/swh-journal/default.nix b/pkgs/development/python-modules/swh-journal/default.nix
index 8db3234f03d7..6f0a2b21c8d9 100644
--- a/pkgs/development/python-modules/swh-journal/default.nix
+++ b/pkgs/development/python-modules/swh-journal/default.nix
@@ -3,19 +3,27 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitLab,
-  setuptools,
-  setuptools-scm,
+
+  # Build system
+  hatchling,
+  hatch-requirements-txt,
+  hatch-vcs,
+
+  # Dependencies
   confluent-kafka,
   msgpack,
+  redis,
   swh-core,
   swh-model,
+
+  # Tests
   pytestCheckHook,
   pytest-mock,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-journal";
-  version = "2.0.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -24,17 +32,19 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-journal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ycTB7hSjTerJOd+nEv8HbM82vPAO8P1+xooy0oN4eHw=";
+    hash = "sha256-SvI4WjheNqS2mphx9UY5i0nuempKc5iLF69XuEZ2yv8=";
   };
 
   build-system = [
-    setuptools
-    setuptools-scm
+    hatchling
+    hatch-requirements-txt
+    hatch-vcs
   ];
 
   dependencies = [
     confluent-kafka
     msgpack
+    redis
     swh-core
     swh-model
   ];
@@ -46,6 +56,11 @@ buildPythonPackage (finalAttrs: {
     pytest-mock
   ];
 
+  disabledTests = [
+    # Flaky - Working locally, not on the GH CI
+    "test_client_with_deserializer"
+  ];
+
   disabledTestPaths = [
     # AssertionError: assert {'author': {'email': b'', 'fullname': b'foo', 'name': b'foo'}, 'date': {'offset_bytes': b'+0200', 'timestamp': {'micro...': 1234567890}}, 'id': b'\x80Y\xdcN\x17\xfc\xd0\xe5\x1c\xa3\xbc\xd6\xb8\x0fEw\xd2\x81\xfd\x08', 'message': b'foo', ...} is None
     "swh/journal/tests/test_kafka_writer.py"
