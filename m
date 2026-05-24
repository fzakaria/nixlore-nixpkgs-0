From: "Julien Girard-Satabin" <julien.girard2@cea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arcade: add (3.3.3)
Date: Sun, 24 May 2026 16:00:51 +0000
Message-ID: <523657.patch.d2402d700d1f@nixpkgs.nixlore.dev>
In-Reply-To: <523657@nixpkgs.nixlore.dev>
References: <523657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523657/commits/d2402d700d1f0926bfcad7decab6e74e5f70d9bd
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/arcade/default.nix         | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/arcade/default.nix

diff --git a/pkgs/development/python-modules/arcade/default.nix b/pkgs/development/python-modules/arcade/default.nix
new file mode 100644
index 000000000000..d43290999996
--- /dev/null
+++ b/pkgs/development/python-modules/arcade/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  attrs,
+  typing-extensions,
+  pyglet,
+  pillow,
+  pymunk,
+}:
+let
+  pytiled-parser = buildPythonPackage {
+    pname = "pytiled-parser";
+    version = "v2.2.9";
+    src = fetchFromGitHub {
+      owner = "pythonarcade";
+      repo = "pytiled_parser";
+      rev = "v2.2.9";
+      hash = "sha256-b7nioJ8BXGoJDfAS8edQtSBaF4ZBkmA+wIXsdvkcrPw=";
+    };
+    pyproject = true;
+    build-system = [ setuptools ];
+    dependencies = [
+      attrs
+      typing-extensions
+    ];
+  };
+in
+buildPythonPackage (finalAttrs: {
+  pname = "arcade";
+  version = "3.3.3";
+  src = fetchFromGitHub {
+    owner = "pythonarcade";
+    repo = "arcade";
+    tag = "3.3.3";
+    hash = "sha256-z2fSgAKgjC/LkPfi/U9PkeeNGomVIsybM8bJnwAAASI=";
+  };
+  pyproject = true;
+  build-system = [ setuptools ];
+  dependencies = [
+    pyglet
+    pillow
+    pymunk
+    pytiled-parser
+  ];
+  pythonRelaxDeps = [
+    "pillow"
+    "pymunk"
+  ];
+  meta = {
+    description = "Arcade is an easy-to-learn Python library for creating 2D video games. It is ideal for beginning programmers or programmers who want to create 2D games without learning a complex framework.";
+    homepage = "https://api.arcade.academy/en/stable/";
+    changelog = "https://github.com/pythonarcade/arcade/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.GirardR1006 ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc733bd1d42c..5547d8c2b29b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -948,6 +948,8 @@ self: super: with self; {
 
   arc4 = callPackage ../development/python-modules/arc4 { };
 
+  arcade = callPackage ../development/python-modules/arcade { };
+
   arcam-fmj = callPackage ../development/python-modules/arcam-fmj { };
 
   arch = callPackage ../development/python-modules/arch { };
