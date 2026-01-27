From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.onlinepayments-sdk-python3: init at 4.23.0
Date: Tue, 27 Jan 2026 22:07:45 +0000
Message-ID: <484534.patch.096e3c01ff10@nixpkgs.nixlore.dev>
In-Reply-To: <484534@nixpkgs.nixlore.dev>
References: <484534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484534/commits/096e3c01ff10b55aef8844890d6e2ead276c6827
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency for pretix-worldlinedirect plugin.
---
 .../onlinepayments-sdk-python3/default.nix    | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/onlinepayments-sdk-python3/default.nix

diff --git a/pkgs/development/python-modules/onlinepayments-sdk-python3/default.nix b/pkgs/development/python-modules/onlinepayments-sdk-python3/default.nix
new file mode 100644
index 000000000000..b49d51be5f1d
--- /dev/null
+++ b/pkgs/development/python-modules/onlinepayments-sdk-python3/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  requests-toolbelt,
+  mockito,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "onlinepayments-sdk-python3";
+  version = "4.23.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "wl-online-payments-direct";
+    repo = "sdk-python3";
+    rev = finalAttrs.version;
+    hash = "sha256-IX9kiM5ZtX4uzW+D+Bbt8535CqMtdTtv0mpDo5Swstg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    requests-toolbelt
+  ];
+
+  nativeCheckInputs = [
+    mockito
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # requires api key
+    "tests/integration"
+  ];
+
+  disabledTests = [
+    # missing fixtures
+    "testConnection_request"
+    "testConnection_response"
+  ];
+
+  pythonImportsCheck = [
+    "onlinepayments"
+  ];
+
+  meta = {
+    description = "SDK to communicate with the Online Payments platform using the Online Payments Server API";
+    homepage = "https://github.com/wl-online-payments-direct/sdk-python3";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74cebea2c223..517dd065950c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11247,6 +11247,10 @@ self: super: with self; {
     callPackage ../development/python-modules/online-judge-verify-helper
       { };
 
+  onlinepayments-sdk-python3 =
+    callPackage ../development/python-modules/onlinepayments-sdk-python3
+      { };
+
   onlykey-solo-python = callPackage ../development/python-modules/onlykey-solo-python { };
 
   onnx = callPackage ../development/python-modules/onnx {
