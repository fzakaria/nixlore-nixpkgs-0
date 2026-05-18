From: "Noon van der Silk" <noonsilk+-noonsilk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.dagster-rest-resources: init at 0.29.5
Date: Mon, 18 May 2026 14:45:56 +0000
Message-ID: <521607.patch.aa4acf6e3d0e@nixpkgs.nixlore.dev>
In-Reply-To: <521607@nixpkgs.nixlore.dev>
References: <521607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521607/commits/aa4acf6e3d0e13c4dc921afcd28b556ac073c49b
X-GitHub-Login: silky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

REST API resource bindings for Dagster.
---
 .../dagster-rest-resources/default.nix        | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/dagster-rest-resources/default.nix

diff --git a/pkgs/development/python-modules/dagster-rest-resources/default.nix b/pkgs/development/python-modules/dagster-rest-resources/default.nix
new file mode 100644
index 000000000000..2a8b1a7e2b83
--- /dev/null
+++ b/pkgs/development/python-modules/dagster-rest-resources/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  hatchling,
+
+  dagster-shared,
+  httpx,
+  pydantic,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dagster-rest-resources";
+  # Tracks the Dagster libraries 0.X versioning (offset from core: 1.13.5 -> 0.29.5).
+  version = "0.29.5";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "dagster-io";
+    repo = "dagster";
+    tag = "1.13.5";
+    hash = "sha256-I/yve9ztaaV9AXnWkocFplgrhxCm6KI7bd/W9TawQOM=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python_modules/libraries/dagster-rest-resources";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    dagster-shared
+    httpx
+    pydantic
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "dagster_rest_resources" ];
+
+  # nix-update-script is omitted: this package uses Dagster's offset library
+  # versioning (0.X.Y here vs the monorepo's 1.A.B tag), so both `version` and
+  # `src.tag` must move together on each bump. Update manually.
+
+  meta = {
+    description = "REST API resource bindings for Dagster";
+    homepage = "https://github.com/dagster-io/dagster";
+    changelog = "https://github.com/dagster-io/dagster/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ silky ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 914241008254..cd53dddd333b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3557,6 +3557,8 @@ self: super: with self; {
 
   dagster-pipes = callPackage ../development/python-modules/dagster-pipes { };
 
+  dagster-rest-resources = callPackage ../development/python-modules/dagster-rest-resources { };
+
   dagster-shared = callPackage ../development/python-modules/dagster-shared { };
 
   dahlia = callPackage ../development/python-modules/dahlia { };
