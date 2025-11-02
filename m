From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] pyannoteai-sdk: init at 0.3.0
Date: Sun, 02 Nov 2025 15:28:50 +0000
Message-ID: <457825.patch.623681433358@nixpkgs.nixlore.dev>
In-Reply-To: <457825@nixpkgs.nixlore.dev>
References: <457825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457825/commits/62368143335867732758547e6a917acf31e31c30
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyannoteai-sdk/default.nix | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyannoteai-sdk/default.nix

diff --git a/pkgs/development/python-modules/pyannoteai-sdk/default.nix b/pkgs/development/python-modules/pyannoteai-sdk/default.nix
new file mode 100644
index 000000000000..129e5c212f76
--- /dev/null
+++ b/pkgs/development/python-modules/pyannoteai-sdk/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  hatch-vcs,
+  hatchling,
+
+  # dependencies
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "pyannoteai-sdk";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "pyannoteai_sdk";
+    inherit version;
+    hash = "sha256-QOA1ABzi3rNR/aDFNXxZhNzBrYL+JEexpi1fTOZYCa0=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    requests
+  ];
+
+  pythonImportsCheck = [ "pyannoteai.sdk" ];
+
+  # No tests (at least in the Pypi archive)
+  doCheck = false;
+
+  meta = {
+    description = "Official pyannoteAI Python SDK";
+    homepage = "https://pypi.org/project/pyannoteai-sdk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ab0840b733e0..ac9daea64bee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12665,6 +12665,8 @@ self: super: with self; {
 
   pyannote-pipeline = callPackage ../development/python-modules/pyannote-pipeline { };
 
+  pyannoteai-sdk = callPackage ../development/python-modules/pyannoteai-sdk { };
+
   pyaprilaire = callPackage ../development/python-modules/pyaprilaire { };
 
   pyarlo = callPackage ../development/python-modules/pyarlo { };
