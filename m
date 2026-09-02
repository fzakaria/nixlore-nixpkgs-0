From: "Mish Ushakov" <10400064+mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python3Packages.connectrpc: init at 0.11.1
Date: Wed, 02 Sep 2026 23:15:45 +0000
Message-ID: <559318.patch.be1591fcd6cc@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/be1591fcd6ccab22e0d3d0d9aeeb200410211c1a
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Connect RPC runtime for Python, required by the E2B Python SDK.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../python-modules/connectrpc/default.nix     | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/connectrpc/default.nix

diff --git a/pkgs/development/python-modules/connectrpc/default.nix b/pkgs/development/python-modules/connectrpc/default.nix
new file mode 100644
index 000000000000..48b39ddc61c9
--- /dev/null
+++ b/pkgs/development/python-modules/connectrpc/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  uv-build,
+
+  # dependencies
+  protobuf-py,
+  pyqwest,
+
+  # tests
+  asgiref,
+  brotli,
+  protobuf,
+  pytest-asyncio,
+  pytest-timeout,
+  pytestCheckHook,
+  zstandard,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "connectrpc";
+  version = "0.11.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "connectrpc";
+    repo = "connect-py";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Z0ltm1HZH2hFhKiAMaaoz9EVqzbxASLZ6wRpQx9XU0Q=";
+  };
+
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    # Upstream pins protobuf-py to this exact version; bump the two together.
+    protobuf-py
+    pyqwest
+  ];
+
+  # The top-level module only re-exports __version__, so import the submodules
+  # that actually pull in pyqwest and protobuf.
+  pythonImportsCheck = [
+    "connectrpc.client"
+    "connectrpc.server"
+  ];
+
+  nativeCheckInputs = [
+    asgiref
+    brotli
+    # connectrpc.compat bridges to google's protobuf runtime.
+    protobuf
+    pytest-asyncio
+    pytest-timeout
+    pytestCheckHook
+    zstandard
+  ];
+
+  disabledTestPaths = [
+    # Drives the example Flask app from the unpublished `example` workspace member.
+    "test/test_example.py"
+    # Needs `pyvoy`, which is not packaged in nixpkgs.
+    "test/test_grpc.py"
+  ];
+
+  meta = {
+    description = "Server and client runtime library for Connect RPC";
+    homepage = "https://github.com/connectrpc/connect-py";
+    changelog = "https://github.com/connectrpc/connect-py/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mishushakov ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae7a1e50efe0..1f64756574ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3593,6 +3593,8 @@ self: super: with self; {
 
   connection-pool = callPackage ../development/python-modules/connection-pool { };
 
+  connectrpc = callPackage ../development/python-modules/connectrpc { };
+
   connexion = callPackage ../development/python-modules/connexion { };
 
   connio = callPackage ../development/python-modules/connio { };
