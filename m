From: "Noon van der Silk" <noonsilk+-noonsilk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.dagster-webserver: init at 1.13.5
Date: Mon, 18 May 2026 14:46:00 +0000
Message-ID: <521607.patch.6ddfa3659de8@nixpkgs.nixlore.dev>
In-Reply-To: <521607@nixpkgs.nixlore.dev>
References: <521607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521607/commits/6ddfa3659de8f2c43cbc0ffc545db807c5867769
X-GitHub-Login: silky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Web UI and HTTP API server for Dagster.
---
 .../dagster-webserver/default.nix             | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/dagster-webserver/default.nix

diff --git a/pkgs/development/python-modules/dagster-webserver/default.nix b/pkgs/development/python-modules/dagster-webserver/default.nix
new file mode 100644
index 000000000000..95746e719996
--- /dev/null
+++ b/pkgs/development/python-modules/dagster-webserver/default.nix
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
+  click,
+  dagster,
+  dagster-graphql,
+  starlette,
+  uvicorn,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dagster-webserver";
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
+  sourceRoot = "${finalAttrs.src.name}/python_modules/dagster-webserver";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    click
+    dagster
+    dagster-graphql
+    starlette
+    uvicorn
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "dagster_webserver" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
+  meta = {
+    description = "Web UI and HTTP API server for Dagster";
+    homepage = "https://github.com/dagster-io/dagster";
+    changelog = "https://github.com/dagster-io/dagster/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ silky ];
+    mainProgram = "dagster-webserver";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd63b200993f..6c1ad748b847 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3567,6 +3567,8 @@ self: super: with self; {
 
   dagster-shared = callPackage ../development/python-modules/dagster-shared { };
 
+  dagster-webserver = callPackage ../development/python-modules/dagster-webserver { };
+
   dahlia = callPackage ../development/python-modules/dahlia { };
 
   daiquiri = callPackage ../development/python-modules/daiquiri { };
