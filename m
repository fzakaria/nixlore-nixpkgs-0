From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {scad-format,python3Packages.scad-format}: init at 1.0.1
Date: Fri, 11 Dec 2026 05:51:15 +0000
Message-ID: <600640.patch.ffb6956ae2e5@nixpkgs.nixlore.dev>
In-Reply-To: <600640@nixpkgs.nixlore.dev>
References: <600640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600640/commits/ffb6956ae2e5f4e59838836874073e50557d7cda
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a nearly unmodified `nix-init` invocation.
---
 pkgs/by-name/sc/scad-format/package.nix       |  7 +++
 .../python-modules/scad-format/default.nix    | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/sc/scad-format/package.nix
 create mode 100644 pkgs/development/python-modules/scad-format/default.nix

diff --git a/pkgs/by-name/sc/scad-format/package.nix b/pkgs/by-name/sc/scad-format/package.nix
new file mode 100644
index 000000000000..706ac13a77dd
--- /dev/null
+++ b/pkgs/by-name/sc/scad-format/package.nix
@@ -0,0 +1,7 @@
+{ python3Packages }:
+
+(python3Packages.toPythonApplication python3Packages.scad-format).overrideAttrs (oldAttrs: {
+  meta = oldAttrs.meta // {
+    mainProgram = "scad-format";
+  };
+})
diff --git a/pkgs/development/python-modules/scad-format/default.nix b/pkgs/development/python-modules/scad-format/default.nix
new file mode 100644
index 000000000000..40e8fb752f5d
--- /dev/null
+++ b/pkgs/development/python-modules/scad-format/default.nix
@@ -0,0 +1,44 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  pytestCheckHook,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "scad-format";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ashleyharris-maptek-com-au";
+    repo = "scad-format";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AKcIU1IqTjff0MlaOCfLpmnwiogCn7BfL3IXDUot4vo=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "scad_format"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Code formatter for OpenSCAD files, similar to clang-format";
+    homepage = "https://github.com/ashleyharris-maptek-com-au/scad-format";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jfly ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b0efae879445..53d94a392d31 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19058,6 +19058,8 @@ self: super: with self; {
 
   sbom4files = callPackage ../development/python-modules/sbom4files { };
 
+  scad-format = callPackage ../development/python-modules/scad-format { };
+
   scalar-fastapi = callPackage ../development/python-modules/scalar-fastapi { };
 
   scalecodec = callPackage ../development/python-modules/scalecodec { };
