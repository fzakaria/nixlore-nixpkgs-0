From: "Jeffrey C. Ollie" <jeff@ocjtech.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] netbox_4_6.plugins.netbox-attachments: init at 11.2.3
Date: Tue, 09 Jun 2026 18:00:44 +0000
Message-ID: <530025.patch.45a405d235e5@nixpkgs.nixlore.dev>
In-Reply-To: <530025@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025/commits/45a405d235e5ebf25d1f225db0be376526a96c31
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-attachments/package.nix    | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-attachments/package.nix

diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-attachments/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-attachments/package.nix
new file mode 100644
index 000000000000..eff058bf72cc
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-attachments/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  python,
+  netbox,
+  django,
+  netaddr,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-attachments";
+  version = "11.2.3";
+  pyproject = true;
+
+  disabled = python.pythonVersion != netbox.python.pythonVersion;
+
+  src = fetchFromGitHub {
+    owner = "Kani999";
+    repo = "netbox-attachments";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zuRwUKYywiyIm7qvOUmbxYfct+ZR+GmaQ4oxf3gMVY4=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    netbox
+    django
+    netaddr
+  ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_attachments" ];
+
+  passthru.pluginName = "netbox_attachments";
+
+  meta = {
+    description = "Plugin to manage attachments for any model";
+    homepage = "https://github.com/Kani999/netbox-attachments";
+    changelog = "https://github.com/Kani999/netbox-attachments/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
