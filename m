From: "Mathieu Bressolle Chataigner" <mathieu.chataigner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxker: fix the darwin help-panel test skips
Date: Sun, 15 Nov 2026 10:55:47 +0000
Message-ID: <588548.patch.1341d3a96d94@nixpkgs.nixlore.dev>
In-Reply-To: <588548@nixpkgs.nixlore.dev>
References: <588548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588548/commits/1341d3a96d94389e2ecb9304ccb068e7a4ae1058
X-GitHub-Login: mchataigner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.13 renamed two of the help-panel snapshot tests that fail on darwin
(the Alt key is labelled "Option" there), so the skips no longer matched
and the build fails on Hydra for aarch64-darwin since 0.13.0.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/ox/oxker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ox/oxker/package.nix b/pkgs/by-name/ox/oxker/package.nix
index 2f0a763c5679..cf4a56fe585f 100644
--- a/pkgs/by-name/ox/oxker/package.nix
+++ b/pkgs/by-name/ox/oxker/package.nix
@@ -22,8 +22,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # See https://github.com/mrjackwills/oxker/issues/73
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     "--skip=ui::draw_blocks::help::tests::test_draw_blocks_help_custom_keymap_one_definition"
-    "--skip=ui::draw_blocks::help::tests::test_draw_blocks_help_custom_keymap_two_definitions"
-    "--skip=ui::draw_blocks::help::tests::test_draw_blocks_help_one_and_two_definitions"
+    "--skip=ui::draw_blocks::help::tests::test_draw_blocks_help_custom_keymap_two_definition"
+    "--skip=ui::draw_blocks::help::tests::test_draw_blocks_help_custom_keymap_one_two_definition"
   ];
 
   passthru.updateScript = nix-update-script { };
