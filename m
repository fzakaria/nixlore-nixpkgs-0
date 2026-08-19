From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nginxModules.lua: add update hint
Date: Wed, 19 Aug 2026 16:27:40 +0000
Message-ID: <554357.patch.1087b54144e4@nixpkgs.nixlore.dev>
In-Reply-To: <554357@nixpkgs.nixlore.dev>
References: <554357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554357/commits/1087b54144e44af34cd681c8c5aa917a94887609
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/lua/package.nix | 2 ++
 pkgs/top-level/lua-packages.nix                 | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules/lua/package.nix b/pkgs/servers/http/nginx/modules/lua/package.nix
index f8f45586e4ab..fbfbc70a7416 100644
--- a/pkgs/servers/http/nginx/modules/lua/package.nix
+++ b/pkgs/servers/http/nginx/modules/lua/package.nix
@@ -7,6 +7,8 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "lua";
+  # The version needs to fit to lua-resty-core.
+  # Adapt both.
   version = "0.10.31";
 
   src = fetchFromGitHub {
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 18c083addd28..44464049bb85 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -165,6 +165,8 @@ rec {
     { fetchFromGitHub }:
     buildLuaPackage rec {
       pname = "lua-resty-core";
+      # The version needs to fit to nginxModules.lua
+      version = "0.1.34rc3";
 
       src = fetchFromGitHub {
         owner = "openresty";
