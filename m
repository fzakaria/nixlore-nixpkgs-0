From: "Kevin Stone" <kevinastone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] sofka: init at 0.43.0
Date: Thu, 05 Feb 2026 16:52:37 +0000
Message-ID: <487343.patch.6296fa7a9638@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/6296fa7a96388a4de6eac837269e84d1db7f8dfc
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/so/sofka/package.nix | 75 +++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/so/sofka/package.nix

diff --git a/pkgs/by-name/so/sofka/package.nix b/pkgs/by-name/so/sofka/package.nix
new file mode 100644
index 000000000000..0fa72d4213aa
--- /dev/null
+++ b/pkgs/by-name/so/sofka/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  installShellFiles,
+  aws-lc,
+  zstd,
+  bashInteractive,
+  cacert,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sofka";
+  version = "0.43.0";
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "nklmilojevic";
+    repo = "sofka";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZBmEl8SvCCp5hYhOtORzxZMQtC0H+v/Aw/Fi51vwUlY=";
+  };
+
+  cargoHash = "sha256-3Xi7v3V5zd/MRQx7mv/wkPf3M2mKFOe4wqALEC0V/bU=";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
+
+  nativeCheckInputs = [
+    bashInteractive
+    cacert
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd sofka \
+      --bash <($out/bin/sofka completion bash) \
+      --fish <($out/bin/sofka completion fish) \
+      --zsh <($out/bin/sofka completion zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Kubernetes TUI, reimagined in Rust";
+    homepage = "https://github.com/nklmilojevic/sofka";
+    changelog = "https://github.com/nklmilojevic/sofka/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
+    maintainers = with lib.maintainers; [
+      kevinastone
+      jakuzure
+    ];
+    mainProgram = "sofka";
+    platforms = lib.platforms.unix;
+  };
+})
