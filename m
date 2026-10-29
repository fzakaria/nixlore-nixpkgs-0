From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uptime-kuma: disallow references to nodejs-source and python3
Date: Thu, 29 Oct 2026 00:46:24 +0000
Message-ID: <580320.patch.61f9cef1580e@nixpkgs.nixlore.dev>
In-Reply-To: <580320@nixpkgs.nixlore.dev>
References: <580320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580320/commits/61f9cef1580ebaadaba74699e07c722086eae1c3
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These bloat the closure of the package unnecessarily, since they are
only used at build time.
---
 pkgs/by-name/up/uptime-kuma/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/up/uptime-kuma/package.nix b/pkgs/by-name/up/uptime-kuma/package.nix
index 525e5348c80d..e3b114b2e05a 100644
--- a/pkgs/by-name/up/uptime-kuma/package.nix
+++ b/pkgs/by-name/up/uptime-kuma/package.nix
@@ -5,6 +5,7 @@
   buildNpmPackage,
   nodejs,
   nixosTests,
+  srcOnly,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -34,6 +35,11 @@ buildNpmPackage (finalAttrs: {
 
     # remove references to nodejs source
     rm -r $out/lib/node_modules/uptime-kuma/node_modules/@louislam/sqlite3/build-tmp-napi-v*
+    shopt -s globstar
+    rm -r $out/lib/node_modules/uptime-kuma/node_modules/**/{*.target.mk,config.gypi,Makefile,Release/.deps}
+    shopt -u globstar
+    # remove references to python
+    rm -r $out/lib/node_modules/uptime-kuma/node_modules/{node-gyp,.bin/node-gyp}
   '';
 
   postFixup = ''
@@ -42,6 +48,11 @@ buildNpmPackage (finalAttrs: {
       --chdir $out/lib/node_modules/uptime-kuma
   '';
 
+  disallowedReferences = [
+    (srcOnly nodejs)
+    nodejs.python
+  ];
+
   passthru.tests.uptime-kuma = nixosTests.uptime-kuma;
 
   meta = {
