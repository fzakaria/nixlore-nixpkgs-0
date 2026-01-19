From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPluginsUpdater: fix script
Date: Mon, 19 Jan 2026 16:15:17 +0000
Message-ID: <481678.patch.457cb31aead5@nixpkgs.nixlore.dev>
In-Reply-To: <481678@nixpkgs.nixlore.dev>
References: <481678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481678/commits/457cb31aead530c8d972eda08b69ee9869da924c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildNeovimPlugin removed in previous update, but get-plugins is trying
to call package with removed argument.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/vim/plugins/utils/get-plugins.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/get-plugins.nix b/pkgs/applications/editors/vim/plugins/utils/get-plugins.nix
index c32f3880d6f2..837a98fd62ee 100644
--- a/pkgs/applications/editors/vim/plugins/utils/get-plugins.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/get-plugins.nix
@@ -1,10 +1,9 @@
 with import <localpkgs> { };
 let
   inherit (vimUtils.override { inherit vim; }) buildVimPlugin;
-  inherit (neovimUtils) buildNeovimPlugin;
 
   generated = callPackage <localpkgs/pkgs/applications/editors/vim/plugins/generated.nix> {
-    inherit buildNeovimPlugin buildVimPlugin;
+    inherit buildVimPlugin;
   } { } { };
 
   hasChecksum =
