From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pragtical: build ppm with Lua 5.5
Date: Wed, 14 Oct 2026 13:19:15 +0000
Message-ID: <574008.patch.d220fad8183e@nixpkgs.nixlore.dev>
In-Reply-To: <574008@nixpkgs.nixlore.dev>
References: <574008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574008/commits/d220fad8183e505b21d1d22895051188aed16566
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the bundled ppm plugin manager to Lua 5.5. It is the only part of
pragtical that links PUC Lua, and pragtical's ppm build recipe already
looks for lua5.5 before lua5.4. The editor keeps using LuaJIT and its
binary is unchanged.

The build-time Lua only embeds ppm.lua into the ppm binary as a C
string; it does not generate bytecode. Correct the comment on that
input.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/pragtical/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/pragtical/package.nix b/pkgs/by-name/pr/pragtical/package.nix
index 076d89f39b3b..5bd74f34eabd 100644
--- a/pkgs/by-name/pr/pragtical/package.nix
+++ b/pkgs/by-name/pr/pragtical/package.nix
@@ -12,7 +12,7 @@
   libkqueue,
   libuchardet,
   libzip,
-  lua5_4,
+  lua5_5,
   luajit,
   mbedtls_4,
   pcre2,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   nativeBuildInputs = [
-    lua5_4 # needed for built-time lua bytecode generation
+    lua5_5 # embeds ppm.lua into the ppm binary as a C string at build time
     meson
     ninja
     pkg-config
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     libkqueue # optional
     libuchardet
     libzip
-    lua5_4
+    lua5_5
     luajit
     mbedtls_4
     pcre2
