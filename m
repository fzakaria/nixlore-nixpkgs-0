From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-cable-labels: init at 0.1.0
Date: Fri, 18 Sep 2026 16:59:23 +0000
Message-ID: <564653.patch.a042edd23a6c@nixpkgs.nixlore.dev>
In-Reply-To: <564653@nixpkgs.nixlore.dev>
References: <564653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564653/commits/a042edd23a6c3109d73ec8a2537d53654a642661
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-cable-labels/package.nix   | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-cable-labels/package.nix

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-cable-labels/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-cable-labels/package.nix
new file mode 100644
index 000000000000..0df2c8b9bebb
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-cable-labels/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-cable-labels";
+  version = "0.1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jsenecal";
+    repo = "netbox-cable-labels";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aTZXCHRyumfYk50bc0rFiDGscZt1n+fsW2uYZAkZwOQ=";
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
+  pythonImportsCheck = [ "netbox_cable_labels" ];
+
+  passthru.pluginName = "netbox_cable_labels";
+
+  meta = {
+    description = "NetBox plugin for automated label generated based on a user defined template";
+    homepage = "https://github.com/jsenecal/netbox-cable-labels";
+    changelog = "https://github.com/jsenecal/netbox-cable-labels/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.linux;
+  };
+})
