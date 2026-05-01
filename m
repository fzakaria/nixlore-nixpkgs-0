From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] python3Packages.netbox-napalm-plugin: move to package set
Date: Fri, 01 May 2026 14:49:34 +0000
Message-ID: <515498.patch.d766100bb8b8@nixpkgs.nixlore.dev>
In-Reply-To: <515498@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498/commits/d766100bb8b826f4e417d6c60a9fec95228d47ae
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-napalm-plugin/package.nix  | 53 +++++++++++++++++++
 .../netbox-napalm-plugin/default.nix          | 53 -------------------
 pkgs/top-level/python-packages.nix            |  4 +-
 3 files changed, 56 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix
 delete mode 100644 pkgs/development/python-modules/netbox-napalm-plugin/default.nix

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix
new file mode 100644
index 000000000000..3987de433e91
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+  napalm,
+  django,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-napalm-plugin";
+  version = "0.3.4";
+  pyproject = true;
+
+  disabled = python.pythonVersion != netbox.python.pythonVersion;
+
+  src = fetchFromGitHub {
+    owner = "netbox-community";
+    repo = "netbox-napalm-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PdX69SS0SAeUuN2zwcv54Ooih1hyR9a19e7sc5tJvuQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ napalm ];
+
+  nativeCheckInputs = [
+    netbox
+    django
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'napalm<5.0' 'napalm'
+  '';
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_napalm_plugin" ];
+
+  meta = {
+    description = "Netbox plugin for Napalm integration";
+    homepage = "https://github.com/netbox-community/netbox-napalm-plugin";
+    changelog = "https://github.com/netbox-community/netbox-napalm-plugin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/development/python-modules/netbox-napalm-plugin/default.nix b/pkgs/development/python-modules/netbox-napalm-plugin/default.nix
deleted file mode 100644
index 3987de433e91..000000000000
--- a/pkgs/development/python-modules/netbox-napalm-plugin/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-  napalm,
-  django,
-}:
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-napalm-plugin";
-  version = "0.3.4";
-  pyproject = true;
-
-  disabled = python.pythonVersion != netbox.python.pythonVersion;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-napalm-plugin";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-PdX69SS0SAeUuN2zwcv54Ooih1hyR9a19e7sc5tJvuQ=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ napalm ];
-
-  nativeCheckInputs = [
-    netbox
-    django
-  ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'napalm<5.0' 'napalm'
-  '';
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_napalm_plugin" ];
-
-  meta = {
-    description = "Netbox plugin for Napalm integration";
-    homepage = "https://github.com/netbox-community/netbox-napalm-plugin";
-    changelog = "https://github.com/netbox-community/netbox-napalm-plugin/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7ae6c3938b8..def41b4462ba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11094,7 +11094,9 @@ self: super: with self; {
     callPackage ../by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix
       { };
 
-  netbox-napalm-plugin = callPackage ../development/python-modules/netbox-napalm-plugin { };
+  netbox-napalm-plugin =
+    callPackage ../by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix
+      { };
 
   netbox-plugin-prometheus-sd =
     callPackage ../development/python-modules/netbox-plugin-prometheus-sd
