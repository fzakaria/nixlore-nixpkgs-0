From: "William Fish" <william.michael.fish@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] walls: init at 0.13.4
Date: Tue, 11 Aug 2026 15:09:17 +0000
Message-ID: <551527.patch.b28b3a66aa9e@nixpkgs.nixlore.dev>
In-Reply-To: <551527@nixpkgs.nixlore.dev>
References: <551527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551527/commits/b28b3a66aa9e99382f00745b8f36df6cdc0e06bc
X-GitHub-Login: willfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a wallpaper manager (CLI, TUI, tray) with Wallhaven and local sources.
Built with buildRustPackage from the v0.13.4 tag under pkgs/by-name.

Linux + Darwin platforms; GTK/AppIndicator tray deps are Linux-only.
Includes __structuredAttrs for new by-name packaging requirements.

Issue: No ticket/issue
Assisted-by: OpenAI Codex (gpt-5.6-sol)
---
 pkgs/by-name/wa/walls/package.nix | 90 +++++++++++++++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/wa/walls/package.nix

diff --git a/pkgs/by-name/wa/walls/package.nix b/pkgs/by-name/wa/walls/package.nix
new file mode 100644
index 000000000000..e97641b060c6
--- /dev/null
+++ b/pkgs/by-name/wa/walls/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  xdg-terminal-exec,
+  gtk3,
+  gdk-pixbuf,
+  cairo,
+  pango,
+  glib,
+  atk,
+  libappindicator,
+  libdbusmenu-gtk3,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "walls";
+  version = "0.13.4";
+
+  src = fetchFromGitHub {
+    owner = "willfish";
+    repo = "walls";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6c4NdXGPsDFqlLLMH2BL0MpoQpZiLxJnWMzWKN1bO84=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-WZK3QkeBqDkH/5m9mqhyJQDKZoA6LfEuFbMRImJN4oQ=";
+
+  cargoBuildFlags = [
+    "-p"
+    "walls"
+    "-p"
+    "walls-tray"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    gtk3
+    gdk-pixbuf
+    cairo
+    pango
+    glib
+    atk
+    libappindicator
+    libdbusmenu-gtk3
+  ];
+
+  # PTY integration test is unreliable in the Nix build sandbox.
+  cargoTestFlags = [
+    "--workspace"
+    "--"
+    "--skip"
+    "tui_with_pty_exits_cleanly_on_quit"
+  ];
+
+  # Config/state paths expand under HOME; point at TMPDIR in the sandbox.
+  preCheck = ''
+    export HOME="$TMPDIR/walls-test-home"
+    mkdir -p "$HOME"
+  '';
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p $out/share/icons/hicolor/scalable/apps $out/share/applications
+    cp assets/icons/walls-tray.svg $out/share/icons/hicolor/scalable/apps/walls.svg
+    substitute assets/applications/walls.desktop.in $out/share/applications/walls.desktop \
+      --replace-fail '@walls@' "$out/bin/walls" \
+      --replace-fail '@xdg-terminal-exec@' "${lib.getExe xdg-terminal-exec}"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Wallpaper manager with Wallhaven sources, CLI/TUI, and tray";
+    homepage = "https://github.com/willfish/walls";
+    changelog = "https://github.com/willfish/walls/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ willfish ];
+    mainProgram = "walls";
+    # Upstream CI builds the flake package on x86_64/aarch64 Linux and Darwin
+    # (tray GTK deps are Linux-only; Darwin still produces walls + walls-tray).
+    # x86_64-darwin is dropped in nixpkgs 26.11; platforms.darwin is aarch64-only there.
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
