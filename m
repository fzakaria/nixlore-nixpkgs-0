From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python313Packages.pandoc: init at 2.4
Date: Sat, 16 Aug 2025 11:10:03 +0000
Message-ID: <434200.patch.1c4e451b28b3@nixpkgs.nixlore.dev>
In-Reply-To: <434200@nixpkgs.nixlore.dev>
References: <434200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434200/commits/1c4e451b28b3b22c65917e620239c2457d54229b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module for Pandoc

https://github.com/boisgera/pandoc
---
 .../python-modules/pandoc/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pandoc/default.nix

diff --git a/pkgs/development/python-modules/pandoc/default.nix b/pkgs/development/python-modules/pandoc/default.nix
new file mode 100644
index 000000000000..9b5964cc1d19
--- /dev/null
+++ b/pkgs/development/python-modules/pandoc/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  plumbum,
+  ply,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pandoc";
+  version = "2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "boisgera";
+    repo = "pandoc";
+    tag = "v${version}";
+    hash = "sha256-J3xwBU7IPMGvrYQLlPisg9L4Tkx2G2ogL6GmsPZpUhE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    plumbum
+    ply
+  ];
+
+  pythonImportsCheck = [ "pandoc" ];
+
+  # Tests requires network access and pdflatex
+  doCheck = false;
+
+  meta = {
+    description = "Module for Pandoc";
+    homepage = "https://github.com/boisgera/pandoc";
+    changelog = "https://github.com/boisgera/pandoc/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74ca9d727350..cfe5191a69cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11250,6 +11250,8 @@ self: super: with self; {
 
   pandera = callPackage ../development/python-modules/pandera { };
 
+  pandoc = callPackage ../development/python-modules/pandoc { };
+
   pandoc-attributes = callPackage ../development/python-modules/pandoc-attributes { };
 
   pandoc-latex-environment = callPackage ../development/python-modules/pandoc-latex-environment { };
