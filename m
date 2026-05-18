From: "Noon van der Silk" <noonsilk+-noonsilk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.dagster-pipes: init at 1.13.5
Date: Mon, 18 May 2026 14:45:51 +0000
Message-ID: <521607.patch.f7360d20e8db@nixpkgs.nixlore.dev>
In-Reply-To: <521607@nixpkgs.nixlore.dev>
References: <521607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521607/commits/f7360d20e8db7c7a11f98a6cecb7521452273a60
X-GitHub-Login: silky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Protocol for streaming structured metadata between Dagster
and external processes invoked by Dagster pipelines.
---
 .../python-modules/dagster-pipes/default.nix  | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/dagster-pipes/default.nix

diff --git a/pkgs/development/python-modules/dagster-pipes/default.nix b/pkgs/development/python-modules/dagster-pipes/default.nix
new file mode 100644
index 000000000000..c3bcb0087266
--- /dev/null
+++ b/pkgs/development/python-modules/dagster-pipes/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  pythonOlder,
+
+  hatchling,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dagster-pipes";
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
+  sourceRoot = "${finalAttrs.src.name}/python_modules/dagster-pipes";
+
+  build-system = [ hatchling ];
+
+  # Upstream tests require a full dagster checkout layout; rely on import check.
+  doCheck = false;
+
+  pythonImportsCheck = [ "dagster_pipes" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
+  meta = {
+    description = "Protocol for streaming structured metadata between Dagster and external processes";
+    homepage = "https://github.com/dagster-io/dagster";
+    changelog = "https://github.com/dagster-io/dagster/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ silky ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 75a1ff10b2df..caf22b307407 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3549,6 +3549,8 @@ self: super: with self; {
 
   daff = callPackage ../development/python-modules/daff { };
 
+  dagster-pipes = callPackage ../development/python-modules/dagster-pipes { };
+
   dahlia = callPackage ../development/python-modules/dahlia { };
 
   daiquiri = callPackage ../development/python-modules/daiquiri { };
