From: "Dennis Bogers" <dennis@bogers.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.strsimpy: init at 0.2.1
Date: Fri, 31 Jul 2026 01:10:28 +0000
Message-ID: <547607.patch.568ea2997a5a@nixpkgs.nixlore.dev>
In-Reply-To: <547607@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607/commits/568ea2997a5ae873eda8164cb2029a1e7477bf10
X-GitHub-Login: DenzoNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5)
---
 .../python-modules/strsimpy/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/strsimpy/default.nix

diff --git a/pkgs/development/python-modules/strsimpy/default.nix b/pkgs/development/python-modules/strsimpy/default.nix
new file mode 100644
index 000000000000..2e4f06ccb44e
--- /dev/null
+++ b/pkgs/development/python-modules/strsimpy/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "strsimpy";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-CELrV/evhsiCpZobyHIewlgKJn5WP9BQPO0pcgQDcsk=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # uses unittest assertion aliases removed in python 3.12
+  disabledTests = [ "testSIFT4" ];
+
+  pythonImportsCheck = [ "strsimpy" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "String similarity and distance measures library";
+    homepage = "https://github.com/luozhouyang/python-string-similarity";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ denzonl ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 987757f1a8cd..a1600b788f09 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19677,6 +19677,8 @@ self: super: with self; {
 
   strpdatetime = callPackage ../development/python-modules/strpdatetime { };
 
+  strsimpy = callPackage ../development/python-modules/strsimpy { };
+
   structlog = callPackage ../development/python-modules/structlog { };
 
   stubserver = callPackage ../development/python-modules/stubserver { };
