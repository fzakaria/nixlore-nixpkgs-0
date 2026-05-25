From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] netboxPlugins.netbox-config-diff: init at 2.14.3
Date: Mon, 25 May 2026 11:01:49 +0000
Message-ID: <523959.patch.8e9b954603c0@nixpkgs.nixlore.dev>
In-Reply-To: <523959@nixpkgs.nixlore.dev>
References: <523959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523959/commits/8e9b954603c043af01f91cc979b2b4b09059f8dc
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-config-diff/package.nix    | 64 +++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-config-diff/package.nix

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-config-diff/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-config-diff/package.nix
new file mode 100644
index 000000000000..c46db5bcbd35
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-config-diff/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+  hier-config,
+  netutils,
+  scrapli,
+  scrapli-cfg,
+  scrapli-community,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-config-diff";
+  version = "2.14.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "miaow2";
+    repo = "netbox-config-diff";
+    tag = finalAttrs.version;
+    hash = "sha256-OREnrxfEJoAXpklYPkNYHruFWgK0WflpWQxoO7MIf2g=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = [ "scrapli" ];
+
+  pythonRelaxDeps = [
+    "hier-config"
+    "netutils"
+  ];
+
+  dependencies = [
+    hier-config
+    netutils
+    scrapli
+    scrapli-cfg
+    scrapli-community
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
+  pythonImportsCheck = [ "netbox_config_diff" ];
+
+  passthru.pluginName = "netbox_config_diff";
+
+  meta = {
+    description = "NetBox plugin to find diff, push rendered device configurations to devices and apply them";
+    homepage = "https://miaow2.github.io/netbox-config-diff/";
+    changelog = "https://github.com/miaow2/netbox-config-diff/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
