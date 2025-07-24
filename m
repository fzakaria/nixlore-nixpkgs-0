From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-backlinks: init at 0.9.1
Date: Thu, 24 Jul 2025 12:42:44 +0000
Message-ID: <428034.patch.f1ff9aee779f@nixpkgs.nixlore.dev>
In-Reply-To: <428034@nixpkgs.nixlore.dev>
References: <428034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428034/commits/f1ff9aee779f92952133cda40b9cd29428ebb78a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-backlinks/default.nix              | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-backlinks/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-backlinks/default.nix b/pkgs/development/python-modules/mkdocs-backlinks/default.nix
new file mode 100644
index 000000000000..a89223ed94a0
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-backlinks/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  beautifulsoup4,
+  mkdocs,
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-backlinks";
+  version = "0.9.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "danodic-dev";
+    repo = "mkdocs-backlinks";
+    tag = "v${version}";
+    hash = "sha256-P3CUm7jpmcgipn/SKpZMWhpEqJSpirADMpud10ULXDs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    beautifulsoup4
+    mkdocs
+  ];
+
+  pythonImportsCheck = [
+    "backlinks_plugin"
+  ];
+
+  # No tests available
+  doCheck = false;
+
+  meta = {
+    description = "Plugin for adding backlinks to mkdocs";
+    homepage = "https://github.com/danodic-dev/mkdocs-backlinks/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28aa7a7dddb1..30f05e763d0c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9265,6 +9265,8 @@ self: super: with self; {
 
   mkdocs-awesome-nav = callPackage ../development/python-modules/mkdocs-awesome-nav { };
 
+  mkdocs-backlinks = callPackage ../development/python-modules/mkdocs-backlinks { };
+
   mkdocs-drawio-exporter = callPackage ../development/python-modules/mkdocs-drawio-exporter { };
 
   mkdocs-drawio-file = callPackage ../development/python-modules/mkdocs-drawio-file { };
