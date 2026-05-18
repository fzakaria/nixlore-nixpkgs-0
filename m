From: "Noon van der Silk" <noonsilk+-noonsilk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.dagster-cloud-cli: init at 1.13.5
Date: Mon, 18 May 2026 14:45:54 +0000
Message-ID: <521607.patch.172e485139f1@nixpkgs.nixlore.dev>
In-Reply-To: <521607@nixpkgs.nixlore.dev>
References: <521607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521607/commits/172e485139f17fb0ad296530218c6f3dd2c1d6ad
X-GitHub-Login: silky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command-line interface for Dagster+ Cloud.
---
 .../dagster-cloud-cli/default.nix             | 74 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/python-modules/dagster-cloud-cli/default.nix

diff --git a/pkgs/development/python-modules/dagster-cloud-cli/default.nix b/pkgs/development/python-modules/dagster-cloud-cli/default.nix
new file mode 100644
index 000000000000..eb0e9ea23291
--- /dev/null
+++ b/pkgs/development/python-modules/dagster-cloud-cli/default.nix
@@ -0,0 +1,74 @@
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
+  dagster-shared,
+  github3-py,
+  jinja2,
+  packaging,
+  pyyaml,
+  questionary,
+  requests,
+  typer,
+  validators,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dagster-cloud-cli";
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
+  sourceRoot = "${finalAttrs.src.name}/python_modules/libraries/dagster-cloud-cli";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    click
+    dagster-shared
+    github3-py
+    jinja2
+    packaging
+    pyyaml
+    questionary
+    requests
+    setuptools
+    typer
+    validators
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "dagster_cloud_cli" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
+  meta = {
+    description = "Command-line interface for Dagster+ Cloud";
+    homepage = "https://github.com/dagster-io/dagster";
+    changelog = "https://github.com/dagster-io/dagster/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ silky ];
+    mainProgram = "dagster-cloud";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a63d4faa8ec..b3ae5cb65543 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3551,6 +3551,8 @@ self: super: with self; {
 
   dagster = callPackage ../development/python-modules/dagster { };
 
+  dagster-cloud-cli = callPackage ../development/python-modules/dagster-cloud-cli { };
+
   dagster-pipes = callPackage ../development/python-modules/dagster-pipes { };
 
   dagster-shared = callPackage ../development/python-modules/dagster-shared { };
