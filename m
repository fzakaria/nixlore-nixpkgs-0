From: "Jeffrey C. Ollie" <jeff@ocjtech.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] netbox_4_6.plugins.netbox-floorplan-plugin: init at 0.9.2
Date: Tue, 09 Jun 2026 18:00:53 +0000
Message-ID: <530025.patch.18ed2cfc6201@nixpkgs.nixlore.dev>
In-Reply-To: <530025@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025/commits/18ed2cfc62010d84b9d67c373019f3853b6e8fcd
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox-floorplan-plugin/package.nix       | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-floorplan-plugin/package.nix

diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-floorplan-plugin/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-floorplan-plugin/package.nix
new file mode 100644
index 000000000000..ee15b3fe9501
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-floorplan-plugin/package.nix
@@ -0,0 +1,51 @@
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
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-floorplan-plugin";
+  version = "0.9.2";
+  pyproject = true;
+
+  disabled = python.pythonVersion != netbox.python.pythonVersion;
+
+  src = fetchFromGitHub {
+    owner = "netbox-community";
+    repo = "netbox-floorplan-plugin";
+    tag = finalAttrs.version;
+    hash = "sha256-I7cz0IONU+RESCA8C57Yxg5ieheryZ31ed9N9OxSeLA=";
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
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_floorplan" ];
+
+  passthru.pluginName = "netbox_floorplan";
+
+  meta = {
+    description = "Netbox plugin providing floorplan mapping capability for locations and sites";
+    homepage = "https://github.com/netbox-community/netbox-floorplan-plugin";
+    changelog = "https://github.com/netbox-community/netbox-floorplan-plugin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ cobalt ];
+  };
+})
