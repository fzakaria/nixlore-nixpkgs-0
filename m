From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.udsoncan: init at 1.25.2
Date: Fri, 20 Feb 2026 12:48:14 +0000
Message-ID: <492450.patch.2827062e57e0@nixpkgs.nixlore.dev>
In-Reply-To: <492450@nixpkgs.nixlore.dev>
References: <492450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492450/commits/2827062e57e0ad07f732070cd3ea347bc5ed9b19
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/udsoncan/default.nix       | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/udsoncan/default.nix

diff --git a/pkgs/development/python-modules/udsoncan/default.nix b/pkgs/development/python-modules/udsoncan/default.nix
new file mode 100644
index 000000000000..244f08aa8d3f
--- /dev/null
+++ b/pkgs/development/python-modules/udsoncan/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "udsoncan";
+  version = "1.25.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pylessard";
+    repo = "python-udsoncan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-71l4bWuFJEUeNGbNylhQg57mTE2oeuhlwBNVPNNrnIQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # PytestUnhandledThreadExceptionWarning: Exception in thread Thread-853
+    "test/client"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [ "udsoncan" ];
+
+  meta = {
+    description = "Implementation of the Unified Diagnostic Services (UDS) protocol defined by ISO-14229";
+    homepage = "https://udsoncan.readthedocs.io/en/v${finalAttrs.version}/";
+    changelog = "https://github.com/pylessard/python-udsoncan/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      mana-byte
+      RossSmyth
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e77a8185f943..ee088d7fca86 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20031,6 +20031,8 @@ self: super: with self; {
 
   udatetime = callPackage ../development/python-modules/udatetime { };
 
+  udsoncan = callPackage ../development/python-modules/udsoncan { };
+
   ueagle = callPackage ../development/python-modules/ueagle { };
 
   ueberzug = callPackage ../development/python-modules/ueberzug {
