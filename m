From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] catppuccin-sddm: fix custom background substitution
Date: Sun, 14 Sep 2025 07:21:46 +0000
Message-ID: <442829.patch.bbe3614be270@nixpkgs.nixlore.dev>
In-Reply-To: <442829@nixpkgs.nixlore.dev>
References: <442829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442829/commits/bbe3614be270e0497309110b203bb8769d899952
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Upstream changed the default `CustomBackground` configuration option
  to `true` instead of `false`. Therefore, when `background` is not null
  the configuration is correct and a substitution is not required.

- See: catppuccin/sddm@f5418099#diff-e121ebe3

- Resolves: https://github.com/NixOS/nixpkgs/issues/442758
---
 pkgs/by-name/ca/catppuccin-sddm/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-sddm/package.nix b/pkgs/by-name/ca/catppuccin-sddm/package.nix
index 132dd25c84bf..5b456fecf142 100644
--- a/pkgs/by-name/ca/catppuccin-sddm/package.nix
+++ b/pkgs/by-name/ca/catppuccin-sddm/package.nix
@@ -64,8 +64,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     ${lib.optionalString (background != null) ''
       substituteInPlace $configFile \
-        --replace-fail 'Background="backgrounds/wall.png"' 'Background="${background}"' \
-        --replace-fail 'CustomBackground="false"' 'CustomBackground="true"'
+        --replace-fail 'Background="backgrounds/wall.png"' 'Background="${background}"'
     ''}
 
     ${lib.optionalString loginBackground ''
