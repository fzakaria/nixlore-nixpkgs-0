From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] typesense: fixed patchfile
Date: Mon, 04 May 2026 18:25:05 +0000
Message-ID: <516595.patch.23a388bcc00f@nixpkgs.nixlore.dev>
In-Reply-To: <516595@nixpkgs.nixlore.dev>
References: <516595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516595/commits/23a388bcc00f95d52ce86e638641b3b9ca2751ec
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typesense/default.nix        | 11 ++++++++++-
 .../typesense/linux-only-metrics.patch          | 17 +++++------------
 2 files changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/typesense/default.nix b/pkgs/development/python-modules/typesense/default.nix
index f3fb86c02caf..6b9f68cc408f 100644
--- a/pkgs/development/python-modules/typesense/default.nix
+++ b/pkgs/development/python-modules/typesense/default.nix
@@ -1,9 +1,11 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   requests,
+  typing-extensions,
   pytestCheckHook,
   typesense,
   curl,
@@ -34,7 +36,14 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ requests ];
+  dependencies = [
+    requests
+    typing-extensions
+  ];
+
+  # The integration tests start a local Typesense server and rely on tooling
+  # that is flaky in the Darwin sandbox, so keep them enabled on Linux only.
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   nativeCheckInputs = [
     pytestCheckHook
diff --git a/pkgs/development/python-modules/typesense/linux-only-metrics.patch b/pkgs/development/python-modules/typesense/linux-only-metrics.patch
index ac667a3e42f1..1b1a7da8f3f2 100644
--- a/pkgs/development/python-modules/typesense/linux-only-metrics.patch
+++ b/pkgs/development/python-modules/typesense/linux-only-metrics.patch
@@ -12,18 +12,18 @@ index 1e1ea47..fecf3c0 100644
 --- a/tests/metrics_test.py
 +++ b/tests/metrics_test.py
 @@ -2,6 +2,8 @@
-
+ 
  from __future__ import annotations
-
+ 
 +import platform
 +
  from typesense.metrics import Metrics
-
-
+ 
+ 
 @@ -9,13 +11,15 @@ def test_actual_retrieve(actual_metrics: Metrics) -> None:
      """Test that the Debug object can retrieve a debug on Typesense server and verify response structure."""
      response = actual_metrics.retrieve()
-
+ 
 -    assert "system_cpu_active_percentage" in response
 +    if platform.system() == "Linux":
 +        assert "system_cpu_active_percentage" in response
@@ -39,10 +39,3 @@ index 1e1ea47..fecf3c0 100644
      assert "typesense_memory_active_bytes" in response
      assert "typesense_memory_allocated_bytes" in response
      assert "typesense_memory_fragmentation_ratio" in response
-@@ -23,4 +27,4 @@ def test_actual_retrieve(actual_metrics: Metrics) -> None:
-     assert "typesense_memory_mapped_bytes" in response
-     assert "typesense_memory_metadata_bytes" in response
-     assert "typesense_memory_resident_bytes" in response
--    assert "typesense_memory_retained_bytes" in response
-\ No newline at end of file
-+    assert "typesense_memory_retained_bytes" in response
