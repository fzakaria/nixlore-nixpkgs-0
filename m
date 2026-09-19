From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-sqids: init at 0.2.0
Date: Sat, 19 Sep 2026 13:18:55 +0000
Message-ID: <564917.patch.12e424e1f60f@nixpkgs.nixlore.dev>
In-Reply-To: <564917@nixpkgs.nixlore.dev>
References: <564917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564917/commits/12e424e1f60fa60174b07796a2928633d3ebe745
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox/plugins/netbox-sqids/package.nix   | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-sqids/package.nix

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-sqids/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-sqids/package.nix
new file mode 100644
index 000000000000..55c43c9fdd7f
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-sqids/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  sqids,
+  netbox,
+  python,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-sqids";
+  version = "0.2.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jsenecal";
+    repo = "netbox-sqids";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-B9BUjaKUqORlITbjiDYFetCaSx8lL0ECRU9yuPkoA0k=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ sqids ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+
+  pythonImportsCheck = [ "netbox_sqids" ];
+
+  passthru.pluginName = "netbox_sqids";
+
+  meta = {
+    description = "NetBox plugin for short, URL-safe, globally unique identifiers";
+    homepage = "https://github.com/jsenecal/netbox-sqids";
+    changelog = "https://github.com/jsenecal/netbox-sqids/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.linux;
+  };
+})
