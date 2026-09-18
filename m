From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netboxPlugins.netbox-rir-manager: init at 0.4.0
Date: Fri, 18 Sep 2026 17:44:54 +0000
Message-ID: <564663.patch.b7c426bd15be@nixpkgs.nixlore.dev>
In-Reply-To: <564663@nixpkgs.nixlore.dev>
References: <564663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564663/commits/b7c426bd15be3e1aed115ad0ee05c49a8395f9a2
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-rir-manager/package.nix    | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-rir-manager/package.nix

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-rir-manager/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-rir-manager/package.nix
new file mode 100644
index 000000000000..cc6905fb7457
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-rir-manager/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pyregrws,
+  tenacity,
+  geopy,
+  pycountry,
+  netbox,
+  python,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-rir-manager";
+  version = "0.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jsenecal";
+    repo = "netbox-rir-manager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-f92BI1ziFSpUbtfs3kw7iOhCcLE5iU9Dsv7L/+1nHrc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyregrws
+    tenacity
+    geopy
+    pycountry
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
+  pythonImportsCheck = [ "netbox_rir_manager" ];
+
+  passthru.pluginName = "netbox_rir_manager";
+
+  meta = {
+    description = "NetBox plugin for managing RIR (ARIN, RIPE, etc.) resources";
+    homepage = "https://github.com/jsenecal/netbox-rir-manager";
+    changelog = "https://github.com/jsenecal/netbox-rir-manager/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.linux;
+  };
+})
