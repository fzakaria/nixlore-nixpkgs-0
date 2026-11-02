From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uad-cli: init at 1.3.1
Date: Mon, 02 Nov 2026 20:14:21 +0000
Message-ID: <582392.patch.0dd91b52b01a@nixpkgs.nixlore.dev>
In-Reply-To: <582392@nixpkgs.nixlore.dev>
References: <582392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582392/commits/0dd91b52b01a10added2f916915593086d33ef29
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/by-name/ua/uad-cli/package.nix | 56 +++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ua/uad-cli/package.nix

diff --git a/pkgs/by-name/ua/uad-cli/package.nix b/pkgs/by-name/ua/uad-cli/package.nix
new file mode 100644
index 000000000000..caa025c6d45d
--- /dev/null
+++ b/pkgs/by-name/ua/uad-cli/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  android-tools,
+  installShellFiles,
+  makeWrapper,
+  rustPlatform,
+  universal-android-debloater,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "uad-cli";
+  inherit (universal-android-debloater) version src cargoDeps;
+
+  __structuredAttrs = true;
+
+  cargoBuildFlags = [ "--package=uad-cli" ];
+  cargoTestFlags = [
+    "--package=uad-cli"
+    "--package=uad-core"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  postInstall = ''
+    wrapProgram $out/bin/uad --suffix PATH : ${lib.makeBinPath [ android-tools ]}
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for shell in bash fish zsh; do
+      $out/bin/uad completions "$shell" > "uad.$shell"
+      installShellCompletion --cmd uad --"$shell" "uad.$shell"
+    done
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    inherit (universal-android-debloater.meta)
+      changelog
+      homepage
+      license
+      platforms
+      ;
+    description = "Command-line interface for Universal Android Debloater";
+    maintainers = with lib.maintainers; [ iamanaws ];
+    mainProgram = "uad";
+  };
+}
