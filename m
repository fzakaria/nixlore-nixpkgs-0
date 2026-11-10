From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hatch-rs: init at 0.4.3
Date: Tue, 10 Nov 2026 16:29:47 +0000
Message-ID: <586232.patch.31c76a6a8bbc@nixpkgs.nixlore.dev>
In-Reply-To: <586232@nixpkgs.nixlore.dev>
References: <586232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586232/commits/31c76a6a8bbcffbd78054681f42fc02fcbaf24d4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hatch-rs/default.nix       | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/hatch-rs/default.nix

diff --git a/pkgs/development/python-modules/hatch-rs/default.nix b/pkgs/development/python-modules/hatch-rs/default.nix
new file mode 100644
index 000000000000..7efef13f1377
--- /dev/null
+++ b/pkgs/development/python-modules/hatch-rs/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  packaging,
+  pydantic,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hatch-rs";
+  version = "0.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "python-project-templates";
+    repo = "hatch-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sElwrsaLqnk12YvQxffg8S5ThhZNe5VsbfS2S9GdUxI=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    hatchling
+    packaging
+    pydantic
+  ];
+
+  pythonImportsCheck = [
+    "hatch_rs"
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    # Tests require pip/network access
+    "hatch_rs/tests/test_projects.py"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Hatch plugin for Rust";
+    homepage = "https://github.com/python-project-templates/hatch-rs";
+    changelog = "https://github.com/python-project-templates/hatch-rs/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7cbc8a3dd18..8b6b0addca49 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7637,6 +7637,8 @@ self: super: with self; {
 
   hatch-requirements-txt = callPackage ../development/python-modules/hatch-requirements-txt { };
 
+  hatch-rs = callPackage ../development/python-modules/hatch-rs { };
+
   hatch-sphinx = callPackage ../development/python-modules/hatch-sphinx { };
 
   hatch-tryton = callPackage ../development/python-modules/hatch-tryton { };
