From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netboxPlugins.netbox-kea: init at 2.0.0
Date: Sat, 15 Mar 2025 14:28:40 +0000
Message-ID: <390144.patch.c55707a02dfc@nixpkgs.nixlore.dev>
In-Reply-To: <390144@nixpkgs.nixlore.dev>
References: <390144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390144/commits/c55707a02dfc2c78057ebce8858da35c27b6ce70
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox_4_5/plugins/netbox-kea/package.nix | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-kea/package.nix

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-kea/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-kea/package.nix
new file mode 100644
index 000000000000..44283bde212a
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-kea/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  requests,
+  django,
+  netaddr,
+  psycopg2,
+  python,
+  netbox,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-kea";
+  version = "2.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "devon-mar";
+    repo = "netbox-kea";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Rlg2Ekyx/Z+Yby8QhQ8weH9oT/nVHO3Ca7K0jDn5iGs=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    requests
+    django
+    netaddr
+    psycopg2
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
+  pythonImportsCheck = [ "netbox_kea" ];
+
+  meta = {
+    description = "NetBox plugin to manage Kea DHCP leases";
+    homepage = "https://github.com/devon-mar/netbox-kea";
+    changelog = "https://github.com/devon-mar/netbox-kea/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
