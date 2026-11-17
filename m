From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.sphobjinv: init at 2.4
Date: Tue, 17 Nov 2026 16:59:03 +0000
Message-ID: <589580.patch.2cfdda31ca36@nixpkgs.nixlore.dev>
In-Reply-To: <589580@nixpkgs.nixlore.dev>
References: <589580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589580/commits/2cfdda31ca36c8f92bb1a3489e414b2ac6f8af8d
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency of quartodoc.

https://github.com/bskinn/sphobjinv/blob/main/CHANGELOG.md

Assisted-by: Freebuff (Muse Spark 1.3)
---
 .../python-modules/sphobjinv/default.nix      | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphobjinv/default.nix

diff --git a/pkgs/development/python-modules/sphobjinv/default.nix b/pkgs/development/python-modules/sphobjinv/default.nix
new file mode 100644
index 000000000000..4c4cde155da2
--- /dev/null
+++ b/pkgs/development/python-modules/sphobjinv/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  attrs,
+  buildPythonPackage,
+  certifi,
+  dictdiffer,
+  fetchPypi,
+  jsonschema,
+  pytest-check,
+  pytest-retry,
+  pytest-timeout,
+  pythonOlder,
+  setuptools,
+  sphinx,
+  stdio-mgr,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sphobjinv";
+  version = "2.4";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-RNV+fofhfYx7BTyFPcw2+Ay/fR/BUtV2NP17yuOMpIo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    attrs
+    certifi
+    jsonschema
+  ];
+
+  # Network-dependent tests self-skip without the --nonloc flag.
+  nativeCheckInputs = [
+    pytestCheckHook
+    dictdiffer
+    pytest-check
+    pytest-retry
+    pytest-timeout
+    sphinx
+    stdio-mgr
+  ];
+
+  # The CLI tests invoke the installed console scripts, which are not on
+  # PATH when tests run.
+  preCheck = ''
+    export PATH="$out/bin:$PATH"
+  '';
+
+  pythonImportsCheck = [ "sphobjinv" ];
+
+  meta = {
+    description = "Sphinx objects.inv Inspection/Manipulation Tool";
+    homepage = "https://github.com/bskinn/sphobjinv";
+    changelog = "https://github.com/bskinn/sphobjinv/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ b-rodrigues ];
+    mainProgram = "sphobjinv";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 33329ebd627b..e613cb4aa0aa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20072,6 +20072,8 @@ self: super: with self; {
 
   sphinxfeed-lsaffre = callPackage ../development/python-modules/sphinxfeed-lsaffre { };
 
+  sphobjinv = callPackage ../development/python-modules/sphobjinv { };
+
   spidev = callPackage ../development/python-modules/spidev { };
 
   spinev-ble = callPackage ../development/python-modules/spinev-ble { };
