From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim: add package.path only when necessary
Date: Tue, 17 Mar 2026 10:56:27 +0000
Message-ID: <500694.patch.b94600dc0f7a@nixpkgs.nixlore.dev>
In-Reply-To: <500694@nixpkgs.nixlore.dev>
References: <500694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500694/commits/b94600dc0f7a04a85867a155253bfd40009476e7
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to leverage `extraLuaPackages`  in HM and it was adding
empty lines
---
 pkgs/applications/editors/neovim/wrapper.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index fe461dd08977..129828bb033f 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -122,10 +122,8 @@ let
           '';
 
         rcContent = lib.concatStringsSep "\n" (
-          [
-            luaPathLuaRc
-            providerLuaRc
-          ]
+          lib.optional (extraLuaPackages lua.pkgs != [ ]) luaPathLuaRc
+          ++ [ providerLuaRc ]
           ++ lib.optional (luaRcContent != "") luaRcContent
           ++ lib.optional (neovimRcContent' != "") ''
             vim.cmd.source "${writeText "init.vim" neovimRcContent'}"
