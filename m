From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-full: use Lua 5.5
Date: Mon, 05 Oct 2026 14:16:01 +0000
Message-ID: <570530.patch.d4439fe5c746@nixpkgs.nixlore.dev>
In-Reply-To: <570530@nixpkgs.nixlore.dev>
References: <570530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570530/commits/d4439fe5c74607ddee0daa4048e5116384116c33
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vim 9.2.1001 includes explicit Lua 5.5 support for library initialization
and dynamic symbol loading. Select lua5_5 directly in full.nix instead
of the global Lua 5.2 compatibility alias.

Bind the selected interpreter locally as lua, following the existing
fcitx5-lua and diod pattern. Keep interpreter-dependent logic generic so
users can still override the lua5_5 input with another Lua or LuaJIT.

Upstream's Lua 5.5-specific integration is included in the pinned source:
https://github.com/vim/vim/blob/v9.2.1001/src/if_lua.c#L218
https://github.com/vim/vim/blob/v9.2.1001/src/if_lua.c#L2585

Assisted-by: Codex (GPT-6.1-sol)
---
 pkgs/applications/editors/vim/full.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
index a2a105e3182c..83f68e1946a2 100644
--- a/pkgs/applications/editors/vim/full.nix
+++ b/pkgs/applications/editors/vim/full.nix
@@ -11,7 +11,7 @@
   glib,
   gtk2-x11,
   gtk3-x11,
-  lua,
+  lua5_5,
   python3,
   perl,
   tcl,
@@ -51,6 +51,8 @@
 }:
 
 let
+  lua = lua5_5;
+
   nixosRuntimepath = writeText "nixos-vimrc" ''
     set nocompatible
     syntax on
