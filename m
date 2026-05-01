From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] python3Packages.netbox-plugin-prometheus-sd: move to package set
Date: Fri, 01 May 2026 14:49:35 +0000
Message-ID: <515498.patch.7c7ff92fe3c2@nixpkgs.nixlore.dev>
In-Reply-To: <515498@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498/commits/7c7ff92fe3c2e9d0da5b178106c4f9af52636dcd
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox-plugin-prometheus-sd/package.nix   | 56 +++++++++++++++++++
 .../netbox-plugin-prometheus-sd/default.nix   | 56 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 57 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
 delete mode 100644 pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
new file mode 100644
index 000000000000..88df9778b8e2
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  django,
+  netaddr,
+  netbox,
+  psycopg,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-plugin-prometheus-sd";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "FlxPeters";
+    repo = "netbox-plugin-prometheus-sd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2SVfWkw6/AkDihWp9chU8rTqLiSn9ax4uLaK1xydfGM=";
+  };
+
+  postPatch = ''
+    substituteInPlace netbox_prometheus_sd/__init__.py \
+      --replace-fail "from extras.plugins import PluginConfig" "from netbox.plugins import PluginConfig"
+  '';
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    django
+    netaddr
+    psycopg # not specified in pyproject.toml, but required at import time
+  ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_prometheus_sd" ];
+
+  meta = {
+    description = "Netbox plugin to provide Netbox entires to Prometheus HTTP service discovery";
+    homepage = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd";
+    changelog = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xanderio ];
+  };
+})
diff --git a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
deleted file mode 100644
index 88df9778b8e2..000000000000
--- a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  poetry-core,
-
-  # dependencies
-  django,
-  netaddr,
-  netbox,
-  psycopg,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-plugin-prometheus-sd";
-  version = "1.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "FlxPeters";
-    repo = "netbox-plugin-prometheus-sd";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-2SVfWkw6/AkDihWp9chU8rTqLiSn9ax4uLaK1xydfGM=";
-  };
-
-  postPatch = ''
-    substituteInPlace netbox_prometheus_sd/__init__.py \
-      --replace-fail "from extras.plugins import PluginConfig" "from netbox.plugins import PluginConfig"
-  '';
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    django
-    netaddr
-    psycopg # not specified in pyproject.toml, but required at import time
-  ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_prometheus_sd" ];
-
-  meta = {
-    description = "Netbox plugin to provide Netbox entires to Prometheus HTTP service discovery";
-    homepage = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd";
-    changelog = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ xanderio ];
-  };
-})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index def41b4462ba..9e91311e05d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11099,7 +11099,7 @@ self: super: with self; {
       { };
 
   netbox-plugin-prometheus-sd =
-    callPackage ../development/python-modules/netbox-plugin-prometheus-sd
+    callPackage ../by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
       { };
 
   netbox-qrcode = callPackage ../development/python-modules/netbox-qrcode { };
