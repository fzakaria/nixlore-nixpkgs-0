From: "Noon van der Silk" <noonsilk+-noonsilk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.dagster-shared: init at 1.13.5
Date: Mon, 18 May 2026 14:45:52 +0000
Message-ID: <521607.patch.423e18e5d067@nixpkgs.nixlore.dev>
In-Reply-To: <521607@nixpkgs.nixlore.dev>
References: <521607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521607/commits/423e18e5d0672d10f7d30fcb0dfa1345f4f8dc5c
X-GitHub-Login: silky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shared utilities for the Dagster ecosystem packages.
---
 .../python-modules/dagster-shared/default.nix | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/dagster-shared/default.nix

diff --git a/pkgs/development/python-modules/dagster-shared/default.nix b/pkgs/development/python-modules/dagster-shared/default.nix
new file mode 100644
index 000000000000..ebaaa97f01b9
--- /dev/null
+++ b/pkgs/development/python-modules/dagster-shared/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  pythonOlder,
+
+  hatchling,
+
+  packaging,
+  platformdirs,
+  pydantic,
+  pyyaml,
+  tomlkit,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dagster-shared";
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
+  sourceRoot = "${finalAttrs.src.name}/python_modules/libraries/dagster-shared";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    packaging
+    platformdirs
+    pydantic
+    pyyaml
+    tomlkit
+    typing-extensions
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "dagster_shared" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
+  meta = {
+    description = "Shared utilities for the Dagster ecosystem";
+    homepage = "https://github.com/dagster-io/dagster";
+    changelog = "https://github.com/dagster-io/dagster/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ silky ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index caf22b307407..71291968410e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3551,6 +3551,8 @@ self: super: with self; {
 
   dagster-pipes = callPackage ../development/python-modules/dagster-pipes { };
 
+  dagster-shared = callPackage ../development/python-modules/dagster-shared { };
+
   dahlia = callPackage ../development/python-modules/dahlia { };
 
   daiquiri = callPackage ../development/python-modules/daiquiri { };
