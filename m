From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-peering-manager: init at 0.3.1
Date: Wed, 10 Jun 2026 20:42:06 +0000
Message-ID: <530507.patch.30877ba22366@nixpkgs.nixlore.dev>
In-Reply-To: <530507@nixpkgs.nixlore.dev>
References: <530507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530507/commits/30877ba223669242c8f79986d0b7af22142a380d
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox-peering-manager/package.nix        | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-peering-manager/package.nix

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-peering-manager/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-peering-manager/package.nix
new file mode 100644
index 000000000000..8248fa92c48b
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-peering-manager/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  httpx,
+  tenacity,
+  netbox,
+  python,
+}:
+let
+  inherit (netbox.plugins) netbox-routing;
+in
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-peering-manager";
+  version = "0.3.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jsenecal";
+    repo = "netbox-peering-manager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+sgQo2ahFHNNfSK8MTT75BbFTgf4GqFRxF9DZtBu2yI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    netbox-routing
+    tenacity
+    httpx
+  ];
+
+  pythonRelaxDeps = [ "netbox-routing" ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+
+  pythonImportsCheck = [ "netbox_peering_manager" ];
+
+  passthru.pluginName = "netbox_peering_manager";
+
+  meta = {
+    description = "NetBox plugin for BGP Peering and related objects documentation";
+    homepage = "https://jsenecal.github.io/netbox-peering-manager/";
+    changelog = "https://github.com/jsenecal/netbox-peering-manager/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.linux;
+  };
+})
