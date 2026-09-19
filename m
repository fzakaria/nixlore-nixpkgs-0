From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netboxPlugins.netbox-ceph: init at 0.0.1
Date: Sat, 19 Sep 2026 08:48:32 +0000
Message-ID: <564841.patch.7af23e8b7a4c@nixpkgs.nixlore.dev>
In-Reply-To: <564841@nixpkgs.nixlore.dev>
References: <564841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564841/commits/7af23e8b7a4c3d5d5218b1d8a9aefa93670ccbda
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox/plugins/netbox-ceph/package.nix | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-ceph/package.nix

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-ceph/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-ceph/package.nix
new file mode 100644
index 000000000000..bcf4c7329a3d
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-ceph/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  requests,
+}:
+let
+  inherit (netbox.plugins) netbox-proxbox;
+in
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-ceph";
+  version = "0.0.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "emersonfelipesp";
+    repo = "netbox-ceph";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pBxvGgsi+/MX9RgXi+IiSlICQ/X8LO6gB1zg1ZYhcgY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    netbox-proxbox
+    requests
+  ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_ceph" ];
+
+  passthru.pluginName = "netbox_ceph";
+
+  meta = {
+    description = "NetBox Plugin to support Proxmox Ceph";
+    homepage = "https://github.com/emersonfelipesp/netbox-ceph";
+    changelog = "https://github.com/emersonfelipesp/netbox-ceph/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
