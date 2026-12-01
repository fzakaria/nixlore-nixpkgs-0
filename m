From: "1000101" <euai@euoi.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netboxPlugins.netbox-vcenter-server: init at 0.9.3
Date: Tue, 01 Dec 2026 16:07:40 +0000
Message-ID: <596159.patch.044cdeaada1f@nixpkgs.nixlore.dev>
In-Reply-To: <596159@nixpkgs.nixlore.dev>
References: <596159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596159/commits/044cdeaada1f84efbc201f8375f9074ae854f808
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-vcenter-server/package.nix | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-vcenter-server/package.nix

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-vcenter-server/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-vcenter-server/package.nix
new file mode 100644
index 000000000000..5f8fa93e279c
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-vcenter-server/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  pyvmomi,
+  netbox,
+  python,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-vcenter-server";
+  version = "0.9.3";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sieteunoseis";
+    repo = "netbox-vcenter-server";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-qOD1jO2t5qrTRzhUjBvPe17JLgfbOHz04S6VGEEGx50=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    pyvmomi
+  ];
+
+  nativeCheckInputs = [
+    netbox
+  ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+
+  pythonImportsCheck = [
+    "netbox_vcenter"
+  ];
+
+  passthru.pluginName = "netbox_vcenter";
+
+  meta = {
+    description = "NetBox plugin for viewing and importing VMs from VMware vCenter";
+    homepage = "https://github.com/sieteunoseis/netbox-vcenter-server";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ _1000101 ];
+    platforms = lib.platforms.linux;
+  };
+})
