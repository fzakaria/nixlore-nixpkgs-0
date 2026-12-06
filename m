From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/53] vimPlugins.moveline-nvim: add updateScript
Date: Sun, 06 Dec 2026 03:38:02 +0000
Message-ID: <598188.patch.910f07daf50e@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/910f07daf50eb519b6ac2c9e34bf9387886320c5
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not ship a Cargo.lock, so the vendored one has to be
regenerated on every update.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../non-generated/moveline-nvim/default.nix        | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix
index 4acd1d8d7d48..ae50b2e4bb3e 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   vimUtils,
   stdenv,
+  nix-update-script,
 }:
 let
   version = "0.3.1-unstable-2023-07-06";
@@ -47,6 +48,19 @@ vimUtils.buildVimPlugin {
   # Plugin generates a non lua file output that needs to be manually required
   nvimRequireCheck = "moveline";
 
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version=branch"
+        "--generate-lockfile"
+      ];
+      attrPath = "vimPlugins.moveline-nvim.moveline-lib";
+    };
+
+    # needed for the update script
+    inherit moveline-lib;
+  };
+
   meta = {
     description = "Neovim plugin for moving lines up and down";
     homepage = "https://github.com/willothy/moveline.nvim";
