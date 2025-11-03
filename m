From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.click-man: init at 0.5.2
Date: Mon, 03 Nov 2025 14:44:34 +0000
Message-ID: <458126.patch.74e54f80ebf2@nixpkgs.nixlore.dev>
In-Reply-To: <458126@nixpkgs.nixlore.dev>
References: <458126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458126/commits/74e54f80ebf2d30b60332243f294b238be3cc324
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/click-man/default.nix      | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/click-man/default.nix

diff --git a/pkgs/development/python-modules/click-man/default.nix b/pkgs/development/python-modules/click-man/default.nix
new file mode 100644
index 000000000000..3bbf653c0c30
--- /dev/null
+++ b/pkgs/development/python-modules/click-man/default.nix
@@ -0,0 +1,62 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pyprojectVersionPatchHook,
+
+  # build system
+  setuptools,
+
+  # dependencies
+  click,
+
+  # test dependencies
+  pytestCheckHook,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "click-man";
+  version = "0.5.2";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "click-contrib";
+    repo = "click-man";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y5rWm5+C27P79E2NxaUaMTG96b1gJIor0k+3iTf0AT8=";
+  };
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    click
+  ];
+
+  pythonImportsCheck = [
+    "click_man"
+    "click_man.core"
+    "click_man.man"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    versionCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/click-contrib/click-man/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Automate generation of man pages for python click applications";
+    homepage = "https://github.com/click-contrib/click-man";
+    license = lib.licenses.mit;
+    mainProgram = "click-man";
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 04ab0065e256..37bb50836c12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3192,6 +3192,8 @@ self: super: with self; {
 
   click-log = callPackage ../development/python-modules/click-log { };
 
+  click-man = callPackage ../development/python-modules/click-man { };
+
   click-odoo = callPackage ../development/python-modules/click-odoo { };
 
   click-odoo-contrib = callPackage ../development/python-modules/click-odoo-contrib { };
