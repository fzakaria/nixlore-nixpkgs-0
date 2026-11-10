From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.properdocs: init at 1.6.7
Date: Tue, 10 Nov 2026 15:42:37 +0000
Message-ID: <586193.patch.8047f54b10a3@nixpkgs.nixlore.dev>
In-Reply-To: <586193@nixpkgs.nixlore.dev>
References: <586193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586193/commits/8047f54b10a388e639d5fe1d359da6b8750946cf
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/properdocs/default.nix     | 74 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/python-modules/properdocs/default.nix

diff --git a/pkgs/development/python-modules/properdocs/default.nix b/pkgs/development/python-modules/properdocs/default.nix
new file mode 100644
index 000000000000..82b11c5c8c18
--- /dev/null
+++ b/pkgs/development/python-modules/properdocs/default.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  click,
+  colorama,
+  ghp-import,
+  importlib-metadata,
+  jinja2,
+  markdown,
+  markupsafe,
+  packaging,
+  pathspec,
+  platformdirs,
+  pyyaml,
+  pyyaml-env-tag,
+  watchdog,
+  babel,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "properdocs";
+  version = "1.6.7";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "properdocs";
+    repo = "properdocs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ACEgR9oNMPEDMLxeSJhNO7dJZBpTOiusfpE7XaXuztE=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    click
+    colorama
+    ghp-import
+    importlib-metadata
+    jinja2
+    markdown
+    markupsafe
+    packaging
+    pathspec
+    platformdirs
+    pyyaml
+    pyyaml-env-tag
+    watchdog
+  ];
+
+  optional-dependencies = {
+    i18n = [
+      babel
+    ];
+  };
+
+  pythonImportsCheck = [
+    "properdocs"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "";
+    homepage = "https://github.com/properdocs/properdocs";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7cbc8a3dd18..d07ea3fd3575 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14214,6 +14214,8 @@ self: super: with self; {
 
   propcache = callPackage ../development/python-modules/propcache { };
 
+  properdocs = callPackage ../development/python-modules/properdocs { };
+
   property-cached = callPackage ../development/python-modules/property-cached { };
 
   property-manager = callPackage ../development/python-modules/property-manager { };
