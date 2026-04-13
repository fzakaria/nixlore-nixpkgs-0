From: "Lukas Beierlieb" <lukas.beierlieb@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] usbvfiod: init at 0.1.0
Date: Mon, 13 Apr 2026 14:16:57 +0000
Message-ID: <509586.patch.2f768e9ab005@nixpkgs.nixlore.dev>
In-Reply-To: <509586@nixpkgs.nixlore.dev>
References: <509586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509586/commits/2f768e9ab005933ffc92171b57d23880e415b8ad
X-GitHub-Login: lbeierlieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbvfiod/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/us/usbvfiod/package.nix

diff --git a/pkgs/by-name/us/usbvfiod/package.nix b/pkgs/by-name/us/usbvfiod/package.nix
new file mode 100644
index 000000000000..db6f8ffc2ecb
--- /dev/null
+++ b/pkgs/by-name/us/usbvfiod/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "usbvfiod";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "cyberus-technology";
+    repo = "usbvfiod";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-SG5S0wRue/G31XuR2D8xFrbAIhWG3rl+aNjEnhZ7dmI=";
+  };
+
+  cargoHash = "sha256-nTNUC7Tiib2wWYC1g7S1W7wgIkqZLTN8aKUKjpgZlqo=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/cloud-hypervisor/cloud-hypervisor";
+    description = "A tool for USB device pass-through using the vfio-user protocol.";
+    changelog = "https://github.com/cyberus-technology/usb/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    mainProgram = "usbvfiod";
+    maintainers = with lib.maintainers; [
+      lbeierlieb
+    ];
+    platforms = [
+      "aarch64-linux"
+      "riscv64-linux"
+      "x86_64-linux"
+    ];
+  };
+})
