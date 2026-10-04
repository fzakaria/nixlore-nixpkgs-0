From: "David Carrero F-B" <dcarrero@colorvivo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mboxshell: init at 0.9.0
Date: Sun, 04 Oct 2026 18:48:15 +0000
Message-ID: <570241.patch.df717ccfff38@nixpkgs.nixlore.dev>
In-Reply-To: <570241@nixpkgs.nixlore.dev>
References: <570241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570241/commits/df717ccfff38b94238d3e28c3a7999567f42b456
X-GitHub-Login: dcarrero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/mb/mboxshell/package.nix | 59 +++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/mb/mboxshell/package.nix

diff --git a/pkgs/by-name/mb/mboxshell/package.nix b/pkgs/by-name/mb/mboxshell/package.nix
new file mode 100644
index 000000000000..fd9588353dc3
--- /dev/null
+++ b/pkgs/by-name/mb/mboxshell/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mboxshell";
+  version = "0.9.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dcarrero";
+    repo = "mboxshell";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yLjlLIjGIoP26zR7ZcyWxy2si97ExWAhbpzMZ49i384=";
+  };
+
+  cargoHash = "sha256-cRs8fd5womtL9+IJZhhpa9LucS1PvtiASIakaaH1ym8=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    $out/bin/mboxshell manpage > mboxshell.1
+    installManPage mboxshell.1
+
+    installShellCompletion --cmd mboxshell \
+      --bash <($out/bin/mboxshell completions bash) \
+      --fish <($out/bin/mboxshell completions fish) \
+      --zsh <($out/bin/mboxshell completions zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast terminal viewer for MBOX files of any size";
+    longDescription = ''
+      mboxshell opens, searches and exports MBOX mailboxes (Gmail Takeout,
+      Thunderbird, Apple Mail, Unix servers) from the terminal, streaming the
+      file so even 50 GB+ archives open quickly. It never modifies the source
+      mailbox. Includes a TUI with threading and a CLI for indexing, search,
+      statistics, export (EML, CSV, HTML, text, mbox, Maildir), attachment
+      extraction and merging.
+    '';
+    homepage = "https://github.com/dcarrero/mboxshell";
+    changelog = "https://github.com/dcarrero/mboxshell/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dcarrero ];
+    mainProgram = "mboxshell";
+  };
+})
