From: "Vinso" <8vinso8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.trayer: init at 0.1.1
Date: Wed, 21 Oct 2026 23:01:33 +0000
Message-ID: <577096.patch.b55dca08e693@nixpkgs.nixlore.dev>
In-Reply-To: <577096@nixpkgs.nixlore.dev>
References: <577096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577096/commits/b55dca08e6935a61d74629ffda3cad1954dc4a16
X-GitHub-Login: 8Vinso8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 .../python-modules/trayer/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/trayer/default.nix

diff --git a/pkgs/development/python-modules/trayer/default.nix b/pkgs/development/python-modules/trayer/default.nix
new file mode 100644
index 000000000000..0ea350c64885
--- /dev/null
+++ b/pkgs/development/python-modules/trayer/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pygobject3,
+  dbus-python,
+}:
+
+buildPythonPackage rec {
+  pname = "trayer";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-S8KGbp4cs/xgjzIsLkpcw2odbBT8hw0gzEeg+iW045Y=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pygobject3
+    dbus-python
+  ];
+
+  pythonImportsCheck = [ "trayer" ];
+
+  meta = {
+    description = "Tray library for python";
+    homepage = "https://github.com/Enne2/trayer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vinso ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b00f3c5af404..f238788c7473 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21163,6 +21163,8 @@ self: super: with self; {
 
   travispy = callPackage ../development/python-modules/travispy { };
 
+  trayer = callPackage ../development/python-modules/trayer { };
+
   trectools = callPackage ../development/python-modules/trectools { };
 
   tree-sitter = callPackage ../development/python-modules/tree-sitter { };
