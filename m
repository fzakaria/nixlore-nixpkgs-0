From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.mkdocs-custom-tags-attributes: init at 0.3.2
Date: Thu, 05 Mar 2026 15:44:06 +0000
Message-ID: <496922.patch.c31ff172d14c@nixpkgs.nixlore.dev>
In-Reply-To: <496922@nixpkgs.nixlore.dev>
References: <496922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496922/commits/c31ff172d14c58f8dd34f7ed8406803ac9adbb2b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-custom-tags-attributes/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-custom-tags-attributes/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-custom-tags-attributes/default.nix b/pkgs/development/python-modules/mkdocs-custom-tags-attributes/default.nix
new file mode 100644
index 000000000000..e9872366cbc1
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-custom-tags-attributes/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  mkdocs,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mkdocs-custom-tags-attributes";
+  version = "0.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Mara-Li";
+    repo = "mkdocs-custom-tags-attributes";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oP2yfq16gc+0aA7GOcXKZ2x4n5AakWMHy3RO3o0MaqI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mkdocs
+  ];
+
+  pythonImportsCheck = [
+    "custom_attributes"
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "A mkdocs plugin to create custom attributes using hashtags";
+    homepage = "https://github.com/Mara-Li/mkdocs-custom-tags-attributes";
+    changelog = "https://github.com/Mara-Li/mkdocs-custom-tags-attributes/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "mkdocs-custom-tags-attributes";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 53a1743d87d3..7877d06d9195 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9901,6 +9901,10 @@ self: super: with self; {
 
   mkdocs-callouts = callPackage ../development/python-modules/mkdocs-callouts { };
 
+  mkdocs-custom-tags-attributes =
+    callPackage ../development/python-modules/mkdocs-custom-tags-attributes
+      { };
+
   mkdocs-drawio-exporter = callPackage ../development/python-modules/mkdocs-drawio-exporter { };
 
   mkdocs-drawio-file = callPackage ../development/python-modules/mkdocs-drawio-file { };
