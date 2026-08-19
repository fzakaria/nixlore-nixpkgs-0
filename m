From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nginxModules.lua: add nixosTests.nginx-lua to passthru.tests
Date: Wed, 19 Aug 2026 16:27:41 +0000
Message-ID: <554357.patch.5899011f4f04@nixpkgs.nixlore.dev>
In-Reply-To: <554357@nixpkgs.nixlore.dev>
References: <554357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554357/commits/5899011f4f04d85b2e28d3eb3ed3b9bda98ab2e3
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/lua/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules/lua/package.nix b/pkgs/servers/http/nginx/modules/lua/package.nix
index fbfbc70a7416..aa191c8f85b5 100644
--- a/pkgs/servers/http/nginx/modules/lua/package.nix
+++ b/pkgs/servers/http/nginx/modules/lua/package.nix
@@ -3,6 +3,7 @@
   lib,
   luajit_openresty,
   mkNginxPlugin,
+  nixosTests,
 }:
 
 mkNginxPlugin (finalAttrs: {
@@ -27,6 +28,10 @@ mkNginxPlugin (finalAttrs: {
 
   allowMemoryWriteExecute = true;
 
+  passthru.tests = {
+    inherit (nixosTests) nginx-lua;
+  };
+
   meta = {
     description = "Embed the Power of Lua";
     homepage = "https://github.com/openresty/lua-nginx-module";
