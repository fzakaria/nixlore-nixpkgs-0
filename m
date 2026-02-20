From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ibind: init at 0.1.22
Date: Fri, 20 Feb 2026 20:38:50 +0000
Message-ID: <492576.patch.017e3f6b38ca@nixpkgs.nixlore.dev>
In-Reply-To: <492576@nixpkgs.nixlore.dev>
References: <492576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492576/commits/017e3f6b38cac5b7064ef52e69c9bdbd8a1d7f25
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ibind/default.nix          | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/ibind/default.nix

diff --git a/pkgs/development/python-modules/ibind/default.nix b/pkgs/development/python-modules/ibind/default.nix
new file mode 100644
index 000000000000..89335e88f39c
--- /dev/null
+++ b/pkgs/development/python-modules/ibind/default.nix
@@ -0,0 +1,71 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+
+  pycryptodome,
+  requests,
+  urllib3,
+  websocket-client,
+
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ibind";
+  version = "0.1.22";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Voyz";
+    repo = "ibind";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hFjxkAEbhbcwseI7XwrEBtq5kzGj6XRBw3mqcxar9r0=";
+  };
+
+  postUnpack = ''
+    rm -r "$sourceRoot/dist"
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pycryptodome
+    requests
+    urllib3
+    websocket-client
+  ];
+
+  pythonRelaxDeps = [
+    "requests"
+    "websocket-client"
+  ];
+
+  preCheck = ''
+    # The file format is just wrong(?)
+    # NOTE: already fixed upstream, remove when not needed anymore
+    substituteInPlace "pytest.ini" \
+      --replace-fail '[tool:pytest]' '[pytest]'
+  '';
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # On macOS the timeout seems to be less precise than the testcase expects
+    "test/unit/support/test_py_utils_u.py::TestWaitUntilU::test_wait_until_timeout"
+  ];
+
+  pythonImportsCheck = [ "ibind" ];
+
+  meta = {
+    changelog = "https://github.com/Voyz/ibind/releases/tag/${finalAttrs.src.tag}";
+    description = "REST and WebSocket client library for Interactive Brokers Client Portal Web API";
+    homepage = "https://github.com/Voyz/ibind";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kirelagin ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d2845e4f82c2..962164fcce3b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7304,6 +7304,8 @@ self: super: with self; {
 
   ibeacon-ble = callPackage ../development/python-modules/ibeacon-ble { };
 
+  ibind = callPackage ../development/python-modules/ibind { };
+
   ibis = callPackage ../development/python-modules/ibis { };
 
   ibis-framework = callPackage ../development/python-modules/ibis-framework { };
