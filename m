From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-switch-cli: init at 5.0.1
Date: Mon, 16 Mar 2026 05:04:04 +0000
Message-ID: <500302.patch.34051069ac5c@nixpkgs.nixlore.dev>
In-Reply-To: <500302@nixpkgs.nixlore.dev>
References: <500302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500302/commits/34051069ac5cb8f8b7253c14e8f941577d066f8e
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Skoh <101289702+SkohTV@users.noreply.github.com>
---
 pkgs/by-name/cc/cc-switch-cli/package.nix | 57 +++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/cc/cc-switch-cli/package.nix

diff --git a/pkgs/by-name/cc/cc-switch-cli/package.nix b/pkgs/by-name/cc/cc-switch-cli/package.nix
new file mode 100644
index 000000000000..0ee1926e63a6
--- /dev/null
+++ b/pkgs/by-name/cc/cc-switch-cli/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  stdenv,
+  installShellFiles,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cc-switch-cli";
+  version = "5.0.1";
+
+  src = fetchFromGitHub {
+    owner = "SaladDay";
+    repo = "cc-switch-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JwtgT8cP+i7hsaB13o0PTDZJWvC3os1zWagMqmbffXk=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src-tauri";
+
+  cargoHash = "sha256-m70IR0IFUj8C48WcHgdCCtPwW/8KOxeDIqgG1bIcOpo=";
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd cc-switch \
+      --bash <($out/bin/cc-switch completions bash) \
+      --fish <($out/bin/cc-switch completions fish) \
+      --zsh <($out/bin/cc-switch completions zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  # rusqlite uses the "bundled" feature which compiles SQLite from source,
+  # so no system sqlite dependency is needed.
+
+  checkFlags = [
+    # Requires access to the system hostname, unavailable in the Nix build sandbox.
+    "--skip=detect_system_device_name_returns_some"
+    # Requires binding a network port, unavailable in the Nix build sandbox.
+    "--skip=reloading_app_state_does_not_recover_an_active_takeover_session"
+    # Invokes the install.sh script which downloads binaries from GitHub.
+    "--skip=install_script"
+  ];
+
+  meta = {
+    description = "Cross-platform CLI management tool for Claude Code, Codex, Gemini, and OpenCode";
+    homepage = "https://github.com/SaladDay/cc-switch-cli";
+    changelog = "https://github.com/SaladDay/cc-switch-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bryango ];
+    mainProgram = "cc-switch";
+    platforms = lib.platforms.unix;
+  };
+})
