From: "Jeffrey C. Ollie" <jeff@ocjtech.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] netbox_4_6.plugins.netbox-contextmenus: init at 1.4.14
Date: Tue, 09 Jun 2026 18:00:47 +0000
Message-ID: <530025.patch.3ebf2048de34@nixpkgs.nixlore.dev>
In-Reply-To: <530025@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025/commits/3ebf2048de34b2f6f0e5f081b6718308ca92b0db
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-contextmenus/package.nix   | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-contextmenus/package.nix

diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-contextmenus/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-contextmenus/package.nix
new file mode 100644
index 000000000000..8fb8565f6e3d
--- /dev/null
+++ b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-contextmenus/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-contextmenus";
+  version = "1.4.14";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PieterL75";
+    repo = "netbox_contextmenus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YqyxZaHKXhMLDdBTAAKQsCBBSXikxBgcOvXEfa6f+0Y=";
+  };
+
+  build-system = [ setuptools ];
+
+  # pythonImportsCheck fails due to improperly configured django app
+
+  passthru.pluginName = "netbox_contextmenus";
+
+  meta = {
+    description = "Netbox plugin to add context buttons to the links, making navigating less clicky";
+    homepage = "https://github.com/PieterL75/netbox_contextmenus/";
+    changelog = "https://github.com/PieterL75/netbox_contextmenus/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
