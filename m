From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginxModules.njs: support qjs
Date: Mon, 23 Feb 2026 15:45:38 +0000
Message-ID: <493369.patch.d6f5fde3094d@nixpkgs.nixlore.dev>
In-Reply-To: <493369@nixpkgs.nixlore.dev>
References: <493369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493369/commits/d6f5fde3094d1224f63c7238ed57810ed035a234
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/njs/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules/njs/package.nix b/pkgs/servers/http/nginx/modules/njs/package.nix
index 4d7cd7c13e91..0307eebcb8ca 100644
--- a/pkgs/servers/http/nginx/modules/njs/package.nix
+++ b/pkgs/servers/http/nginx/modules/njs/package.nix
@@ -3,6 +3,7 @@
   lib,
   mkNginxPlugin,
   nixosTests,
+  quickjs,
   which,
   zlib,
 }:
@@ -22,9 +23,12 @@ mkNginxPlugin (finalAttrs: {
     configureFlags="''${configureFlags/--add-module=*nginx-mod-${finalAttrs.pname}-${finalAttrs.version}/&/nginx}"
 
     appendToVar configureFlags "--with-ld-opt=-lz"
+    appendToVar configureFlags "--with-cc-opt=-I${lib.getInclude quickjs}/include/quickjs"
+    appendToVar configureFlags "--with-ld-opt=-L${lib.getLib quickjs}/lib/quickjs"
   '';
 
   buildInputs = [
+    quickjs
     which
     zlib
   ];
