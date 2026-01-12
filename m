From: "Cave Bats Of Ware" <556437+cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update default.nix for claude-code extension
Date: Mon, 12 Jan 2026 22:33:12 +0000
Message-ID: <479510.patch.6bbc4c56027b@nixpkgs.nixlore.dev>
In-Reply-To: <479510@nixpkgs.nixlore.dev>
References: <479510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479510/commits/6bbc4c56027ba92f56b7133b130937f8830f55ee
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add post-install script to manage native binary symlink.

With this change the vscode claude code extension will use the nixpackage claude code binary instead of the bundled, dynamically linked version from anthropic.
---
 .../vscode/extensions/anthropic.claude-code/default.nix     | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index bfe22093b5b1..85e00ed3b0cc 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   vscode-utils,
+  claude-code,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -11,6 +12,11 @@ vscode-utils.buildVscodeMarketplaceExtension {
     hash = "sha256-R7FRTvbadL12uSZjOHK2ggGlie6jDm+tV5Ei1LrVCZQ=";
   };
 
+  postInstall = ''
+    rm -f $out/share/vscode/extensions/anthropic.claude-code/resources/native-binary/claude
+    ln -s ${claude-code}/bin/claude $out/share/vscode/extensions/anthropic.claude-code/resources/native-binary/claude
+  '';
+
   meta = {
     description = "Harness the power of Claude Code without leaving your IDE";
     homepage = "https://docs.anthropic.com/s/claude-code";
