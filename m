From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim: move rtp config to lua file
Date: Wed, 25 Mar 2026 21:13:23 +0000
Message-ID: <503507.patch.ae69359db30d@nixpkgs.nixlore.dev>
In-Reply-To: <503507@nixpkgs.nixlore.dev>
References: <503507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503507/commits/ae69359db30deba088c16930e75a95dcde31f446
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of wrapping arguments.
Make it possible to ignore via `vim.g.nixpkgs_set_rtp=false`, necessary
for HM for instance.
---
 pkgs/applications/editors/neovim/wrapper.nix | 25 ++++++++++----------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index a0d60ffc551e..889dfd34dbbd 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -126,6 +126,19 @@ let
         rcContent = lib.concatStringsSep "\n" (
           lib.optional (luaDeps != [ ]) luaPathLuaRc
           ++ [ providerLuaRc ]
+          ++ lib.optionals
+              (
+                finalAttrs.packpathDirs.myNeovimPackages.start != [ ]
+                || finalAttrs.packpathDirs.myNeovimPackages.opt != [ ]
+              )
+              [
+                ''if vim.g.nixpkgs_set_rtp /= false then
+                      vim.opt.packpath:prepend("${finalPackdir}")
+                      vim.opt.runtimepath:prepend("${finalPackdir}")
+                  end
+                  ''
+              ]
+
           ++ lib.optional (luaRcContent != "") luaRcContent
           ++ lib.optional (neovimRcContent' != "") ''
             vim.cmd.source "${writeText "init.vim" neovimRcContent'}"
@@ -154,18 +167,6 @@ let
             "--add-flags"
             ''--cmd "lua ${providerLuaRc}"''
           ]
-          ++
-            lib.optionals
-              (
-                finalAttrs.packpathDirs.myNeovimPackages.start != [ ]
-                || finalAttrs.packpathDirs.myNeovimPackages.opt != [ ]
-              )
-              [
-                "--add-flags"
-                ''--cmd "set packpath^=${finalPackdir}"''
-                "--add-flags"
-                ''--cmd "set rtp^=${finalPackdir}"''
-              ]
           ++ lib.optionals finalAttrs.withRuby [
             "--set"
             "GEM_HOME"
