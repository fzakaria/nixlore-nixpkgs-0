From: "Patrick Hobusch" <patrick@hobusch.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/67] vscode-extensions.anthropic.claude-code: Bundle Claude Code CLI
Date: Wed, 06 May 2026 07:41:00 +0000
Message-ID: <517170.patch.3d0f02d09224@nixpkgs.nixlore.dev>
In-Reply-To: <517170@nixpkgs.nixlore.dev>
References: <517170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517170/commits/3d0f02d092244b12390d1144c14975de4f637ca8
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The VS Code extension for Claude requires the Claude Code CLI to be
present in the `$installPrefix/resources/native-binary` directory.
The upstream VSIX may or may not include platform-specific binaries,
so we remove any bundled binaries and symlink the Nix-packaged Claude
Code CLI into the expected location.

(cherry picked from commit 56b6daa21dad13c8902e2f9c9926584de074d566)

Backport notes: includes the `mkdir -p` line later added in
f23c66b3375bc2245f4e04846a57ef91d4c5c1ee, since release-25.11 never
received that bump and the directory must exist before symlinking.
---
 .../vscode/extensions/anthropic.claude-code/default.nix    | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index aa8ff96dce53..e046ad300e08 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  claude-code,
   vscode-utils,
 }:
 
@@ -11,6 +12,12 @@ vscode-utils.buildVscodeMarketplaceExtension {
     hash = "sha256-AblL1ChlZ8JKMhKVz/AAV22iyGfWQWXfLY2ntLWg/ik=";
   };
 
+  postInstall = ''
+    mkdir -p "$out/$installPrefix/resources/native-binary"
+    rm -f "$out/$installPrefix/resources/native-binary/claude"*
+    ln -s "${claude-code}/bin/claude" "$out/$installPrefix/resources/native-binary/claude"
+  '';
+
   meta = {
     description = "Harness the power of Claude Code without leaving your IDE";
     homepage = "https://docs.anthropic.com/s/claude-code";
