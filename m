From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.moveline-nvim: add updateScript
Date: Sun, 06 Dec 2026 11:51:47 +0000
Message-ID: <598293.patch.6c3ecc1e91a2@nixpkgs.nixlore.dev>
In-Reply-To: <598293@nixpkgs.nixlore.dev>
References: <598293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598293/commits/6c3ecc1e91a2088f7c26a69b27245d9014a0aab9
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose the moveline-lib rust package, and add a nix-update-script with
--generate-lockfile to keep the Cargo.lock updated.

Assisted-by: Claude Opus 5.5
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
