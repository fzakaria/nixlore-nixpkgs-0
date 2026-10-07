From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ibus-engines.libpinyin: use Lua 5.5
Date: Wed, 07 Oct 2026 15:18:05 +0000
Message-ID: <571364.patch.dc9b88075142@nixpkgs.nixlore.dev>
In-Reply-To: <571364@nixpkgs.nixlore.dev>
References: <571364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571364/commits/dc9b8807514218c5a8e7c99f276abec798a2ca48
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select Lua 5.5 instead of the generic Lua 5.2 compatibility input.
configure accepts any Lua from 5.1 onward, and the plugin uses the
Lua 5.2+ C API paths. 1.16.6 also stops reassigning a for-loop variable
in lua/base.lua, which Lua 5.5 makes read-only: 1.16.5's base.lua fails
luac -p with Lua 5.5.

https://github.com/libpinyin/ibus-libpinyin/commit/9264c2fdb731516f803ca66e84c6ec17ab1cfbf7

Built on x86_64-linux; the engine links liblua.so.5.5 and the installed
base.lua passes luac -p. Upstream's check suite passed in a temporary
doCheck build. A small C probe linked upstream's Lua plugin library,
created a plugin through ibus_engine_plugin_new, loaded the installed
base.lua and called get_chinese_non_math_num, which returned the
expected Chinese digits under Lua 5.5.

Related to NixOS/nixpkgs#570322.

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Codex (GPT-6.1-Sol)
---
 .../inputmethods/ibus-engines/ibus-libpinyin/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
index 49bd1505d569..55f001834920 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
@@ -14,14 +14,14 @@
   glib,
   gtk3,
   python3,
-  lua5_2_compat,
+  lua5_5,
   opencc,
   libsoup_3,
   json-glib,
   libnotify,
 }:
 let
-  lua = lua5_2_compat;
+  lua = lua5_5;
 in
 
 stdenv.mkDerivation rec {
