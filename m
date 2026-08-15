From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xarray: skip distributed tests on Darwin
Date: Sat, 15 Aug 2026 21:40:12 +0000
Message-ID: <553127.patch.de7ad95d1e35@nixpkgs.nixlore.dev>
In-Reply-To: <553127@nixpkgs.nixlore.dev>
References: <553127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553127/commits/de7ad95d1e358066c7a713e4305c8e97c42e822b
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xarray/tests/test_distributed.py spins up a dask.distributed scheduler
and workers that communicate over loopback TCP. The macOS build sandbox
blocks this, so every test in the file fails with
"PermissionError: [Errno 1] Operation not permitted", breaking the build
on Darwin.

These tests only started running on Darwin in commit 1fb2a0732be7
("python3Packages.xarray: collect more tests with optional-dependencies").
Before that, distributed was not a check input, so the whole file was
skipped at collection time via its top-level
pytest.importorskip("distributed"). That commit added
optional-dependencies.parallel (= [ dask ] ++ dask.optional-dependencies.complete,
which pulls in distributed) to nativeCheckInputs, so the file is now
collected and executed.

Ignore the file on Darwin only, keeping full coverage on Linux where
Hydra builds this package (mirroring how the distributed package itself
sets doCheck = false).

Assisted-by: Anthropic Opus 4.8 in Kiro CLI 2.18.1
---
 pkgs/development/python-modules/xarray/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index 0c20185fabe1..bc4824f45e64 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -126,6 +127,13 @@ buildPythonPackage (finalAttrs: {
     "not szip"
   ];
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # These tests spin up a dask.distributed scheduler and workers that
+    # communicate over loopback TCP, which the Darwin build sandbox blocks
+    # (PermissionError: [Errno 1] Operation not permitted).
+    "xarray/tests/test_distributed.py"
+  ];
+
   pythonImportsCheck = [ "xarray" ];
 
   meta = {
