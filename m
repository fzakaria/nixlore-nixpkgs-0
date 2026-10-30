From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.better-optimize: init at 0.5.1
Date: Fri, 30 Oct 2026 10:09:46 +0000
Message-ID: <580906.patch.ba9dbcf4d735@nixpkgs.nixlore.dev>
In-Reply-To: <580906@nixpkgs.nixlore.dev>
References: <580906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580906/commits/ba9dbcf4d7355af3d09fe8d6eda4550a9c31d8f1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../better-optimize/default.nix               | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/better-optimize/default.nix

diff --git a/pkgs/development/python-modules/better-optimize/default.nix b/pkgs/development/python-modules/better-optimize/default.nix
new file mode 100644
index 000000000000..bf60a89e119a
--- /dev/null
+++ b/pkgs/development/python-modules/better-optimize/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  numpy,
+  setuptools,
+  versioneer,
+
+  # dependencies
+  joblib,
+  pandas,
+  rich,
+  scipy,
+  threadpoolctl,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "better-optimize";
+  version = "0.5.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jessegrabowski";
+    repo = "better_optimize";
+    tag = "v${finalAttrs.version}";
+    # Let versioneer find the version (`_version.py` relies on `export-subst`)
+    postFetch = ''
+      sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${finalAttrs.src.tag})"/' $out/better_optimize/_version.py
+    '';
+    hash = "sha256-k0OJ1UxAJaOYJMDCPNX3RpIvDLrMLndpj81HysensZs=";
+  };
+
+  build-system = [
+    numpy
+    setuptools
+    versioneer
+  ];
+
+  dependencies = [
+    joblib
+    numpy
+    pandas
+    rich
+    scipy
+    threadpoolctl
+  ];
+
+  pythonImportsCheck = [ "better_optimize" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Drop-in replacement for scipy optimize functions with quality of life improvements";
+    homepage = "https://github.com/jessegrabowski/better_optimize";
+    changelog = "https://github.com/jessegrabowski/better_optimize/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c5353b3f346..2d4406b6a59d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2411,6 +2411,8 @@ self: super: with self; {
 
   better-exceptions = callPackage ../development/python-modules/better-exceptions { };
 
+  better-optimize = callPackage ../development/python-modules/better-optimize { };
+
   betterproto = callPackage ../development/python-modules/betterproto { };
 
   betterproto-rust-codec = callPackage ../development/python-modules/betterproto-rust-codec { };
