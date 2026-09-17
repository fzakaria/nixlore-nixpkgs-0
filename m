From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netboxPlugins.netbox-pathways: init at 0.2.2
Date: Thu, 17 Sep 2026 23:51:57 +0000
Message-ID: <564380.patch.24c3746bbced@nixpkgs.nixlore.dev>
In-Reply-To: <564380@nixpkgs.nixlore.dev>
References: <564380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564380/commits/24c3746bbced5d6fe1f74c1d462eadac386c5645
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-pathways/package.nix       | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-pathways/package.nix

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-pathways/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-pathways/package.nix
new file mode 100644
index 000000000000..6a0fbef35260
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-pathways/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  djangorestframework-gis,
+  networkx,
+  netbox,
+  python,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-pathways";
+  version = "0.2.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jsenecal";
+    repo = "netbox-pathways";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+XcoElTbAeCaHJfySwO1P84p+mtssZsW2bg5lwMfVD4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    djangorestframework-gis
+    networkx
+  ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+
+  pythonImportsCheck = [ "netbox_pathways" ];
+
+  passthru.pluginName = "netbox_pathways";
+
+  meta = {
+    description = "NetBox plugin for Fiber Management System: fiber cable management, splice planning, and circuit provisioning";
+    homepage = "https://jsenecal.github.io/netbox-pathways/";
+    changelog = "https://jsenecal.github.io/netbox-pathways/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.linux;
+  };
+})
