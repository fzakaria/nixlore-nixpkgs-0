From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python-rpm-spec: add new python module
Date: Fri, 06 Nov 2026 17:20:22 +0000
Message-ID: <584095.patch.37611f09d8f2@nixpkgs.nixlore.dev>
In-Reply-To: <584095@nixpkgs.nixlore.dev>
References: <584095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584095/commits/37611f09d8f226966cc662fb00821a3dab096b08
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for building spec-cleaner.

Assisted-by: GPT 6.1 Sol
---
 .../python-rpm-spec/default.nix               | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-rpm-spec/default.nix

diff --git a/pkgs/development/python-modules/python-rpm-spec/default.nix b/pkgs/development/python-modules/python-rpm-spec/default.nix
new file mode 100644
index 000000000000..94824525cad7
--- /dev/null
+++ b/pkgs/development/python-modules/python-rpm-spec/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-rpm-spec";
+  version = "0.18.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bkircher";
+    repo = "python-rpm-spec";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k6hVgSF/07a2WvGN9GOokFSuyx5i+5owx1xQdLSQhwI=";
+  };
+
+  build-system = [ flit-core ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pyrpm.spec" ];
+
+  meta = {
+    description = "Python library for parsing RPM spec files";
+    homepage = "https://github.com/bkircher/python-rpm-spec";
+    changelog = "https://github.com/bkircher/python-rpm-spec/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ peti ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc6e199611de..62c4495455a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17375,6 +17375,8 @@ self: super: with self; {
 
   python-roborock = callPackage ../development/python-modules/python-roborock { };
 
+  python-rpm-spec = callPackage ../development/python-modules/python-rpm-spec { };
+
   python-rtmidi = callPackage ../development/python-modules/python-rtmidi { };
 
   python-sat = callPackage ../development/python-modules/python-sat { };
