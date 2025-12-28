From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovimUtils.buildNeovimPluginFrom2Nix: converted to throw
Date: Sun, 28 Dec 2025 22:16:56 +0000
Message-ID: <474899.patch.bd11c3c1edd2@nixpkgs.nixlore.dev>
In-Reply-To: <474899@nixpkgs.nixlore.dev>
References: <474899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474899/commits/bd11c3c1edd20835c087335ca6e550b5783c9d3d
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's probably safe to remove but let's follow the guidelines and remove
in ~2027
---
 pkgs/applications/editors/neovim/utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 8669a4849aba..4897134ef811 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -312,5 +312,5 @@ in
   inherit buildNeovimPlugin;
 }
 // lib.optionalAttrs config.allowAliases {
-  buildNeovimPluginFrom2Nix = lib.warn "buildNeovimPluginFrom2Nix was renamed to buildNeovimPlugin" buildNeovimPlugin;
+  buildNeovimPluginFrom2Nix = throw "buildNeovimPluginFrom2Nix was renamed to buildNeovimPlugin" buildNeovimPlugin; # converted to throw on 2025-12-30
 }
