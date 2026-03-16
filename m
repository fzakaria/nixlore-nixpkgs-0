From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agent-of-empires: init at 0.16.1
Date: Mon, 16 Mar 2026 20:34:01 +0000
Message-ID: <500507.patch.e769e658c363@nixpkgs.nixlore.dev>
In-Reply-To: <500507@nixpkgs.nixlore.dev>
References: <500507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500507/commits/e769e658c363238bfa77e2ddcc7c0435f2fefe9b
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/ag/agent-of-empires/package.nix | 71 ++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/ag/agent-of-empires/package.nix

diff --git a/pkgs/by-name/ag/agent-of-empires/package.nix b/pkgs/by-name/ag/agent-of-empires/package.nix
new file mode 100644
index 000000000000..cc3df1f2e4d2
--- /dev/null
+++ b/pkgs/by-name/ag/agent-of-empires/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  cmake,
+  git,
+  openssl,
+  zlib,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "agent-of-empires";
+  version = "0.16.1";
+
+  src = fetchFromGitHub {
+    owner = "njbrake";
+    repo = "agent-of-empires";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MSvvGYvSi0dc7CAUI9ComAerptq8uEdE//3f03tC7S0=";
+  };
+
+  cargoHash = "sha256-wW8mnEUJ3LyzkeBFP3qdfwpuPsqIZmLOxi/lGIj5On8=";
+
+  cargoBuildFlags = [ "--package" "agent-of-empires" ];
+  cargoTestFlags = [ "--package" "agent-of-empires" ];
+
+  env.OPENSSL_NO_VENDOR = 1;
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+    cmake
+  ];
+
+  buildInputs = [
+    openssl
+    zlib
+  ];
+
+  nativeCheckInputs = [
+    git
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd aoe \
+      --bash <($out/bin/aoe completion bash) \
+      --fish <($out/bin/aoe completion fish) \
+      --zsh <($out/bin/aoe completion zsh)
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
+    description = "Terminal session manager for AI coding agents";
+    homepage = "https://github.com/njbrake/agent-of-empires";
+    changelog = "https://github.com/njbrake/agent-of-empires/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cpcloud ];
+    mainProgram = "aoe";
+  };
+})
