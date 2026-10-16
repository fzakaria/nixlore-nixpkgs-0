From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luarocks-packages-updater: make Lua 5.5 available
Date: Fri, 16 Oct 2026 00:24:56 +0000
Message-ID: <574650.patch.ea22db5e3890@nixpkgs.nixlore.dev>
In-Reply-To: <574650@nixpkgs.nixlore.dev>
References: <574650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574650/commits/ea22db5e3890e05660c3bf607be3450ab2dbc2c7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Lua 5.5 to the existing interpreter search path so CSV rows can
request it through LuaRocks' version-checked lookup. Keep older
interpreters, caller overrides and the generator default unchanged.

Assisted-by: Codex (GPT-6.1-Sol)
---
 pkgs/by-name/lu/luarocks-packages-updater/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/lu/luarocks-packages-updater/package.nix b/pkgs/by-name/lu/luarocks-packages-updater/package.nix
index 1f799449c282..02995a01e254 100644
--- a/pkgs/by-name/lu/luarocks-packages-updater/package.nix
+++ b/pkgs/by-name/lu/luarocks-packages-updater/package.nix
@@ -10,6 +10,7 @@
   lua5_2,
   lua5_3,
   lua5_4,
+  lua5_5,
   luajit,
 }:
 let
@@ -23,6 +24,7 @@ let
     lua5_2
     lua5_3
     lua5_4
+    lua5_5
     luajit
   ];
 
