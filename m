From: "Kyle Scudder" <kyle@kylescudder.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spotify-tui: init at 0.1.0-unstable-2026-11-02
Date: Mon, 02 Nov 2026 16:58:18 +0000
Message-ID: <582314.patch.04b538e072d5@nixpkgs.nixlore.dev>
In-Reply-To: <582314@nixpkgs.nixlore.dev>
References: <582314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582314/commits/04b538e072d56ead03a092464051c4c460c5c0c8
X-GitHub-Login: kylescudder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/sp/spotify-tui/package.nix | 52 +++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/sp/spotify-tui/package.nix

diff --git a/pkgs/by-name/sp/spotify-tui/package.nix b/pkgs/by-name/sp/spotify-tui/package.nix
new file mode 100644
index 000000000000..d0ca795990d2
--- /dev/null
+++ b/pkgs/by-name/sp/spotify-tui/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  dbus,
+  fetchFromGitHub,
+  makeWrapper,
+  rustPlatform,
+  spotifyd,
+  systemd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "spotify-tui";
+  version = "0.1.0-unstable-2026-11-02";
+
+  src = fetchFromGitHub {
+    owner = "kylescudder";
+    repo = "spotify-tui";
+    rev = "fb6f0193a9e1bb89384a3e9e59fa58163c66b172";
+    hash = "sha256-L1tyC1jLhKM8AK2XtM9y/VSyGG6GriIVL+bjqShQH58=";
+  };
+
+  cargoHash = "sha256-po+Nbj8wZKQN4Uz+GArrEPHf3Z9rXyzygNgQ/IpJDIk=";
+
+  # Shown by `spotify-tui --version`.
+  env.SPOTIFY_TUI_BUILD_REVISION = builtins.substring 0 7 finalAttrs.src.rev;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # The Linux playback adapter tests start a private D-Bus session.
+  nativeCheckInputs = [ dbus ];
+
+  postInstall = ''
+    install -Dm644 themes/*.toml -t $out/share/spotify-tui/themes
+    wrapProgram $out/bin/spotify-tui \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          spotifyd
+          systemd
+        ]
+      } \
+      --set-default SPOTIFY_TUI_SPOTIFYD ${lib.getExe spotifyd}
+  '';
+
+  meta = {
+    description = "Local-first terminal Spotify interface powered by spotifyd";
+    homepage = "https://github.com/kylescudder/spotify-tui";
+    license = lib.licenses.mit;
+    mainProgram = "spotify-tui";
+    maintainers = with lib.maintainers; [ kylescudder ];
+    platforms = lib.platforms.linux;
+  };
+})
