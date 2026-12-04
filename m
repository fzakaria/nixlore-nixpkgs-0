From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torchrl: disable flaky tests
Date: Fri, 04 Dec 2026 07:17:50 +0000
Message-ID: <597376.patch.8c5c7da8247e@nixpkgs.nixlore.dev>
In-Reply-To: <597376@nixpkgs.nixlore.dev>
References: <597376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597376/commits/8c5c7da8247e957df1a3f13cadd90cb461fa9098
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/torchrl/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
index db51936c9184..e8e0b1d594f8 100644
--- a/pkgs/development/python-modules/torchrl/default.nix
+++ b/pkgs/development/python-modules/torchrl/default.nix
@@ -355,6 +355,12 @@ buildPythonPackage (finalAttrs: {
     # (in other words, a sandbox issue)
     "test/services/test_python_executor_service.py::TestPythonExecutorService::test_service_execution"
 
+    # Flaky: ray.exceptions.OutOfMemoryError: worker(s) were killed due to the node running low
+    # on memory (depends on the load of the build machine)
+    "test/services/test_python_executor_service.py::TestPythonExecutorService::test_multiple_executions"
+    "test/test_inference_server.py::TestRayTransport"
+    "test/test_loggers.py::TestRayLogger::test_csv_logger_returns_ray_logger"
+
     # Very slow, timing out under load
     "test/test_distributed.py::TestSyncCollector"
 
