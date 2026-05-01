From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] python3Packages.netbox-contract: move to package set
Date: Fri, 01 May 2026 14:49:29 +0000
Message-ID: <515498.patch.aec482feaab4@nixpkgs.nixlore.dev>
In-Reply-To: <515498@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498/commits/aec482feaab42fd74cf12cd9b859500e644defdb
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-contract/package.nix       | 53 +++++++++++++++++++
 .../netbox-contract/default.nix               | 53 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 54 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-contract/package.nix
 delete mode 100644 pkgs/development/python-modules/netbox-contract/default.nix

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contract/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contract/package.nix
new file mode 100644
index 000000000000..701489f505d3
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contract/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  python,
+  fetchFromGitHub,
+  setuptools,
+  python-dateutil,
+  drf-yasg,
+  netbox,
+  netaddr,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-contract";
+  version = "2.4.5";
+  pyproject = true;
+
+  disabled = python.pythonVersion != netbox.python.pythonVersion;
+
+  src = fetchFromGitHub {
+    owner = "mlebreuil";
+    repo = "netbox-contract";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+6dw8vPDNItZRfExL0C5ul2XghoToMHotEAH90B3CmE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    python-dateutil
+    drf-yasg
+  ];
+
+  # running tests requires initialized django project
+  nativeCheckInputs = [
+    netbox
+    netaddr
+  ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_contract" ];
+
+  meta = {
+    description = "Contract plugin for netbox";
+    homepage = "https://github.com/mlebreuil/netbox-contract";
+    changelog = "https://github.com/mlebreuil/netbox-contract/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/development/python-modules/netbox-contract/default.nix b/pkgs/development/python-modules/netbox-contract/default.nix
deleted file mode 100644
index 701489f505d3..000000000000
--- a/pkgs/development/python-modules/netbox-contract/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  python,
-  fetchFromGitHub,
-  setuptools,
-  python-dateutil,
-  drf-yasg,
-  netbox,
-  netaddr,
-}:
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-contract";
-  version = "2.4.5";
-  pyproject = true;
-
-  disabled = python.pythonVersion != netbox.python.pythonVersion;
-
-  src = fetchFromGitHub {
-    owner = "mlebreuil";
-    repo = "netbox-contract";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-+6dw8vPDNItZRfExL0C5ul2XghoToMHotEAH90B3CmE=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    python-dateutil
-    drf-yasg
-  ];
-
-  # running tests requires initialized django project
-  nativeCheckInputs = [
-    netbox
-    netaddr
-  ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_contract" ];
-
-  meta = {
-    description = "Contract plugin for netbox";
-    homepage = "https://github.com/mlebreuil/netbox-contract";
-    changelog = "https://github.com/mlebreuil/netbox-contract/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 01a0195abfd3..b20093bbc8e7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11080,7 +11080,7 @@ self: super: with self; {
     callPackage ../by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix
       { };
 
-  netbox-contract = callPackage ../development/python-modules/netbox-contract { };
+  netbox-contract = callPackage ../by-name/ne/netbox_4_5/plugins/netbox-contract/package.nix { };
 
   netbox-dns = callPackage ../development/python-modules/netbox-dns { };
 
