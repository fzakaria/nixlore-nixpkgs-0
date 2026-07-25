From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] nginxModules.set-misc: test build with develkit
Date: Sat, 25 Jul 2026 19:19:12 +0000
Message-ID: <545717.patch.13642e6f8c69@nixpkgs.nixlore.dev>
In-Reply-To: <545717@nixpkgs.nixlore.dev>
References: <545717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545717/commits/13642e6f8c6960230ecf50e51da679c02001c9d3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/set-misc/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules/set-misc/package.nix b/pkgs/servers/http/nginx/modules/set-misc/package.nix
index 9eaf8b2cb982..0f299ad65240 100644
--- a/pkgs/servers/http/nginx/modules/set-misc/package.nix
+++ b/pkgs/servers/http/nginx/modules/set-misc/package.nix
@@ -2,6 +2,8 @@
   lib,
   fetchFromGitHub,
   mkNginxPlugin,
+  nginx,
+  nginxModules,
 }:
 
 mkNginxPlugin (finalAttrs: {
@@ -15,6 +17,13 @@ mkNginxPlugin (finalAttrs: {
     hash = "sha256-jMMj3Ki1uSfQzagoB/O4NarxPjiaF9YRwjSKo+cgMxo=";
   };
 
+  passthru.tests.nginx = nginx.override {
+    modules = [
+      nginxModules.develkit
+      finalAttrs.finalPackage
+    ];
+  };
+
   meta = {
     description = "Various set_xxx directives added to the rewrite module (md5/sha1, sql/json quoting and many more)";
     homepage = "https://github.com/openresty/set-misc-nginx-module";
