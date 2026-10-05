From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haproxy: use Lua 5.5
Date: Mon, 05 Oct 2026 14:15:59 +0000
Message-ID: <570529.patch.f47ee8304a96@nixpkgs.nixlore.dev>
In-Reply-To: <570529@nixpkgs.nixlore.dev>
References: <570529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570529/commits/f47ee8304a9627b091063877983bfd5d96e87205
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HAProxy 3.4.4 lists Lua 5.5 among its supported library names in INSTALL
and handles the Lua 5.5 allocator API in its scripting implementation.
Select Lua 5.5 instead of 5.4, keeping the dependency, library directory,
and include directory consistent. Builds with useLua disabled are
unchanged.

https://git.haproxy.org/?p=haproxy-3.4.git;a=blob;f=INSTALL;hb=v3.4.4#l430
https://git.haproxy.org/?p=haproxy-3.4.git;a=blob;f=src/hlua.c;hb=v3.4.4

Assisted-by: Codex (GPT-6.1-sol)
---
 pkgs/by-name/ha/haproxy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/haproxy/package.nix b/pkgs/by-name/ha/haproxy/package.nix
index a64d548a4c8c..49bc9779acbd 100644
--- a/pkgs/by-name/ha/haproxy/package.nix
+++ b/pkgs/by-name/ha/haproxy/package.nix
@@ -13,7 +13,7 @@
   aws-lc,
   libressl,
   openssl,
-  lua5_4,
+  lua5_5,
   pcre2,
 }:
 
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     libxcrypt
   ]
-  ++ lib.optional useLua lua5_4
+  ++ lib.optional useLua lua5_5
   ++ lib.optional usePcre pcre2;
 
   # TODO: make it work on bsd as well
@@ -96,8 +96,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals useLua [
     "USE_LUA=yes"
     "LUA_LIB_NAME=lua"
-    "LUA_LIB=${lua5_4}/lib"
-    "LUA_INC=${lua5_4}/include"
+    "LUA_LIB=${lua5_5}/lib"
+    "LUA_INC=${lua5_5}/include"
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     "USE_GETADDRINFO=1"
