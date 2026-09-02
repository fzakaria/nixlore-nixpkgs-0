From: "Hugo Renard" <hugo.renard@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] pigeons: init 0.2.1
Date: Wed, 02 Sep 2026 23:15:54 +0000
Message-ID: <559318.patch.cdd4a2dfef89@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/cdd4a2dfef89d08b1fc48313427e8cf5f52dfda5
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pigeons/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/pi/pigeons/package.nix

diff --git a/pkgs/by-name/pi/pigeons/package.nix b/pkgs/by-name/pi/pigeons/package.nix
new file mode 100644
index 000000000000..cf8c08e02291
--- /dev/null
+++ b/pkgs/by-name/pi/pigeons/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pigeons";
+  version = "0.2.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "n0-computer";
+    repo = "pigeons";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dig5bYAxPPOM8YFR0IE9LCQqP/tF7J5FkPlWE9Zx4DA=";
+  };
+
+  cargoHash = "sha256-0fYPpP/pFtlG3Ws+nI1PWOcv1jbVQ1bERL439dCFDgA=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Connect to any machine behind a NAT or firewall with plain SSH";
+    homepage = "https://pigeons.computer";
+    license = lib.licenses.OR [
+      lib.licenses.asl20
+      lib.licenses.mit
+    ];
+    maintainers = with lib.maintainers; [ hougo ];
+    mainProgram = "pigeons";
+  };
+})
