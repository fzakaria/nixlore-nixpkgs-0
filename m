From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python3Packages.pyxdia: init at
Date: Tue, 21 Apr 2026 21:16:34 +0000
Message-ID: <512198.patch.2f2e87dc351c@nixpkgs.nixlore.dev>
In-Reply-To: <512198@nixpkgs.nixlore.dev>
References: <512198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512198/commits/2f2e87dc351c7220fc3940fef8bfbbd9e5628eee
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyxdia/default.nix         | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyxdia/default.nix

diff --git a/pkgs/development/python-modules/pyxdia/default.nix b/pkgs/development/python-modules/pyxdia/default.nix
new file mode 100644
index 000000000000..8ba2344e1fd3
--- /dev/null
+++ b/pkgs/development/python-modules/pyxdia/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchurl,
+  setuptools,
+  unzip,
+}:
+
+let
+  version = "0.1.0";
+
+  xdia-bin = fetchurl {
+    url = "https://github.com/mborgerson/xdia/releases/download/v${version}/xdia.zip";
+    hash = "sha256-rtKcSZoL8OUo2l1B/WJYACIu+DFEqahfTvbjeNsmq8s=";
+  };
+
+  xdialdr-bin = fetchurl {
+    url = "https://github.com/mborgerson/xdia/releases/download/v${version}/xdialdr.tar.xz";
+    hash = "sha256-rXL7uVl+TJYYhKrqzkF7YK0nZ+rwSnGKsTyxAN/mlYQ=";
+  };
+in
+buildPythonPackage {
+  pname = "pyxdia";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mborgerson";
+    repo = "xdia";
+    tag = "v${version}";
+    hash = "sha256-VfA4xaszdd8ZhPdbEsawDzzl2F4tM4vk8uQIuDpULE0=";
+  };
+
+  sourceRoot = "source/pyxdia";
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ unzip ];
+
+  # Pre-place the xdia binaries so the build's check_xdia_install step finds
+  # them and doesn't try to download from the internet.
+  # xdialdr is a statically-linked Linux binary that runs xdia.exe (a Windows
+  # PE binary) via a built-in compatibility layer.
+  preBuild = ''
+    mkdir -p pyxdia/bin
+    unzip ${xdia-bin} -d pyxdia/bin
+    tar -xf ${xdialdr-bin} -C pyxdia/bin
+    chmod +x pyxdia/bin/xdialdr
+  '';
+
+  pythonImportsCheck = [ "pyxdia" ];
+
+  meta = {
+    description = "Extract useful program information from PDB files";
+    homepage = "https://github.com/mborgerson/xdia";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9aff07bb77d4..97a32fdb0660 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17163,6 +17163,8 @@ self: super: with self; {
 
   pyxbe = callPackage ../development/python-modules/pyxbe { };
 
+  pyxdia = callPackage ../development/python-modules/pyxdia { };
+
   pyxdg = callPackage ../development/python-modules/pyxdg { };
 
   pyxeoma = callPackage ../development/python-modules/pyxeoma { };
