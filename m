From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] python3Packages.netbox-bgp: move to package set
Date: Fri, 01 May 2026 14:49:27 +0000
Message-ID: <515498.patch.757b56e071cc@nixpkgs.nixlore.dev>
In-Reply-To: <515498@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498/commits/757b56e071cc3f8ec2d0435b99b7e5589e3bf2b1
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox_4_5/plugins/netbox-bgp/package.nix | 42 +++++++++++++++++++
 .../python-modules/netbox-bgp/default.nix     | 42 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 43 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-bgp/package.nix
 delete mode 100644 pkgs/development/python-modules/netbox-bgp/default.nix

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-bgp/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-bgp/package.nix
new file mode 100644
index 000000000000..2e6d1d74bb19
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-bgp/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  pytestCheckHook,
+  python,
+}:
+
+buildPythonPackage rec {
+  pname = "netbox-bgp";
+  version = "0.18.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "netbox-community";
+    repo = "netbox-bgp";
+    tag = "v${version}";
+    hash = "sha256-CLvtu4Xhja1hU48uAF1aEMNInc3FiworYvgGykQtWV4=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+
+  pythonImportsCheck = [ "netbox_bgp" ];
+
+  meta = {
+    description = "NetBox plugin for BGP related objects documentation";
+    homepage = "https://github.com/netbox-community/netbox-bgp";
+    changelog = "https://github.com/netbox-community/netbox-bgp/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+}
diff --git a/pkgs/development/python-modules/netbox-bgp/default.nix b/pkgs/development/python-modules/netbox-bgp/default.nix
deleted file mode 100644
index 2e6d1d74bb19..000000000000
--- a/pkgs/development/python-modules/netbox-bgp/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  pytestCheckHook,
-  python,
-}:
-
-buildPythonPackage rec {
-  pname = "netbox-bgp";
-  version = "0.18.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-bgp";
-    tag = "v${version}";
-    hash = "sha256-CLvtu4Xhja1hU48uAF1aEMNInc3FiworYvgGykQtWV4=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-
-  pythonImportsCheck = [ "netbox_bgp" ];
-
-  meta = {
-    description = "NetBox plugin for BGP related objects documentation";
-    homepage = "https://github.com/netbox-community/netbox-bgp";
-    changelog = "https://github.com/netbox-community/netbox-bgp/releases/tag/${src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a12156d8229d..83a2e5645469 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11074,7 +11074,7 @@ self: super: with self; {
     callPackage ../by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
       { };
 
-  netbox-bgp = callPackage ../development/python-modules/netbox-bgp { };
+  netbox-bgp = callPackage ../by-name/ne/netbox_4_5/plugins/netbox-bgp/package.nix { };
 
   netbox-contextmenus = callPackage ../development/python-modules/netbox-contextmenus { };
 
