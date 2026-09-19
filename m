From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netboxPlugins.netbox-proxbox: init at 0.0.18
Date: Sat, 19 Sep 2026 08:48:31 +0000
Message-ID: <564841.patch.af72fcf1298f@nixpkgs.nixlore.dev>
In-Reply-To: <564841@nixpkgs.nixlore.dev>
References: <564841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564841/commits/af72fcf1298fcaa193879d04eb907d2d4361a654
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will be removed from this PR once merged https://github.com/NixOS/nixpkgs/pull/374518
---
 .../netbox/plugins/netbox-proxbox/package.nix | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-proxbox/package.nix

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-proxbox/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-proxbox/package.nix
new file mode 100644
index 000000000000..6af78abb5413
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-proxbox/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pandantic,
+  websockets,
+  netbox,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-proxbox";
+  version = "0.0.18";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "emersonfelipesp";
+    repo = "netbox-proxbox";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZICFFEcVAnBeZyg82691duHvtQaUnB//LdTd9U0wgcw=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    pandantic
+    websockets
+  ];
+
+  pythonRelaxDeps = [ "pydantic" ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_proxbox" ];
+
+  passthru.pluginName = "netbox_proxbox";
+
+  meta = {
+    description = "Netbox Plugin for integration between Proxmox and Netbox";
+    homepage = "https://emersonfelipesp.com/netbox-proxbox";
+    changelog = "https://github.com/emersonfelipesp/netbox-proxbox/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
