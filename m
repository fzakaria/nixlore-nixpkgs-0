From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.kms-securosys: init at 0.0.2
Date: Thu, 29 Oct 2026 00:58:21 +0000
Message-ID: <580327.patch.7b1d6a1a8bfc@nixpkgs.nixlore.dev>
In-Reply-To: <580327@nixpkgs.nixlore.dev>
References: <580327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580327/commits/7b1d6a1a8bfc45745c49e44e0442d7f51bfd5121
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 .../openbao/plugins/kms-securosys/package.nix | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/op/openbao/plugins/kms-securosys/package.nix

diff --git a/pkgs/by-name/op/openbao/plugins/kms-securosys/package.nix b/pkgs/by-name/op/openbao/plugins/kms-securosys/package.nix
new file mode 100644
index 000000000000..539ae904f9fd
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/kms-securosys/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "kms-securosys";
+  pluginType = "kms";
+  pluginName = "securosys-hsm";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "kms-securosys-v${finalAttrs.version}";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
+  };
+
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
+
+  meta = {
+    description = "OpenBao KMS plugin for Auto Unseal and External Keys via Securosys Primus HSM";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
