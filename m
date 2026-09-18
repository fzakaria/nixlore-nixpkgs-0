From: "Ryan Housand" <rhousand@tryondirect.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leaf-markdown-viewer: init at 1.28.3
Date: Fri, 18 Sep 2026 16:45:59 +0000
Message-ID: <564648.patch.cf9eb8c2012e@nixpkgs.nixlore.dev>
In-Reply-To: <564648@nixpkgs.nixlore.dev>
References: <564648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564648/commits/cf9eb8c2012e06ec9b7bbe79227b08bce00748f5
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terminal Markdown previewer with a GUI-like experience: live watch
mode, file picker, syntax highlighting, and TOC navigation.

The attribute follows the upstream crate name; the installed binary
is `leaf`, exposed via meta.mainProgram.

https://github.com/RivoLink/leaf

Assisted-by: Claude Code (claude-opus-5)
---
 .../le/leaf-markdown-viewer/package.nix       | 70 +++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/le/leaf-markdown-viewer/package.nix

diff --git a/pkgs/by-name/le/leaf-markdown-viewer/package.nix b/pkgs/by-name/le/leaf-markdown-viewer/package.nix
new file mode 100644
index 000000000000..f4ff36f11f6d
--- /dev/null
+++ b/pkgs/by-name/le/leaf-markdown-viewer/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "leaf-markdown-viewer";
+  version = "1.28.3";
+
+  src = fetchFromGitHub {
+    owner = "RivoLink";
+    repo = "leaf";
+    tag = finalAttrs.version;
+    hash = "sha256-C37w35/PvokDEMaIwgSJ9GtAKkYRi1vNP7BfdTwTFCo=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-OaG6LXKG2kda/Q1/jEBtetUGaX7YC8KwgI+MAd3Q9yg=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # The config tests mutate the process-global LEAF_TAB_TITLE_LENGTH env var,
+  # so they race against each other when cargo runs tests in parallel threads.
+  dontUseCargoParallelTests = true;
+
+  # `leaf --update` downloads a release asset and overwrites its own binary,
+  # which cannot work from the read-only Nix store. Fail with a useful message
+  # rather than a permission error.
+  postPatch = ''
+    substituteInPlace src/main.rs \
+      --replace-fail "use update::run_update;" "" \
+      --replace-fail "        run_update()?;" '        bail!("leaf was installed through Nix; update it with your Nix configuration instead of `leaf --update`");'
+  '';
+
+  # Shipped as static files in completions/, so no need to run the built
+  # binary (keeps cross-compilation working).
+  postInstall = ''
+    installShellCompletion --cmd leaf \
+      --bash completions/leaf.bash \
+      --fish completions/leaf.fish \
+      --nushell completions/leaf.nu \
+      --zsh completions/leaf.zsh
+
+    # installShellFiles has no PowerShell support and pwsh has no autoload
+    # directory, so install by hand following the convention used by `tea`
+    # and `openlist`. Users dot-source it from their profile.
+    install -Dm644 completions/leaf.ps1 $out/share/powershell/leaf.Completion.ps1
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal Markdown previewer with a GUI-like experience";
+    homepage = "https://leaf.rivolink.mg";
+    changelog = "https://github.com/RivoLink/leaf/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rhousand ];
+    mainProgram = "leaf";
+    platforms = lib.platforms.unix;
+  };
+})
