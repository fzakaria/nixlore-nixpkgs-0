From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rspamd: use lua5_5 for non-LuaJIT builds
Date: Tue, 06 Oct 2026 18:51:12 +0000
Message-ID: <570975.patch.4d9fddf009f4@nixpkgs.nixlore.dev>
In-Reply-To: <570975@nixpkgs.nixlore.dev>
References: <570975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570975/commits/4d9fddf009f4cd812aaafadd1ddb78f9300e87c5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The withLuaJIT = false variant linked the default `lua` (5.2). rspamd 4.2.1
has explicit Lua 5.5 code paths for the allocator and GC parameters:
https://github.com/rspamd/rspamd/blob/b7a16aec80877981748648f3bc8ca4d56c9714a8/src/lua/lua_common.c#L935
https://github.com/rspamd/rspamd/blob/b7a16aec80877981748648f3bc8ca4d56c9714a8/src/lua/lua_common.c#L1104

Its CMake Lua search has no 5.5-specific entry, but the generic liblua and
lua.h fallback resolves to lua5_5 when that is the only Lua in buildInputs:
https://github.com/rspamd/rspamd/blob/b7a16aec80877981748648f3bc8ca4d56c9714a8/CMakeLists.txt#L168-L218

The default build (withLuaJIT = true) is unchanged.

Custom interpreters can be supplied through the lua5_5 input instead of
the previous lua input.

Related to NixOS/nixpkgs#570322.

Assisted-by: Claude (Opus 5.5)
Assisted-by: Codex (GPT-6.1-sol)
---
 pkgs/by-name/rs/rspamd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
index 72daa47029e2..1b2d1b7fea2c 100644
--- a/pkgs/by-name/rs/rspamd/package.nix
+++ b/pkgs/by-name/rs/rspamd/package.nix
@@ -18,7 +18,7 @@
   lapack,
   libarchive,
   libsodium,
-  lua5_2_compat,
+  lua5_5,
   luajit,
   openssl,
   pcre2,
@@ -36,7 +36,7 @@
 }:
 
 let
-  lua = lua5_2_compat;
+  lua = lua5_5;
   inherit (lib)
     cmakeFeature
     ;
