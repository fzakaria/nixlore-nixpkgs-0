From: "Noon van der Silk" <noonsilk+-noonsilk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.dagster-dg-core: init at 1.13.5
Date: Mon, 18 May 2026 14:45:55 +0000
Message-ID: <521607.patch.5c4ca47c99fc@nixpkgs.nixlore.dev>
In-Reply-To: <521607@nixpkgs.nixlore.dev>
References: <521607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521607/commits/5c4ca47c99fcf9582588ca4c160cb0ad6b844aa2
X-GitHub-Login: silky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Core library shared by Dagster developer-tooling CLIs.
---
 .../dagster-dg-core/default.nix               | 92 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/development/python-modules/dagster-dg-core/default.nix

diff --git a/pkgs/development/python-modules/dagster-dg-core/default.nix b/pkgs/development/python-modules/dagster-dg-core/default.nix
new file mode 100644
index 000000000000..1d97df533621
--- /dev/null
+++ b/pkgs/development/python-modules/dagster-dg-core/default.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  pythonOlder,
+
+  hatchling,
+  setuptools,
+
+  click,
+  click-aliases,
+  dagster-cloud-cli,
+  dagster-shared,
+  gql,
+  jinja2,
+  jsonschema,
+  markdown,
+  packaging,
+  python-dotenv,
+  pyyaml,
+  rich,
+  tomlkit,
+  typer,
+  typing-extensions,
+  watchdog,
+  yaspin,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dagster-dg-core";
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
+  sourceRoot = "${finalAttrs.src.name}/python_modules/libraries/dagster-dg-core";
+
+  build-system = [ hatchling ];
+
+  # Upstream caps tomlkit<0.13.3 but nixpkgs ships 0.14.x.
+  pythonRelaxDeps = [
+    "tomlkit"
+  ];
+
+  dependencies = [
+    click
+    click-aliases
+    dagster-cloud-cli
+    dagster-shared
+    gql
+    jinja2
+    jsonschema
+    markdown
+    packaging
+    python-dotenv
+    pyyaml
+    rich
+    setuptools
+    tomlkit
+    typer
+    typing-extensions
+    watchdog
+    yaspin
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "dagster_dg_core" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
+  meta = {
+    description = "Core library shared by Dagster developer-tooling CLIs";
+    homepage = "https://github.com/dagster-io/dagster";
+    changelog = "https://github.com/dagster-io/dagster/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ silky ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b3ae5cb65543..914241008254 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3553,6 +3553,8 @@ self: super: with self; {
 
   dagster-cloud-cli = callPackage ../development/python-modules/dagster-cloud-cli { };
 
+  dagster-dg-core = callPackage ../development/python-modules/dagster-dg-core { };
+
   dagster-pipes = callPackage ../development/python-modules/dagster-pipes { };
 
   dagster-shared = callPackage ../development/python-modules/dagster-shared { };
