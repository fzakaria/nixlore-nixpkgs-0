From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] python3Packages.netbox-interface-synchronization: move to package set
Date: Fri, 01 May 2026 14:49:33 +0000
Message-ID: <515498.patch.0651ac3f58a6@nixpkgs.nixlore.dev>
In-Reply-To: <515498@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498/commits/0651ac3f58a662f502daf2a97669f0e45cab5cd3
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 59 +++++++++++++++++++
 .../default.nix                               | 59 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 60 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix
 delete mode 100644 pkgs/development/python-modules/netbox-interface-synchronization/default.nix

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix
new file mode 100644
index 000000000000..84bb803256ba
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  django,
+  netaddr,
+  numpy,
+  psycopg,
+  requests,
+
+  # tests
+  netbox,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-interface-synchronization";
+  version = "4.5.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "NetTech2001";
+    repo = "netbox-interface-synchronization";
+    tag = finalAttrs.version;
+    hash = "sha256-DZ1xOfHop/rASWbBzVILVqvll94tQM7tRiSXwOo/QQI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    netaddr
+    requests
+    numpy
+    psycopg # not specified in pyproject.toml, but required at import time
+  ];
+
+  # netbox is required for the pythonImportsCheck; plugin does not provide unit tests
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_interface_synchronization" ];
+
+  meta = {
+    description = "Netbox plugin to compare and synchronize interfaces between devices and device types";
+    homepage = "https://github.com/NetTech2001/netbox-interface-synchronization";
+    changelog = "https://github.com/NetTech2001/netbox-interface-synchronization/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/development/python-modules/netbox-interface-synchronization/default.nix b/pkgs/development/python-modules/netbox-interface-synchronization/default.nix
deleted file mode 100644
index 84bb803256ba..000000000000
--- a/pkgs/development/python-modules/netbox-interface-synchronization/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  django,
-  netaddr,
-  numpy,
-  psycopg,
-  requests,
-
-  # tests
-  netbox,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-interface-synchronization";
-  version = "4.5.8";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "NetTech2001";
-    repo = "netbox-interface-synchronization";
-    tag = finalAttrs.version;
-    hash = "sha256-DZ1xOfHop/rASWbBzVILVqvll94tQM7tRiSXwOo/QQI=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    django
-    netaddr
-    requests
-    numpy
-    psycopg # not specified in pyproject.toml, but required at import time
-  ];
-
-  # netbox is required for the pythonImportsCheck; plugin does not provide unit tests
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_interface_synchronization" ];
-
-  meta = {
-    description = "Netbox plugin to compare and synchronize interfaces between devices and device types";
-    homepage = "https://github.com/NetTech2001/netbox-interface-synchronization";
-    changelog = "https://github.com/NetTech2001/netbox-interface-synchronization/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7e533350e4b5..b7ae6c3938b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11091,7 +11091,7 @@ self: super: with self; {
       { };
 
   netbox-interface-synchronization =
-    callPackage ../development/python-modules/netbox-interface-synchronization
+    callPackage ../by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix
       { };
 
   netbox-napalm-plugin = callPackage ../development/python-modules/netbox-napalm-plugin { };
