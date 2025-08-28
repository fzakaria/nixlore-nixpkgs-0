From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rv: init at 0.1.0
Date: Thu, 28 Aug 2025 13:33:45 +0000
Message-ID: <437912.patch.14c01b41e911@nixpkgs.nixlore.dev>
In-Reply-To: <437912@nixpkgs.nixlore.dev>
References: <437912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437912/commits/14c01b41e911e359be3fab97d2cef157600e0ebc
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Note: https://github.com/spinel-coop/rv/releases/tag/v0.1.0
---
 pkgs/by-name/rv/rv/package.nix | 70 ++++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/rv/rv/package.nix

diff --git a/pkgs/by-name/rv/rv/package.nix b/pkgs/by-name/rv/rv/package.nix
new file mode 100644
index 000000000000..f08d9d1b45c8
--- /dev/null
+++ b/pkgs/by-name/rv/rv/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rv";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "spinel-coop";
+    repo = "rv";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DldUsSaVya5LD+0AHSlZXbJ05SNcew+7ryM3PlAMZEk=";
+  };
+
+  cargoHash = "sha256-yg9zW2keIQwdi0ky0JQ2MnKb+7GqYLUzbHM4ckAQVDQ=";
+
+  cargoBuildFlags = [
+    "--all-features"
+  ];
+
+  cargoTestFlags = [
+    "--all-features"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  # Skip integration tests requiring pre-built Ruby executables.
+  checkFlags = [
+    "--skip=ruby::find_test::"
+    "--skip=ruby::list_test::"
+    "--skip=shell::env_test::"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Ruby version manager";
+    homepage = "https://github.com/spinel-coop/rv";
+    changelog = "https://github.com/spinel-coop/rv/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit # or
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      kachick
+    ];
+    mainProgram = "rv";
+  };
+})
