From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python313Packages.snakemake-interface-scheduler-plugins: init at 2.0.1
Date: Fri, 26 Sep 2025 06:00:46 +0000
Message-ID: <446245.patch.bb9ff85a590a@nixpkgs.nixlore.dev>
In-Reply-To: <446245@nixpkgs.nixlore.dev>
References: <446245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446245/commits/bb9ff85a590a1160040c680ec920417aa8db584f
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/snakemake-interface-scheduler-plugins/default.nix

diff --git a/pkgs/development/python-modules/snakemake-interface-scheduler-plugins/default.nix b/pkgs/development/python-modules/snakemake-interface-scheduler-plugins/default.nix
new file mode 100644
index 000000000000..ccad1ca6f6a2
--- /dev/null
+++ b/pkgs/development/python-modules/snakemake-interface-scheduler-plugins/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  snakemake-interface-common,
+}:
+
+let
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "snakemake";
+    repo = "snakemake-interface-scheduler-plugins";
+    tag = "v${version}";
+    hash = "sha256-Z/rJGkby9AcYB+Gil00xhbrySChqEIEOtzLyzQPhObk=";
+  };
+in
+buildPythonPackage {
+  pname = "snakemake-interface-scheduler-plugins";
+  inherit version src;
+  pyproject = true;
+
+  build-system = [ hatchling ];
+
+  dependencies = [ snakemake-interface-common ];
+
+  pythonImportsCheck = [ "snakemake_interface_scheduler_plugins" ];
+
+  # test_scheduler: No module named 'snakemake'
+  # nativeCheckInputs = [ pytestCheckHook ];
+
+  # enabledTestPaths = [ "tests/tests.py" ];
+
+  meta = {
+    description = "Provides a stable interface for interactions between Snakemake and its scheduler plugins";
+    homepage = "https://github.com/snakemake/snakemake-interface-scheduler-plugins";
+    changelog = "https://github.com/snakemake/snakemake-interface-scheduler-plugins/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kyehn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 17d4e0e52f13..88e15d4effa3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17013,6 +17013,10 @@ self: super: with self; {
     callPackage ../development/python-modules/snakemake-interface-report-plugins
       { };
 
+  snakemake-interface-scheduler-plugins =
+    callPackage ../development/python-modules/snakemake-interface-scheduler-plugins
+      { };
+
   snakemake-interface-storage-plugins =
     callPackage ../development/python-modules/snakemake-interface-storage-plugins
       { };
