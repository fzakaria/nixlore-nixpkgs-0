From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.properdocs-theme-mkdocs: init at 1.6.7
Date: Tue, 10 Nov 2026 16:23:51 +0000
Message-ID: <586227.patch.7d068fbe8d4e@nixpkgs.nixlore.dev>
In-Reply-To: <586227@nixpkgs.nixlore.dev>
References: <586227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586227/commits/7d068fbe8d4ed007c7e1cab342df3ca82592e0a0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../properdocs-theme-mkdocs/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/properdocs-theme-mkdocs/default.nix

diff --git a/pkgs/development/python-modules/properdocs-theme-mkdocs/default.nix b/pkgs/development/python-modules/properdocs-theme-mkdocs/default.nix
new file mode 100644
index 000000000000..3023b4456ade
--- /dev/null
+++ b/pkgs/development/python-modules/properdocs-theme-mkdocs/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+  setuptools,
+
+  # dependencies
+  babel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "properdocs-theme-mkdocs";
+  version = "1.6.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "properdocs";
+    repo = "properdocs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ACEgR9oNMPEDMLxeSJhNO7dJZBpTOiusfpE7XaXuztE=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/properdocs-theme-mkdocs";
+
+  build-system = [
+    hatchling
+    setuptools
+  ];
+
+  pythonRemoveDeps = [
+    # circular dependency
+    "properdocs"
+  ];
+
+  dependencies = [
+    babel
+  ];
+
+  pythonImportsCheck = [
+    "properdocs_theme_mkdocs"
+  ];
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/ProperDocs/properdocs/releases/tag/${finalAttrs.src.tag}";
+    description = "'mkdocs' theme for ProperDocs, originally made for MkDocs";
+    homepage = "https://github.com/properdocs/properdocs";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4054f50824a0..5b5eae09f129 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14384,6 +14384,8 @@ self: super: with self; {
 
   properdocs = callPackage ../development/python-modules/properdocs { };
 
+  properdocs-theme-mkdocs = callPackage ../development/python-modules/properdocs-theme-mkdocs { };
+
   property-cached = callPackage ../development/python-modules/property-cached { };
 
   property-manager = callPackage ../development/python-modules/property-manager { };
