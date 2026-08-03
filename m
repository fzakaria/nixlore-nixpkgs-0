From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] nixos/nginx: generally turn off MemoryDenyWriteExecute
Date: Mon, 03 Aug 2026 22:35:18 +0000
Message-ID: <548957.patch.ea6542782d73@nixpkgs.nixlore.dev>
In-Reply-To: <548957@nixpkgs.nixlore.dev>
References: <548957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548957/commits/ea6542782d73f7a516052acfc458a78869e53df6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #384302 for the issues associated with it.
---
 nixos/modules/services/web-servers/nginx/default.nix     | 6 +-----
 pkgs/servers/http/nginx/modules/lua-upstream/package.nix | 2 --
 pkgs/servers/http/nginx/modules/lua/package.nix          | 2 --
 3 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 0a0ccf403ebc..6bf841a0c527 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1614,11 +1614,7 @@ in
           ];
           RestrictNamespaces = true;
           LockPersonality = true;
-          MemoryDenyWriteExecute =
-            !(
-              (builtins.any (mod: (mod.allowMemoryWriteExecute or false)) cfg.package.modules)
-              || (lib.getName cfg.package == "openresty")
-            );
+          MemoryDenyWriteExecute = false; # for pcre2 & several plugins
           RestrictRealtime = true;
           RestrictSUIDSGID = true;
           RemoveIPC = true;
diff --git a/pkgs/servers/http/nginx/modules/lua-upstream/package.nix b/pkgs/servers/http/nginx/modules/lua-upstream/package.nix
index 02e24a2dae9d..8467c16d66e9 100644
--- a/pkgs/servers/http/nginx/modules/lua-upstream/package.nix
+++ b/pkgs/servers/http/nginx/modules/lua-upstream/package.nix
@@ -19,8 +19,6 @@ mkNginxPlugin (finalAttrs: {
 
   buildInputs = [ luajit_openresty ];
 
-  allowMemoryWriteExecute = true;
-
   meta = {
     description = "Expose Lua API to ngx_lua for Nginx upstreams";
     homepage = "https://github.com/openresty/lua-upstream-nginx-module";
diff --git a/pkgs/servers/http/nginx/modules/lua/package.nix b/pkgs/servers/http/nginx/modules/lua/package.nix
index f8f45586e4ab..fff949d6a66c 100644
--- a/pkgs/servers/http/nginx/modules/lua/package.nix
+++ b/pkgs/servers/http/nginx/modules/lua/package.nix
@@ -23,8 +23,6 @@ mkNginxPlugin (finalAttrs: {
     export LUAJIT_INC="$(realpath ${luajit_openresty}/include/luajit-*)"
   '';
 
-  allowMemoryWriteExecute = true;
-
   meta = {
     description = "Embed the Power of Lua";
     homepage = "https://github.com/openresty/lua-nginx-module";
