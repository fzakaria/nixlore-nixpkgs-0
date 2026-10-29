From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.secrets-ldap: init at 0.1.1
Date: Thu, 29 Oct 2026 00:57:41 +0000
Message-ID: <580325.patch.b4976146e278@nixpkgs.nixlore.dev>
In-Reply-To: <580325@nixpkgs.nixlore.dev>
References: <580325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580325/commits/b4976146e27865631c661bd866e005a05417e952
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 .../openbao/plugins/secrets-ldap/package.nix  | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/op/openbao/plugins/secrets-ldap/package.nix

diff --git a/pkgs/by-name/op/openbao/plugins/secrets-ldap/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-ldap/package.nix
new file mode 100644
index 000000000000..5619495d2d78
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/secrets-ldap/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "secrets-ldap";
+  pluginType = "secret";
+  pluginName = "ldap";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "secrets-ldap-v${finalAttrs.version}";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
+  };
+
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
+
+  meta = {
+    description = "OpenBao secrets plugin to generate and manage LDAP credentials";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
