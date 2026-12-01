From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nginxModules.zip: unbreak on darwin
Date: Tue, 01 Dec 2026 09:22:02 +0000
Message-ID: <596030.patch.9091f52497b1@nixpkgs.nixlore.dev>
In-Reply-To: <596030@nixpkgs.nixlore.dev>
References: <596030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596030/commits/9091f52497b1765fc7d2c49ac4ed64213afcf7c9
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/servers/http/nginx/modules/zip/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/zip/package.nix b/pkgs/servers/http/nginx/modules/zip/package.nix
index f80871d440be..dc651db0af70 100644
--- a/pkgs/servers/http/nginx/modules/zip/package.nix
+++ b/pkgs/servers/http/nginx/modules/zip/package.nix
@@ -3,7 +3,6 @@
   fetchpatch,
   lib,
   mkNginxPlugin,
-  stdenv,
 }:
 
 mkNginxPlugin (finalAttrs: {
@@ -31,7 +30,6 @@ mkNginxPlugin (finalAttrs: {
     description = "Streaming ZIP archiver for nginx";
     homepage = "https://github.com/evanmiller/mod_zip";
     license = lib.licenses.bsd3;
-    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [
       DutchGerman
       friedow
