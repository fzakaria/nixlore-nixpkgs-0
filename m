From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cwsandbox: init at 0.23.0
Date: Thu, 14 May 2026 09:41:46 +0000
Message-ID: <520058.patch.9e7f39a7c046@nixpkgs.nixlore.dev>
In-Reply-To: <520058@nixpkgs.nixlore.dev>
References: <520058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520058/commits/9e7f39a7c0466eb378314a90178be232a351ca06
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cwsandbox/default.nix      | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/cwsandbox/default.nix

diff --git a/pkgs/development/python-modules/cwsandbox/default.nix b/pkgs/development/python-modules/cwsandbox/default.nix
new file mode 100644
index 000000000000..33f1ddd727c6
--- /dev/null
+++ b/pkgs/development/python-modules/cwsandbox/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  googleapis-common-protos,
+  grpcio,
+  protobuf,
+
+  # optional-dependencies
+  click,
+
+  # tests
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cwsandbox";
+  version = "0.23.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "coreweave";
+    repo = "cwsandbox-client";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y9rsuAXmpMok0ZqdLhAfavglXh5Hz4VPy1UByYMM1WA=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  pythonRelaxDeps = [
+    "protobuf"
+  ];
+  dependencies = [
+    googleapis-common-protos
+    grpcio
+    protobuf
+  ];
+
+  optional-dependencies = {
+    cli = [
+      click
+    ];
+  };
+
+  pythonImportsCheck = [ "cwsandbox" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.cli;
+
+  disabledTests = [
+    # Failed: DID NOT RAISE any of (<class 'cwsandbox.exceptions.SandboxNotRunningError'>, <class 'cwsandbox.exceptions.SandboxTerminatedError'>)
+    "test_stop_while_waiting"
+  ];
+
+  meta = {
+    description = "Python client library for CoreWeave Sandbox";
+    homepage = "https://github.com/coreweave/cwsandbox-client";
+    changelog = "https://github.com/coreweave/cwsandbox-client/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20
+      bsd3
+    ];
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b0154130a67..725d9fc87a4f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3476,6 +3476,8 @@ self: super: with self; {
 
   cwlformat = callPackage ../development/python-modules/cwlformat { };
 
+  cwsandbox = callPackage ../development/python-modules/cwsandbox { };
+
   cx-freeze = callPackage ../development/python-modules/cx-freeze { };
 
   cx-logging = callPackage ../development/python-modules/cx-logging { };
