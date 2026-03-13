From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-qt: fix build
Date: Fri, 13 Mar 2026 11:36:23 +0000
Message-ID: <499528.patch.e3a75d6959a4@nixpkgs.nixlore.dev>
In-Reply-To: <499528@nixpkgs.nixlore.dev>
References: <499528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499528/commits/e3a75d6959a401fa4b31e10cf890b6c8aee0312f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken in https://github.com/NixOS/nixpkgs/pull/495945
---
 pkgs/by-name/ne/neovim-qt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/neovim-qt/package.nix b/pkgs/by-name/ne/neovim-qt/package.nix
index 4fd4d76470e9..d3244643b4a5 100644
--- a/pkgs/by-name/ne/neovim-qt/package.nix
+++ b/pkgs/by-name/ne/neovim-qt/package.nix
@@ -27,6 +27,7 @@ stdenvNoCC.mkDerivation {
           --prefix PATH : ${neovim}/bin
 
         # link .desktop file
+        mkdir -p $out/share
         ln -s ${unwrapped}/share/applications $out/share/applications
         ln -s ${unwrapped}/share/icons $out/share/icons
       '';
