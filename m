From: "zjywill" <5440748+zjywill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dimcode: init at 0.1.0-alpha.29
Date: Thu, 26 Nov 2026 06:33:59 +0000
Message-ID: <593456.patch.417d88bb920e@nixpkgs.nixlore.dev>
In-Reply-To: <593456@nixpkgs.nixlore.dev>
References: <593456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593456/commits/417d88bb920e7877fc3e2cb8262c7c01d7ba8cc7
X-GitHub-Login: zjywill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amp-Thread-ID: https://ampcode.com/threads/T-01a2166b-8ea7-76e2-8a78-bae74bc63acb
Assisted-by: Amp (GPT-6.2 Sol)
---
 pkgs/by-name/di/dimcode/package.nix | 67 +++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/di/dimcode/package.nix

diff --git a/pkgs/by-name/di/dimcode/package.nix b/pkgs/by-name/di/dimcode/package.nix
new file mode 100644
index 000000000000..bda35f9273dc
--- /dev/null
+++ b/pkgs/by-name/di/dimcode/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  aws-lc,
+  fetchFromGitHub,
+  oniguruma,
+  pkg-config,
+  rustPackages_1_100,
+  sqlite,
+  stdenv,
+  versionCheckHook,
+}:
+
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dimcode";
+  version = "0.1.0-alpha.29";
+
+  src = fetchFromGitHub {
+    owner = "arcships";
+    repo = "dim";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-m3hZtCiVtgdNizARdV/gEvXNaAEYE3oJuG9Z2zUbhYo=";
+  };
+
+  cargoHash = "sha256-XA4akD1m1lPTjyQaprAPzzp4WRkX9/BSk/uANZaRDHY=";
+  cargoBuildFlags = [
+    "-p"
+    "dimcode"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    aws-lc
+    oniguruma
+    sqlite
+  ];
+
+  doCheck = false;
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  postInstall = ''
+    install -Dm644 LICENSE "$out/share/licenses/dimcode/LICENSE"
+    install -Dm644 NOTICE "$out/share/licenses/dimcode/NOTICE"
+    install -Dm644 vendor/grok-build/LICENSE "$out/share/licenses/dimcode/grok-build/LICENSE"
+    install -Dm644 vendor/grok-build/NOTICE "$out/share/licenses/dimcode/grok-build/NOTICE"
+    install -Dm644 vendor/grok-build/xai-ratatui-inline/NOTICE "$out/share/licenses/dimcode/grok-build/xai-ratatui-inline/NOTICE"
+    install -Dm644 vendor/grok-build/xai-ratatui-textarea/NOTICE "$out/share/licenses/dimcode/grok-build/xai-ratatui-textarea/NOTICE"
+  '';
+
+  meta = {
+    description = "Extensible coding agent and app server";
+    homepage = "https://github.com/arcships/dim";
+    changelog = "https://github.com/arcships/dim/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "dimcode";
+    maintainers = [ lib.maintainers.zjywill ];
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+  };
+})
