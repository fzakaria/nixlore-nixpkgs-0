From: "Jeffrey C. Ollie" <jeff@ocjtech.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] netbox_4_6.plugins.netbox-config-backup: init at 2.2.2
Date: Tue, 09 Jun 2026 18:00:46 +0000
Message-ID: <530025.patch.6738259dd365@nixpkgs.nixlore.dev>
In-Reply-To: <530025@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025/commits/6738259dd365d4eddec9cad5d19915d7aea26d80
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-config-backup/package.nix  | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-config-backup/package.nix

diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-config-backup/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-config-backup/package.nix
new file mode 100644
index 000000000000..7ac13e79d45f
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-config-backup/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+  netbox-napalm-plugin,
+  pydriller,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-config-backup";
+  version = "2.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DanSheps";
+    repo = "netbox-config-backup";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PT7/RCpB7SAinQ8McQV59b9ouqqUSoEqEj0ultL37cs=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = [ "uuid" ]; # python builtin
+
+  dependencies = [
+    netbox-napalm-plugin
+    pydriller
+  ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_config_backup" ];
+
+  passthru.pluginName = "netbox_config_backup";
+
+  meta = {
+    description = "NetBox plugin for configuration backups using napalm";
+    homepage = "https://github.com/DanSheps/netbox-config-backup";
+    changelog = "https://github.com/DanSheps/netbox-config-backup/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
