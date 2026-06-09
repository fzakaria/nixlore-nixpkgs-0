From: "Jeffrey C. Ollie" <jeff@ocjtech.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] netbox_4_6.plugins.netbox-security: init at 1.5.10
Date: Tue, 09 Jun 2026 18:01:04 +0000
Message-ID: <530025.patch.8d1b9fe793b7@nixpkgs.nixlore.dev>
In-Reply-To: <530025@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025/commits/8d1b9fe793b7b75d0ef3df751b29b7889526abc0
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-security/package.nix       | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-security/package.nix

diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-security/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-security/package.nix
new file mode 100644
index 000000000000..ea2c490b0c57
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-security/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-security";
+  version = "1.5.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "andy-shady-org";
+    repo = "netbox-security";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DOutzFIF/ey2o9M3sb15rmbGJyzsTXfiwC5Rqks8vxc=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_security" ];
+
+  passthru.pluginName = "netbox_security";
+
+  meta = {
+    description = "NetBox plugin covering various security and NAT related models";
+    homepage = "https://github.com/andy-shady-org/netbox-security";
+    changelog = "https://github.com/andy-shady-org/netbox-security/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
