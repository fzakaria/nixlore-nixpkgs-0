From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] python3Packages.netbox-qrcode: move to package set
Date: Fri, 01 May 2026 14:49:36 +0000
Message-ID: <515498.patch.5c6b94c73f66@nixpkgs.nixlore.dev>
In-Reply-To: <515498@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498/commits/5c6b94c73f66596e3a5813e3ea1e91f9fecbaef3
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-qrcode/package.nix         | 60 +++++++++++++++++++
 .../python-modules/netbox-qrcode/default.nix  | 60 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 61 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix
 delete mode 100644 pkgs/development/python-modules/netbox-qrcode/default.nix

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix
new file mode 100644
index 000000000000..24932bcc2a64
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  pillow,
+  qrcode,
+  psycopg2,
+
+  # nativeCheckInputs
+  django,
+  netaddr,
+  netbox,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-qrcode";
+  version = "0.0.20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "netbox-community";
+    repo = "netbox-qrcode";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7dPMpuJ2nuj9rRmVrfthD+xrEHoUaLFqDJWC6cGGCwY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    qrcode
+    pillow
+  ];
+
+  nativeCheckInputs = [
+    django
+    netaddr
+    netbox
+    psycopg2 # not specified in pyproject.toml, but required at import time
+  ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_qrcode" ];
+
+  meta = {
+    description = "Netbox plugin for generate QR codes for objects: Rack, Device, Cable";
+    homepage = "https://github.com/netbox-community/netbox-qrcode";
+    changelog = "https://github.com/netbox-community/netbox-qrcode/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/development/python-modules/netbox-qrcode/default.nix b/pkgs/development/python-modules/netbox-qrcode/default.nix
deleted file mode 100644
index 24932bcc2a64..000000000000
--- a/pkgs/development/python-modules/netbox-qrcode/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  pillow,
-  qrcode,
-  psycopg2,
-
-  # nativeCheckInputs
-  django,
-  netaddr,
-  netbox,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-qrcode";
-  version = "0.0.20";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-qrcode";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-7dPMpuJ2nuj9rRmVrfthD+xrEHoUaLFqDJWC6cGGCwY=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    qrcode
-    pillow
-  ];
-
-  nativeCheckInputs = [
-    django
-    netaddr
-    netbox
-    psycopg2 # not specified in pyproject.toml, but required at import time
-  ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_qrcode" ];
-
-  meta = {
-    description = "Netbox plugin for generate QR codes for objects: Rack, Device, Cable";
-    homepage = "https://github.com/netbox-community/netbox-qrcode";
-    changelog = "https://github.com/netbox-community/netbox-qrcode/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e91311e05d3..362d7796b7f8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11102,7 +11102,7 @@ self: super: with self; {
     callPackage ../by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
       { };
 
-  netbox-qrcode = callPackage ../development/python-modules/netbox-qrcode { };
+  netbox-qrcode = callPackage ../by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix { };
 
   netbox-reorder-rack = callPackage ../development/python-modules/netbox-reorder-rack { };
 
