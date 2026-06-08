From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] python3Packages.osadl-matrix: init at 2024.05.23.010555
Date: Mon, 08 Jun 2026 08:22:15 +0000
Message-ID: <529429.patch.cfb97cae7dff@nixpkgs.nixlore.dev>
In-Reply-To: <529429@nixpkgs.nixlore.dev>
References: <529429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529429/commits/cfb97cae7dffd8bcc439f846f46f4cc6455f9fb4
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: nix-init
---
 .../python-modules/osadl-matrix/default.nix   | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/osadl-matrix/default.nix

diff --git a/pkgs/development/python-modules/osadl-matrix/default.nix b/pkgs/development/python-modules/osadl-matrix/default.nix
new file mode 100644
index 000000000000..405fcc7e1e7d
--- /dev/null
+++ b/pkgs/development/python-modules/osadl-matrix/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # tests
+  pytestCheckHook,
+  requests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "osadl-matrix";
+  version = "2024.05.23.010555";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "priv-kweihmann";
+    repo = "osadl-matrix";
+    tag = finalAttrs.version;
+    hash = "sha256-vcSaWDX8P07Bj035vGq5dZYO+WkZOod7tTubWygl27k=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests
+  ];
+
+  # Upstream setup.cfg has addopts, requiring pytest-{cov,forked,random-order}.
+  # Clearing it is simpler than replicating those plugins, especially since
+  # they only affect how tests run.
+  pytestFlags = [
+    "--override-ini=addopts="
+  ];
+
+  disabledTests = [
+    # earlier in the tests, a full license db is cached and used, but these
+    # require a different db afterward, but it's not loaded
+    "test_compats"
+    "test_supported_licenes_size"
+    "test_supported_licenses"
+
+    # requires internet access
+    "test_license"
+  ];
+
+  pythonImportsCheck = [
+    "osadl_matrix"
+  ];
+
+  meta = {
+    description = "OSADL license compatibility matrix as a CSV";
+    homepage = "https://github.com/priv-kweihmann/osadl-matrix";
+    license = with lib.licenses; [
+      cc-by-40
+      unlicense
+    ];
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fec3053e53d8..b6b53dfe39c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12053,6 +12053,8 @@ self: super: with self; {
 
   os-service-types = callPackage ../development/python-modules/os-service-types { };
 
+  osadl-matrix = callPackage ../development/python-modules/osadl-matrix/default.nix { };
+
   osc = callPackage ../development/python-modules/osc { };
 
   osc-diagram = callPackage ../development/python-modules/osc-diagram { };
