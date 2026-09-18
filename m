From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-facts: init at 0.1.1
Date: Fri, 18 Sep 2026 17:51:48 +0000
Message-ID: <564665.patch.7e75903c6b85@nixpkgs.nixlore.dev>
In-Reply-To: <564665@nixpkgs.nixlore.dev>
References: <564665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564665/commits/7e75903c6b8536fcdb3a1904c24fccbde29536bb
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox/plugins/netbox-facts/package.nix   | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-facts/package.nix

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-facts/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-facts/package.nix
new file mode 100644
index 000000000000..443cfcd8acd4
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-facts/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  napalm,
+  netbox,
+  python,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-facts";
+  version = "0.1.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jsenecal";
+    repo = "netbox-facts";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ljLQgAsyIYWTLrJRLg1AYOjThXnGUy52Maq8vcncdS8=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ napalm ];
+
+  pythonRelaxDeps = [ "requests" ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+
+  pythonImportsCheck = [ "netbox_facts" ];
+
+  passthru.pluginName = "netbox_facts";
+
+  meta = {
+    description = "NetBox plugin to gather operational facts about devices";
+    homepage = "https://github.com/jsenecal/netbox-facts";
+    changelog = "https://github.com/jsenecal/netbox-facts/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.linux;
+  };
+})
