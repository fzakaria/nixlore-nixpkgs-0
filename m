From: "Mr-Stoneman" <mrstoneman@sten.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zapp: init at 1.0.1
Date: Fri, 21 Aug 2026 14:58:20 +0000
Message-ID: <555087.patch.d5b3d094a1cb@nixpkgs.nixlore.dev>
In-Reply-To: <555087@nixpkgs.nixlore.dev>
References: <555087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555087/commits/d5b3d094a1cb85210b2b8a21e287f907ede4842d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11a88ed4561e3f078c468dd54a8d082000fd0c46)
---
 pkgs/by-name/za/zapp/package.nix | 49 ++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/za/zapp/package.nix

diff --git a/pkgs/by-name/za/zapp/package.nix b/pkgs/by-name/za/zapp/package.nix
new file mode 100644
index 000000000000..434e70381090
--- /dev/null
+++ b/pkgs/by-name/za/zapp/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  udev,
+  stdenv,
+  pkg-config,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zapp";
+  version = "1.0.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "zsa";
+    repo = "zapp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KhWL+SsN1z9qpxwHpaqRo3qAk7xAOHVkRAOa02Q2Myc=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    udev
+  ];
+
+  cargoHash = "sha256-gDyNwHrMdNQdKdr9RGfwFAU8IaUlGrlJxV0WClQ25JM=";
+  passthru.updateScript = nix-update-script { };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Flash ZSA keyboards from your terminal";
+    homepage = "https://github.com/zsa/zapp";
+    license = with lib.licenses; [
+      mit
+      commons-clause
+    ];
+    maintainers = with lib.maintainers; [ Mr-Stoneman ];
+    mainProgram = "zapp";
+  };
+})
