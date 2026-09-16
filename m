From: "Yannik Tausch" <dev@ytausch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] diffle: init at 0.5.5
Date: Wed, 16 Sep 2026 14:01:52 +0000
Message-ID: <563908.patch.d22a173d49eb@nixpkgs.nixlore.dev>
In-Reply-To: <563908@nixpkgs.nixlore.dev>
References: <563908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563908/commits/d22a173d49eb5a67cc5106b877ebd8148033f6aa
X-GitHub-Login: ytausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (DeepSeek 4.1 Flash)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/di/diffle/package.nix | 101 +++++++++++++++++++++++++++++
 1 file changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/di/diffle/package.nix

diff --git a/pkgs/by-name/di/diffle/package.nix b/pkgs/by-name/di/diffle/package.nix
new file mode 100644
index 000000000000..ae6145cb5ae1
--- /dev/null
+++ b/pkgs/by-name/di/diffle/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  aws-lc,
+  cacert,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  gitMinimal,
+  installShellFiles,
+  makeBinaryWrapper,
+  nix-update-script,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  stdenv,
+  versionCheckHook,
+  xdg-utils,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "diffle";
+  version = "0.5.5";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "moritzwilksch";
+    repo = "diffle";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pWqNaioEUPdXKznKCVUp00++jCrujbXhDt8ExxI89Ks=";
+  };
+
+  cargoHash = "sha256-af4rWGIw61LeGb5lYdEZ7CflUju63jdAD1XDAlsLPxM=";
+
+  # The Rust binary embeds the browser client, which is built with npm.
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-9K/2AZId6+vClw9lVXwG7jbm8hLDCbHfeWxez619GW0=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+  ];
+
+  buildInputs = [ aws-lc ];
+
+  preBuild = ''
+    npm run build
+  '';
+
+  postInstall =
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd diffle \
+        --bash <($out/bin/diffle completion --shell bash) \
+        --fish <($out/bin/diffle completion --shell fish) \
+        --zsh <($out/bin/diffle completion --shell zsh)
+    ''
+    # `diffle` opens the browser with `xdg-open` on Linux and `open` on Darwin,
+    # where it ships with the system. Git itself runs in-process.
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapProgram $out/bin/diffle --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+    '';
+
+  # The test suites build real repositories with `git`. Building an HTTP
+  # client loads the system's CA certificates, which the sandbox lacks.
+  nativeCheckInputs = [
+    cacert
+    gitMinimal
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  # The watcher tests use FSEvents, which the Darwin sandbox blocks by default.
+  sandboxProfile = ''
+    (allow mach-lookup (global-name "com.apple.FSEvents"))
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Local Git diff reviewer in the browser";
+    homepage = "https://diffle.app";
+    changelog = "https://github.com/moritzwilksch/diffle/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      i-al-istannen
+      pavelzw
+      ytausch
+    ];
+    mainProgram = "diffle";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
