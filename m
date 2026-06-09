From: "Jeffrey C. Ollie" <jeff@ocjtech.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] netbox_4_6.plugins.netbox-plugin-prometheus-sd: init at 2.0.0
Date: Tue, 09 Jun 2026 18:00:59 +0000
Message-ID: <530025.patch.91a42a817c31@nixpkgs.nixlore.dev>
In-Reply-To: <530025@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025/commits/91a42a817c3131f272021953968feead51354e1f
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox-plugin-prometheus-sd/package.nix   | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-plugin-prometheus-sd/package.nix

diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-plugin-prometheus-sd/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-plugin-prometheus-sd/package.nix
new file mode 100644
index 000000000000..3480a252638c
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-plugin-prometheus-sd/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  django,
+  netaddr,
+  netbox,
+  psycopg,
+}:
+
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-plugin-prometheus-sd";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "FlxPeters";
+    repo = "netbox-plugin-prometheus-sd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/TvpRRtyCNPmAuFk+wmcJldDniHEkV1t4Vvwa9Sl5eg=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    django
+    netaddr
+    psycopg # not specified in pyproject.toml, but required at import time
+  ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_prometheus_sd" ];
+
+  passthru.pluginName = "netbox_prometheus_sd";
+
+  meta = {
+    description = "Netbox plugin to provide Netbox entires to Prometheus HTTP service discovery";
+    homepage = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd";
+    changelog = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xanderio ];
+  };
+})
