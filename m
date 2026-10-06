From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fnlfmt: use Lua 5.5
Date: Tue, 06 Oct 2026 01:57:59 +0000
Message-ID: <570704.patch.aa635e9d3371@nixpkgs.nixlore.dev>
In-Reply-To: <570704@nixpkgs.nixlore.dev>
References: <570704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570704/commits/aa635e9d3371eb1a43fdf00cba5dd8b008a96dad
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select Lua 5.5 directly in the derivation and use the matching Fennel
package set, including when the interpreter input is overridden.
Fennel 1.6.1 explicitly supports Lua 5.1 through 5.5 and LuaJIT. fnlfmt's
Makefile derives the installed module directory from the selected Lua.

https://github.com/bakpakin/Fennel/blob/1.6.1/README.md#L101
https://git.sr.ht/~technomancy/fnlfmt/blob/0.3.2/Makefile

Built on x86_64-linux. All 14 upstream formatter fixtures passed with Lua
5.5.1, along with installed formatter and module-loading checks.

Assisted-by: Codex (GPT-6.1-sol)
---
 pkgs/by-name/fn/fnlfmt/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fn/fnlfmt/package.nix b/pkgs/by-name/fn/fnlfmt/package.nix
index 783b5e6daf56..ae105f5136e9 100644
--- a/pkgs/by-name/fn/fnlfmt/package.nix
+++ b/pkgs/by-name/fn/fnlfmt/package.nix
@@ -2,10 +2,14 @@
   lib,
   stdenv,
   fetchFromSourcehut,
-  lua,
-  luaPackages,
+  lua5_5,
 }:
 
+let
+  lua = lua5_5;
+  luaPackages = lua.luaOnBuild.pkgs;
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "fnlfmt";
   version = "0.3.2";
