From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] python3Packages.netbox-reorder-rack: move to package set
Date: Fri, 01 May 2026 14:49:37 +0000
Message-ID: <515498.patch.6f4cdc0c96cd@nixpkgs.nixlore.dev>
In-Reply-To: <515498@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498/commits/6f4cdc0c96cd5b95a14c4fdd6e031c3d53e84d0b
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-reorder-rack/package.nix   | 41 +++++++++++++++++++
 .../netbox-reorder-rack/default.nix           | 41 -------------------
 pkgs/top-level/python-packages.nix            |  4 +-
 3 files changed, 44 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-reorder-rack/package.nix
 delete mode 100644 pkgs/development/python-modules/netbox-reorder-rack/default.nix

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-reorder-rack/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-reorder-rack/package.nix
new file mode 100644
index 000000000000..91923acc031f
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-reorder-rack/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+}:
+
+buildPythonPackage rec {
+  pname = "netbox-reorder-rack";
+  version = "1.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "netbox-community";
+    repo = "netbox-reorder-rack";
+    tag = "v${version}";
+    hash = "sha256-lWC+Br66POJe3M8L+Pt5D1pWBr9qSpRLn2TcVMXKje4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  checkInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_reorder_rack" ];
+
+  meta = {
+    description = "NetBox plugin to allow users to reorder devices within a rack using a drag and drop UI";
+    homepage = "https://github.com/netbox-community/netbox-reorder-rack";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ minijackson ];
+  };
+}
diff --git a/pkgs/development/python-modules/netbox-reorder-rack/default.nix b/pkgs/development/python-modules/netbox-reorder-rack/default.nix
deleted file mode 100644
index 91923acc031f..000000000000
--- a/pkgs/development/python-modules/netbox-reorder-rack/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-}:
-
-buildPythonPackage rec {
-  pname = "netbox-reorder-rack";
-  version = "1.1.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-reorder-rack";
-    tag = "v${version}";
-    hash = "sha256-lWC+Br66POJe3M8L+Pt5D1pWBr9qSpRLn2TcVMXKje4=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  checkInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_reorder_rack" ];
-
-  meta = {
-    description = "NetBox plugin to allow users to reorder devices within a rack using a drag and drop UI";
-    homepage = "https://github.com/netbox-community/netbox-reorder-rack";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ minijackson ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 362d7796b7f8..1577be39029f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11104,7 +11104,9 @@ self: super: with self; {
 
   netbox-qrcode = callPackage ../by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix { };
 
-  netbox-reorder-rack = callPackage ../development/python-modules/netbox-reorder-rack { };
+  netbox-reorder-rack =
+    callPackage ../by-name/ne/netbox_4_5/plugins/netbox-reorder-rack/package.nix
+      { };
 
   netbox-routing = callPackage ../development/python-modules/netbox-routing { };
 
