From: "1000101" <euai@euoi.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-spatial-lens: init at 0.7.0
Date: Tue, 01 Dec 2026 16:09:08 +0000
Message-ID: <596161.patch.866b5883e98a@nixpkgs.nixlore.dev>
In-Reply-To: <596161@nixpkgs.nixlore.dev>
References: <596161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596161/commits/866b5883e98a5fd85f77d9884aeec50f653a3fd5
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-spatial-lens/package.nix   | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-spatial-lens/package.nix

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-spatial-lens/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-spatial-lens/package.nix
new file mode 100644
index 000000000000..04e1ce0201ec
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-spatial-lens/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-spatial-lens";
+  version = "0.7.0";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "antoinekh";
+    repo = "netbox-spatial-lens";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XKWb1d/2VSo7RYs9TDZuuhVzrOj6AdwcHRptxVWxCio=";
+  };
+
+  build-system = [
+    setuptools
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
+    "netbox_spatial_lens"
+  ];
+
+  passthru.pluginName = "netbox_spatial_lens";
+
+  meta = {
+    description = "World map, floor plans and rack elevations for NetBox";
+    homepage = "https://github.com/antoinekh/netbox-spatial-lens";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ _1000101 ];
+    platforms = lib.platforms.linux;
+  };
+})
