From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] python3Packages.snakemake-storage-plugin-http: init at 0.3.1
Date: Thu, 21 May 2026 22:16:43 +0000
Message-ID: <522808.patch.e57b8ad67ad4@nixpkgs.nixlore.dev>
In-Reply-To: <522808@nixpkgs.nixlore.dev>
References: <522808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522808/commits/e57b8ad67ad400977d787b715eb392871b184f66
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../snakemake-storage-plugin-http/default.nix | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/snakemake-storage-plugin-http/default.nix

diff --git a/pkgs/development/python-modules/snakemake-storage-plugin-http/default.nix b/pkgs/development/python-modules/snakemake-storage-plugin-http/default.nix
new file mode 100644
index 000000000000..8b36587e5dfb
--- /dev/null
+++ b/pkgs/development/python-modules/snakemake-storage-plugin-http/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  requests,
+  requests-oauthlib,
+  snakemake-interface-common,
+  snakemake-interface-storage-plugins,
+
+  # tests
+  pytestCheckHook,
+  snakemake,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "snakemake-storage-plugin-http";
+  version = "0.3.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "snakemake";
+    repo = "snakemake-storage-plugin-http";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ad4IOjU761CaZ+o0//I8/xW+e+4UJG0+VAbQ9KcNjFY=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  pythonRelaxDeps = [
+    "requests-oauthlib"
+  ];
+  dependencies = [
+    requests
+    requests-oauthlib
+    snakemake-interface-common
+    snakemake-interface-storage-plugins
+  ];
+
+  pythonImportsCheck = [ "snakemake_storage_plugin_http" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    snakemake
+  ];
+
+  enabledTestPaths = [ "tests/tests.py" ];
+
+  disabledTests = [
+    # Requires internet access
+    "test_storage"
+  ];
+
+  meta = {
+    description = "Snakemake storage plugin for donwloading input files from HTTP(s)";
+    homepage = "https://github.com/snakemake/snakemake-storage-plugin-http";
+    changelog = "https://github.com/snakemake/snakemake-storage-plugin-http/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73ea6e0ad256..151c910895d2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18196,6 +18196,10 @@ self: super: with self; {
     callPackage ../development/python-modules/snakemake-storage-plugin-fs
       { };
 
+  snakemake-storage-plugin-http =
+    callPackage ../development/python-modules/snakemake-storage-plugin-http
+      { };
+
   snakemake-storage-plugin-s3 =
     callPackage ../development/python-modules/snakemake-storage-plugin-s3
       { };
