From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetro-tui: init at 3.2.2
Date: Fri, 06 Mar 2026 16:00:29 +0000
Message-ID: <497257.patch.d42ccfeb0e82@nixpkgs.nixlore.dev>
In-Reply-To: <497257@nixpkgs.nixlore.dev>
References: <497257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497257/commits/d42ccfeb0e82e56f6ac14842c87d198add27b6b9
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/te/tetro-tui/package.nix | 35 +++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/te/tetro-tui/package.nix

diff --git a/pkgs/by-name/te/tetro-tui/package.nix b/pkgs/by-name/te/tetro-tui/package.nix
new file mode 100644
index 000000000000..9a932c769b73
--- /dev/null
+++ b/pkgs/by-name/te/tetro-tui/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tetro-tui";
+  version = "3.2.2";
+
+  src = fetchFromGitHub {
+    owner = "Strophox";
+    repo = "tetro-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XLqwY0xee92zmN37GKoBt6to66DH4d3iXbBB8MtEO88=";
+  };
+
+  cargoHash = "sha256-OMg7fquP/svsSobCVWM3nJjkF6xszQsw3uMv5jQIWw4=";
+
+  meta = {
+    description = "Terminal game where tetrominos fall and stack";
+    longDescription = ''
+      Tetro TUI is a terminal-based tetromino-stacking game with cross-platform
+      terminal rendering via Crossterm, extensive customization of gameplay and
+      appearance, and replay recording.
+    '';
+    homepage = "https://github.com/Strophox/tetro-tui";
+    changelog = "https://github.com/Strophox/tetro-tui/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sophronesis ];
+    mainProgram = "tetro-tui";
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
