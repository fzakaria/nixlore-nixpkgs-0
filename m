From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.schwimmbad: init at 0.4.2
Date: Sat, 24 Oct 2026 10:33:25 +0000
Message-ID: <578273.patch.2a1978c72b76@nixpkgs.nixlore.dev>
In-Reply-To: <578273@nixpkgs.nixlore.dev>
References: <578273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578273/commits/2a1978c72b760e9f8a167e25743b3c1306701675
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/schwimmbad/default.nix     | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/schwimmbad/default.nix

diff --git a/pkgs/development/python-modules/schwimmbad/default.nix b/pkgs/development/python-modules/schwimmbad/default.nix
new file mode 100644
index 000000000000..2dea2c320caf
--- /dev/null
+++ b/pkgs/development/python-modules/schwimmbad/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatch-vcs,
+  hatchling,
+
+  # dependencies
+  dill,
+  multiprocess,
+
+  # optional-dependencies
+  joblib,
+  mpi4py,
+
+  # tests
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "schwimmbad";
+  version = "0.4.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "adrn";
+    repo = "schwimmbad";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-q4TaxdzEkQzIVmUcdcv3XX6PlmP/KfxxbyjjQm68ZOI=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    dill
+    multiprocess
+  ];
+
+  optional-dependencies = {
+    all = [
+      joblib
+      mpi4py
+    ];
+  };
+
+  pythonImportsCheck = [ "schwimmbad" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.all;
+
+  meta = {
+    description = "Common interface for parallel processing pools";
+    homepage = "https://github.com/adrn/schwimmbad";
+    changelog = "https://github.com/adrn/schwimmbad/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c5ababd40d5..4a9ee5d2b498 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18772,6 +18772,8 @@ self: super: with self; {
 
   schwifty = callPackage ../development/python-modules/schwifty { };
 
+  schwimmbad = callPackage ../development/python-modules/schwimmbad { };
+
   scienceplots = callPackage ../development/python-modules/scienceplots { };
 
   sciform = callPackage ../development/python-modules/sciform { };
