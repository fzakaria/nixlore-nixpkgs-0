From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] python3Packages.netbox-floorplan-plugin: move to package set
Date: Fri, 01 May 2026 14:49:32 +0000
Message-ID: <515498.patch.152b6263f4fa@nixpkgs.nixlore.dev>
In-Reply-To: <515498@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498/commits/152b6263f4fa7c2b4f04fa19dd8cf6c644750849
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox-floorplan-plugin/package.nix       | 46 +++++++++++++++++++
 .../netbox-floorplan-plugin/default.nix       | 46 -------------------
 pkgs/top-level/python-packages.nix            |  4 +-
 3 files changed, 49 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-floorplan-plugin/package.nix
 delete mode 100644 pkgs/development/python-modules/netbox-floorplan-plugin/default.nix

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-floorplan-plugin/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-floorplan-plugin/package.nix
new file mode 100644
index 000000000000..20a7efbc9ce9
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-floorplan-plugin/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  django,
+  netaddr,
+  python,
+}:
+buildPythonPackage rec {
+  pname = "netbox-floorplan-plugin";
+  version = "0.9.1";
+  pyproject = true;
+
+  disabled = python.pythonVersion != netbox.python.pythonVersion;
+
+  src = fetchFromGitHub {
+    owner = "netbox-community";
+    repo = "netbox-floorplan-plugin";
+    tag = version;
+    hash = "sha256-0EeE5NrImbCs6xqrSTGupXOuv455EfNXgcLVix2HTPs=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    netbox
+    django
+    netaddr
+  ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_floorplan" ];
+
+  meta = {
+    description = "Netbox plugin providing floorplan mapping capability for locations and sites";
+    homepage = "https://github.com/netbox-community/netbox-floorplan-plugin";
+    changelog = "https://github.com/netbox-community/netbox-floorplan-plugin/releases/tag/${src.tag}";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ cobalt ];
+  };
+}
diff --git a/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix b/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix
deleted file mode 100644
index 20a7efbc9ce9..000000000000
--- a/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  django,
-  netaddr,
-  python,
-}:
-buildPythonPackage rec {
-  pname = "netbox-floorplan-plugin";
-  version = "0.9.1";
-  pyproject = true;
-
-  disabled = python.pythonVersion != netbox.python.pythonVersion;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-floorplan-plugin";
-    tag = version;
-    hash = "sha256-0EeE5NrImbCs6xqrSTGupXOuv455EfNXgcLVix2HTPs=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [
-    netbox
-    django
-    netaddr
-  ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_floorplan" ];
-
-  meta = {
-    description = "Netbox plugin providing floorplan mapping capability for locations and sites";
-    homepage = "https://github.com/netbox-community/netbox-floorplan-plugin";
-    changelog = "https://github.com/netbox-community/netbox-floorplan-plugin/releases/tag/${src.tag}";
-    license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ cobalt ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0d2d085bf89..7e533350e4b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11086,7 +11086,9 @@ self: super: with self; {
 
   netbox-documents = callPackage ../by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix { };
 
-  netbox-floorplan-plugin = callPackage ../development/python-modules/netbox-floorplan-plugin { };
+  netbox-floorplan-plugin =
+    callPackage ../by-name/ne/netbox_4_5/plugins/netbox-floorplan-plugin/package.nix
+      { };
 
   netbox-interface-synchronization =
     callPackage ../development/python-modules/netbox-interface-synchronization
