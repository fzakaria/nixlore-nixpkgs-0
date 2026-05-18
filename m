From: "Noon van der Silk" <noonsilk+-noonsilk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.dagster-dg-cli: init at 1.13.5
Date: Mon, 18 May 2026 14:45:57 +0000
Message-ID: <521607.patch.c615f0684c11@nixpkgs.nixlore.dev>
In-Reply-To: <521607@nixpkgs.nixlore.dev>
References: <521607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521607/commits/c615f0684c11bb09efbee227ba5b7e05a2092279
X-GitHub-Login: silky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Developer-tooling CLI for Dagster projects; provides the `dg` command.
---
 .../python-modules/dagster-dg-cli/default.nix | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/dagster-dg-cli/default.nix

diff --git a/pkgs/development/python-modules/dagster-dg-cli/default.nix b/pkgs/development/python-modules/dagster-dg-cli/default.nix
new file mode 100644
index 000000000000..681dc6d79012
--- /dev/null
+++ b/pkgs/development/python-modules/dagster-dg-cli/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  pythonOlder,
+
+  hatchling,
+
+  dagster,
+  dagster-cloud-cli,
+  dagster-dg-core,
+  dagster-rest-resources,
+  typer,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dagster-dg-cli";
+  version = "1.13.5";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "dagster-io";
+    repo = "dagster";
+    tag = finalAttrs.version;
+    hash = "sha256-I/yve9ztaaV9AXnWkocFplgrhxCm6KI7bd/W9TawQOM=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python_modules/libraries/dagster-dg-cli";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    dagster
+    dagster-cloud-cli
+    dagster-dg-core
+    dagster-rest-resources
+    typer
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "dagster_dg_cli" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
+  meta = {
+    description = "Developer-tooling CLI for Dagster projects";
+    homepage = "https://github.com/dagster-io/dagster";
+    changelog = "https://github.com/dagster-io/dagster/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ silky ];
+    mainProgram = "dg";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd53dddd333b..4357e7d72b1a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3553,6 +3553,8 @@ self: super: with self; {
 
   dagster-cloud-cli = callPackage ../development/python-modules/dagster-cloud-cli { };
 
+  dagster-dg-cli = callPackage ../development/python-modules/dagster-dg-cli { };
+
   dagster-dg-core = callPackage ../development/python-modules/dagster-dg-core { };
 
   dagster-pipes = callPackage ../development/python-modules/dagster-pipes { };
