From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spdx3-validate: init at 0.0.7
Date: Tue, 15 Sep 2026 19:48:05 +0000
Message-ID: <563676.patch.c83d8d9ec51f@nixpkgs.nixlore.dev>
In-Reply-To: <563676@nixpkgs.nixlore.dev>
References: <563676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563676/commits/c83d8d9ec51fc0ebfef14e1e8c9881d100175ebe
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spdx3-validate/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/spdx3-validate/default.nix

diff --git a/pkgs/development/python-modules/spdx3-validate/default.nix b/pkgs/development/python-modules/spdx3-validate/default.nix
new file mode 100644
index 000000000000..0058e0ac58c6
--- /dev/null
+++ b/pkgs/development/python-modules/spdx3-validate/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  halo,
+  hatchling,
+  jsonschema,
+  nix-update-script,
+  pyshacl,
+  pytest-cov-stub,
+  pytestCheckHook,
+  rdflib,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "spdx3-validate";
+  version = "0.0.7";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "JPEWdev";
+    repo = "spdx3-validate";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7BT+WW8fh4UMw0k4aU5TWOgisQRrYPGWS5SDAnQ/2HU=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    halo
+    jsonschema
+    pyshacl
+    rdflib
+  ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "spdx3_validate" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Validator for SPDX 3 data files";
+    homepage = "https://github.com/JPEWdev/spdx3-validate";
+    changelog = "https://github.com/JPEWdev/spdx3-validate/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ znaniye ];
+    mainProgram = "spdx3-validate";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e93e2dfef94..4d26372295f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19449,6 +19449,8 @@ self: super: with self; {
 
   spdx-tools = callPackage ../development/python-modules/spdx-tools { };
 
+  spdx3-validate = callPackage ../development/python-modules/spdx3-validate { };
+
   speak2mary = callPackage ../development/python-modules/speak2mary { };
 
   speaklater = callPackage ../development/python-modules/speaklater { };
