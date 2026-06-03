From: =?utf-8?q?Martynas_Mickevi=C4=8Dius?= <self@2m.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cook-cli: build js during preBuild
Date: Wed, 03 Jun 2026 13:40:41 +0000
Message-ID: <527569.patch.027f1a475dba@nixpkgs.nixlore.dev>
In-Reply-To: <527569@nixpkgs.nixlore.dev>
References: <527569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527569/commits/027f1a475dbaffe08f0773f9a8329f8d8894eaf7
X-GitHub-Login: 2m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise editor.bundle.js is not included in the package and the
web editor does not load in the cook-cli webserver.
---
 pkgs/by-name/co/cook-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
index f15596b28d36..e441de418fe3 100644
--- a/pkgs/by-name/co/cook-cli/package.nix
+++ b/pkgs/by-name/co/cook-cli/package.nix
@@ -44,6 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   preBuild = ''
     npm run build-css
+    npm run build-js
   '';
 
   meta = {
