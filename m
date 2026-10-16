From: =?utf-8?q?Agust=C3=ADn_Rojas?= <88162822+agustinrojas1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whykey: init at 2.4.0
Date: Fri, 16 Oct 2026 12:44:29 +0000
Message-ID: <574829.patch.7782ddebbfea@nixpkgs.nixlore.dev>
In-Reply-To: <574829@nixpkgs.nixlore.dev>
References: <574829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574829/commits/7782ddebbfea3024d1a400632dfcdb057eae6784
X-GitHub-Login: agustinrojas1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whykey explains where a key combination is handled on Linux: which layer
(remapper, compositor or window manager, terminal, TTY, input method,
multiplexer, application) takes it, and the file and line that bind it.

https://github.com/agustinrojas1/whykey

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/wh/whykey/package.nix | 65 ++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/wh/whykey/package.nix

diff --git a/pkgs/by-name/wh/whykey/package.nix b/pkgs/by-name/wh/whykey/package.nix
new file mode 100644
index 000000000000..6cadc382e3b2
--- /dev/null
+++ b/pkgs/by-name/wh/whykey/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  python3,
+  util-linux,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "whykey";
+  version = "2.4.0";
+
+  src = fetchFromGitHub {
+    owner = "agustinrojas1";
+    repo = "whykey";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-grcCXr12UvBWQuTxiKBwWn4p7NDKsgfnLaUaBWBIM7I=";
+  };
+
+  cargoHash = "sha256-tjQx88IIAm+f2bvba1zRolqcWeutfKPTr4j1I8ynqWM=";
+
+  # The editor extensions and their test fixtures are `#!/usr/bin/env python3`
+  # scripts; the tests run them, and the installed extensions need python3.
+  postPatch = ''
+    patchShebangs extensions tests/fixtures
+  '';
+
+  nativeBuildInputs = [ installShellFiles ];
+  buildInputs = [ python3 ];
+  nativeCheckInputs = [
+    python3
+    util-linux
+  ];
+
+  checkFlags = [
+    # Spawns `sleep` with argv[0] set to `vim`, which the multi-call coreutils
+    # binary rejects as an unknown program.
+    "--skip=layers::application::tests::unmapped_vim_keeps_the_key_flowing_as_uncertain"
+  ];
+
+  postInstall = ''
+    install -Dm755 extensions/whykey-nvim extensions/whykey-vscode extensions/whykey-emacs -t $out/bin
+    # whykey-vscode looks for its defaults table in ../share/whykey.
+    install -Dm644 extensions/whykey-vscode-defaults.json -t $out/share/whykey
+    installManPage whykey.1
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Explain where a Linux key combination is handled";
+    homepage = "https://github.com/agustinrojas1/whykey";
+    changelog = "https://github.com/agustinrojas1/whykey/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ agustinrojas1 ];
+    mainProgram = "whykey";
+    platforms = lib.platforms.linux;
+  };
+})
