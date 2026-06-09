From: "Jeffrey C. Ollie" <jeff@ocjtech.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] netbox_4_6.plugins.netbox-routing: init at 0.4.3
Date: Tue, 09 Jun 2026 18:01:02 +0000
Message-ID: <530025.patch.018c7c7270cc@nixpkgs.nixlore.dev>
In-Reply-To: <530025@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025/commits/018c7c7270ccda9b38561f274f10f8ca8e9890ca
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-routing/package.nix        | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-routing/package.nix

diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-routing/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-routing/package.nix
new file mode 100644
index 000000000000..76f3da9f2291
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-routing/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+  django-polymorphic,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-routing";
+  version = "0.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DanSheps";
+    repo = "netbox-routing";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3biANhaAi3uRtaXnAw4i6nWnHkARkkBVqyBHLXIMOdA=";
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
+  pythonImportsCheck = [ "netbox_routing" ];
+
+  dependencies = [ django-polymorphic ];
+
+  passthru.pluginName = "netbox_routing";
+
+  meta = {
+    description = "NetBox plugin for tracking all kinds of routing information";
+    homepage = "https://github.com/DanSheps/netbox-routing";
+    changelog = "https://github.com/DanSheps/netbox-routing/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ benley ];
+  };
+})
