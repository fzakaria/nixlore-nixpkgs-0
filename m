From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-notices: init at 1.3.0
Date: Fri, 18 Sep 2026 17:04:16 +0000
Message-ID: <564655.patch.e972c5f42e84@nixpkgs.nixlore.dev>
In-Reply-To: <564655@nixpkgs.nixlore.dev>
References: <564655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564655/commits/e972c5f42e843e5727655e741e1b1cd9f71ddf04
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox/plugins/netbox-notices/package.nix | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-notices/package.nix

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-notices/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-notices/package.nix
new file mode 100644
index 000000000000..076d06c227cb
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-notices/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  icalendar,
+  netbox,
+  python,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-notices";
+  version = "1.3.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jsenecal";
+    repo = "netbox-notices";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-He7F4DAkrrhjNorhJ8Aok8out0txvmtSbiZ4BzRVPWg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ icalendar ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+
+  pythonImportsCheck = [ "notices" ];
+
+  passthru.pluginName = "notices";
+
+  meta = {
+    description = "NetBox plugin to track maintenance and outage events against NetBox models";
+    homepage = "https://github.com/jsenecal/netbox-notices";
+    changelog = "https://github.com/jsenecal/netbox-notices/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.linux;
+  };
+})
