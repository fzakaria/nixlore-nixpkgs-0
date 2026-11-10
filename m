From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.properdocs-theme-readthedocs: init at 1.6.7
Date: Tue, 10 Nov 2026 16:23:52 +0000
Message-ID: <586227.patch.6c7e2279d2a8@nixpkgs.nixlore.dev>
In-Reply-To: <586227@nixpkgs.nixlore.dev>
References: <586227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586227/commits/6c7e2279d2a85d3e94dc7d155ef200fe635f4fae
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../properdocs-theme-readthedocs/default.nix  | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/properdocs-theme-readthedocs/default.nix

diff --git a/pkgs/development/python-modules/properdocs-theme-readthedocs/default.nix b/pkgs/development/python-modules/properdocs-theme-readthedocs/default.nix
new file mode 100644
index 000000000000..12689af37807
--- /dev/null
+++ b/pkgs/development/python-modules/properdocs-theme-readthedocs/default.nix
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
+  pname = "properdocs-theme-readthedocs";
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
+  sourceRoot = "${finalAttrs.src.name}/packages/properdocs-theme-readthedocs";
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
+    "properdocs_theme_readthedocs"
+  ];
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/ProperDocs/properdocs/releases/tag/${finalAttrs.src.tag}";
+    description = "'readthedocs' theme for ProperDocs, originally made for MkDocs";
+    homepage = "https://github.com/properdocs/properdocs";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5b5eae09f129..23122e29e6ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14386,6 +14386,10 @@ self: super: with self; {
 
   properdocs-theme-mkdocs = callPackage ../development/python-modules/properdocs-theme-mkdocs { };
 
+  properdocs-theme-readthedocs =
+    callPackage ../development/python-modules/properdocs-theme-readthedocs
+      { };
+
   property-cached = callPackage ../development/python-modules/property-cached { };
 
   property-manager = callPackage ../development/python-modules/property-manager { };
