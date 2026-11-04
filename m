From: "Marvin von Rappard" <marvin@von-rappard.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mmux: init at 0.13.18
Date: Wed, 04 Nov 2026 19:53:50 +0000
Message-ID: <583302.patch.ebb2874ddf16@nixpkgs.nixlore.dev>
In-Reply-To: <583302@nixpkgs.nixlore.dev>
References: <583302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583302/commits/ebb2874ddf16b43846ecd91246655e23fe15733d
X-GitHub-Login: marvinvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Claude-Session: https://claude.ai/code/session_01JyHejJ63uBwfvxxoeNGKaD
---
 pkgs/by-name/mm/mmux/package.nix | 57 ++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/mm/mmux/package.nix

diff --git a/pkgs/by-name/mm/mmux/package.nix b/pkgs/by-name/mm/mmux/package.nix
new file mode 100644
index 000000000000..f98947e18136
--- /dev/null
+++ b/pkgs/by-name/mm/mmux/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  gitMinimal,
+  tmux,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mmux";
+  version = "0.13.18";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "marvinvr";
+    repo = "mmux";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oMpnFA6BgYadhWrS/gPuJQcrVt8lhrmP7RNJNTMFQ8c=";
+  };
+
+  cargoHash = "sha256-P4y0lBRSuULa5ieFet9si5Ugi6/g2U6f5cfCbW2BgFo=";
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  # mmux runs everything inside a tmux session and shells out to git for its
+  # git panel. Suffix so a tmux/git already on the user's PATH takes precedence.
+  postInstall = ''
+    wrapProgram $out/bin/mmux \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          gitMinimal
+          tmux
+        ]
+      }
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Persistent terminal multiplexer for AI coding agents and dev processes";
+    homepage = "https://mmux.org";
+    changelog = "https://github.com/marvinvr/mmux/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ marvinvr ];
+    mainProgram = "mmux";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
