From: "Vai Srivastava" <vaisriv@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.signalrcore: init at 1.0.2
Date: Wed, 08 Apr 2026 00:09:42 +0000
Message-ID: <507764.patch.29100ff7b1e8@nixpkgs.nixlore.dev>
In-Reply-To: <507764@nixpkgs.nixlore.dev>
References: <507764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507764/commits/29100ff7b1e822d198d8577a144d505306c79d61
X-GitHub-Login: vaisriv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/signalrcore/default.nix    | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/signalrcore/default.nix

diff --git a/pkgs/development/python-modules/signalrcore/default.nix b/pkgs/development/python-modules/signalrcore/default.nix
new file mode 100644
index 000000000000..072b3f785e43
--- /dev/null
+++ b/pkgs/development/python-modules/signalrcore/default.nix
@@ -0,0 +1,77 @@
+{
+  # lib & utils
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  pytestCheckHook,
+
+  # build
+  setuptools,
+
+  # deps
+  msgpack,
+
+  # test deps
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "signalrcore";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mandrewcito";
+    repo = "signalrcore";
+    tag = version;
+    hash = "sha256-BLbD6IYo4YN1bvB33MIfHUVPEIm1DND5oh/k07e4odI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ msgpack ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests
+  ];
+
+  disabledTests = [
+    # requires network access
+    "test_check_azure_url"
+    "test_send"
+    "test_build"
+    "test_skip_negotiation"
+    "test_unsubscribe"
+    "test_enable_trace"
+    "test_enable_trace_messagepack"
+  ];
+
+  disabledTestPaths = [
+    # requires network access
+    "test/integration/builder/certificates_test.py"
+    "test/integration/connection_state_test.py"
+    "test/integration/open_close_test.py"
+    "test/integration/reconnection/*"
+    "test/integration/send/*"
+    "test/integration/streamming/*"
+    "test/integration/trace_test.py"
+    "test/integration/transport_test.py"
+  ];
+
+  pythonImportsCheck = [ "signalrcore" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "signalrcore";
+
+    description = "A complete Python client for ASP.NET Core SignalR — supporting all transports, encodings, authentication, and reconnection strategies.";
+    homepage = "https://mandrewcito.github.io/signalrcore";
+    changelog = "https://github.com/mandrewcito/signalrcore/releases/tag/${version}";
+    license = lib.licenses.mit;
+
+    maintainers = with lib.maintainers; [ vaisriv ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71574797509c..6544b79e9ae9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17636,6 +17636,8 @@ self: super: with self; {
 
   sievelib = callPackage ../development/python-modules/sievelib { };
 
+  signalrcore = callPackage ../development/python-modules/signalrcore { };
+
   signalslot = callPackage ../development/python-modules/signalslot { };
 
   signedjson = callPackage ../development/python-modules/signedjson { };
