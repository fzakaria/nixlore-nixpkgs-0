From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmodsecurity: use Lua 5.5
Date: Mon, 05 Oct 2026 19:07:05 +0000
Message-ID: <570589.patch.57d8fb6b5b13@nixpkgs.nixlore.dev>
In-Reply-To: <570589@nixpkgs.nixlore.dev>
References: <570589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570589/commits/57d8fb6b5b137a625945e3b8375d3bc4abc4765a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select Lua 5.5 locally instead of the generic Lua 5.2 compatibility input.
Upstream 3.0.16 recognizes Lua 5.5 through pkg-config and handles its
removed LUA_ERRGCMM constant using the WITH_LUA_5_5 version define.

Keep Lua scripting enabled and retain a local lua alias for the selected
interpreter. Custom interpreters can be supplied through the lua5_5 input.

https://github.com/owasp-modsecurity/ModSecurity/blob/v3.0.16/build/lua.m4
https://github.com/owasp-modsecurity/ModSecurity/blob/v3.0.16/src/engine/lua.cc#L157

Related to NixOS/nixpkgs#570322.

Assisted-by: Codex (GPT-6.1-sol)
---
 pkgs/by-name/li/libmodsecurity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmodsecurity/package.nix b/pkgs/by-name/li/libmodsecurity/package.nix
index 923680e29320..ef0a023d029f 100644
--- a/pkgs/by-name/li/libmodsecurity/package.nix
+++ b/pkgs/by-name/li/libmodsecurity/package.nix
@@ -11,14 +11,14 @@
   libmaxminddb,
   libxml2,
   lmdb,
-  lua5_2_compat,
+  lua5_5,
   pcre2,
   ssdeep,
   yajl,
   nixosTests,
 }:
 let
-  lua = lua5_2_compat;
+  lua = lua5_5;
 in
 
 stdenv.mkDerivation (finalAttrs: {
