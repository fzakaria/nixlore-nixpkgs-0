From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3.pkgs.coloraide: init at 4.7.2
Date: Fri, 25 Jul 2025 00:01:25 +0000
Message-ID: <428185.patch.f7cb3d5cb7ea@nixpkgs.nixlore.dev>
In-Reply-To: <428185@nixpkgs.nixlore.dev>
References: <428185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428185/commits/f7cb3d5cb7eabe6dbaea25283e6bdec45e287b38
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coloraide/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/coloraide/default.nix

diff --git a/pkgs/development/python-modules/coloraide/default.nix b/pkgs/development/python-modules/coloraide/default.nix
new file mode 100644
index 000000000000..88605667912c
--- /dev/null
+++ b/pkgs/development/python-modules/coloraide/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  typing-extensions,
+}:
+let
+  pname = "coloraide";
+  version = "4.7.2";
+in
+buildPythonPackage {
+  inherit pname version;
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-fomOKtF3hzgJvR9f2x2QYYrYdASf6tlS/0Rw0VdmbUs=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [
+    "coloraide"
+  ];
+
+  meta = {
+    description = "A color library for Python";
+    homepage = "https://pypi.org/project/coloraide/";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers._9999years
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aafdab065454..b397360c29ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2801,6 +2801,8 @@ self: super: with self; {
 
   color-parser-py = callPackage ../development/python-modules/color-parser-py { };
 
+  coloraide = callPackage ../development/python-modules/coloraide { };
+
   colorama = callPackage ../development/python-modules/colorama { };
 
   colorcet = callPackage ../development/python-modules/colorcet { };
