From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.pydantic-docs: init at unstable-2026-01-23
Date: Fri, 03 Oct 2025 15:36:53 +0000
Message-ID: <448269.patch.ac859043f66b@nixpkgs.nixlore.dev>
In-Reply-To: <448269@nixpkgs.nixlore.dev>
References: <448269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448269/commits/ac859043f66b30f94aa9248b913d285d84f96c7c
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has no releases or tags, and is not published on PyPi; it
only exists to build the python3.pkgs.pydantic documentation.
---
 .../python-modules/pydantic-docs/default.nix  | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydantic-docs/default.nix

diff --git a/pkgs/development/python-modules/pydantic-docs/default.nix b/pkgs/development/python-modules/pydantic-docs/default.nix
new file mode 100644
index 000000000000..14c796b2d444
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-docs/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  click,
+  markdown,
+  mkdocs,
+  mkdocs-material,
+  pymdown-extensions,
+  ruamel-yaml,
+}:
+
+buildPythonPackage {
+  pname = "pydantic-docs";
+  version = "unstable-2026-01-23";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pydantic";
+    repo = "pydantic-docs";
+    rev = "6a53b295cad781f92a8485d7217964b571426269";
+    hash = "sha256-mEjsZVBuPXR7gvzw9h/3v7/SvuZQnT7uiAtTAX859S8=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    click
+    markdown
+    mkdocs
+    mkdocs-material
+    pymdown-extensions
+    ruamel-yaml
+  ];
+
+  pythonImportsCheck = [ "pydantic_docs.mdext" ];
+
+  meta = {
+    description = "Common infrastructure to build documentation for the Pydantic projects";
+    homepage = "https://github.com/pydantic/pydantic-docs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kaction ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d63ceadbc1cb..e73cd6d6e025 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13522,6 +13522,8 @@ self: super: with self; {
 
   pydantic-core = callPackage ../development/python-modules/pydantic-core { };
 
+  pydantic-docs = callPackage ../development/python-modules/pydantic-docs { };
+
   pydantic-extra-types = callPackage ../development/python-modules/pydantic-extra-types { };
 
   pydantic-graph = callPackage ../development/python-modules/pydantic-graph { };
