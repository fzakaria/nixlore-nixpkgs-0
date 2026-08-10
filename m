From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pqc-audit: init at 0.2.0
Date: Mon, 10 Aug 2026 14:45:05 +0000
Message-ID: <551165.patch.d5ed2aaf5602@nixpkgs.nixlore.dev>
In-Reply-To: <551165@nixpkgs.nixlore.dev>
References: <551165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551165/commits/d5ed2aaf56020e930cd6d86bcc9897360446eb88
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Library to scan and audit PQC implementations for known
vulnerabilities

https://github.com/rauleteee/pqc-scanner
---
 pkgs/by-name/pq/pqc-scanner/package.nix       |  1 +
 .../python-modules/pqc-audit/default.nix      | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/pq/pqc-scanner/package.nix
 create mode 100644 pkgs/development/python-modules/pqc-audit/default.nix

diff --git a/pkgs/by-name/pq/pqc-scanner/package.nix b/pkgs/by-name/pq/pqc-scanner/package.nix
new file mode 100644
index 000000000000..17bfeff09ce6
--- /dev/null
+++ b/pkgs/by-name/pq/pqc-scanner/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.pqc-audit
diff --git a/pkgs/development/python-modules/pqc-audit/default.nix b/pkgs/development/python-modules/pqc-audit/default.nix
new file mode 100644
index 000000000000..d6e7ccf7d82a
--- /dev/null
+++ b/pkgs/development/python-modules/pqc-audit/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  jsonschema,
+  mcp,
+  nix-update-script,
+  pytestCheckHook,
+  rich,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pqc-audit";
+  version = "0.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rauleteee";
+    repo = "pqc-scanner";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QzkytPYDVwoiISgsNhEbbWPLGRz9JKwiFbX2H5HtosI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ rich ];
+
+  optional-dependencies = {
+    mcp = [ mcp ];
+  };
+
+  nativeCheckInputs = [
+    jsonschema
+    mcp
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pqc_scanner" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Library to scan and audit PQC implementations for known vulnerabilities";
+    homepage = "https://github.com/rauleteee/pqc-scanner";
+    changelog = "https://github.com/rauleteee/pqc-scanner/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pqc-scanner";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d65a5f79f723..b4f1951ff86b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13610,6 +13610,8 @@ self: super: with self; {
 
   pq = callPackage ../development/python-modules/pq { };
 
+  pqc-audit = callPackage ../development/python-modules/pqc-audit { };
+
   praat-parselmouth = callPackage ../development/python-modules/praat-parselmouth { };
 
   prana-api-client = callPackage ../development/python-modules/prana-api-client { };
