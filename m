From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-sddm: fix background path substitution
Date: Mon, 08 Sep 2025 17:15:04 +0000
Message-ID: <441255.patch.7cce073bd302@nixpkgs.nixlore.dev>
In-Reply-To: <441255@nixpkgs.nixlore.dev>
References: <441255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441255/commits/7cce073bd3025f8ef5c3ce346e2fff901be77972
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Upstream changed the `CustomBackground` configuration option to use
  `"backgrounds/wall.png"` instead of `"backgrounds/wall.jpg"`.

- See: https://github.com/catppuccin/sddm/commit/f5418099#diff-e121ebe3

- Resolves: https://github.com/NixOS/nixpkgs/issues/441194
---
 pkgs/by-name/ca/catppuccin-sddm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/catppuccin-sddm/package.nix b/pkgs/by-name/ca/catppuccin-sddm/package.nix
index 9af2b6d7ac3e..132dd25c84bf 100644
--- a/pkgs/by-name/ca/catppuccin-sddm/package.nix
+++ b/pkgs/by-name/ca/catppuccin-sddm/package.nix
@@ -64,7 +64,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     ${lib.optionalString (background != null) ''
       substituteInPlace $configFile \
-        --replace-fail 'Background="backgrounds/wall.jpg"' 'Background="${background}"' \
+        --replace-fail 'Background="backgrounds/wall.png"' 'Background="${background}"' \
         --replace-fail 'CustomBackground="false"' 'CustomBackground="true"'
     ''}
 
