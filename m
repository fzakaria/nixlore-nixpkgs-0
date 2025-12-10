From: "Hugo Renard" <hugo.renard@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] listmonk: fix missing altcha
Date: Wed, 10 Dec 2025 23:45:07 +0000
Message-ID: <469746.patch.c5f504a81e96@nixpkgs.nixlore.dev>
In-Reply-To: <469746@nixpkgs.nixlore.dev>
References: <469746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469746/commits/c5f504a81e96b55b6a447356e1d61588c0915ec9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eab64cf579972e674244af1d5a920efc91f917ac)
---
 pkgs/by-name/li/listmonk/frontend.nix | 5 +++--
 pkgs/by-name/li/listmonk/package.nix  | 3 ++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/listmonk/frontend.nix b/pkgs/by-name/li/listmonk/frontend.nix
index bdfd81be7d64..53edf18c3608 100644
--- a/pkgs/by-name/li/listmonk/frontend.nix
+++ b/pkgs/by-name/li/listmonk/frontend.nix
@@ -27,8 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
-    mkdir $out
-    cp -R dist/* $out
+    mkdir -p $out/admin
+    cp -R dist/* $out/admin
+    cp node_modules/altcha/dist/altcha.umd.cjs $out/altcha.umd.js
   '';
 
   inherit meta;
diff --git a/pkgs/by-name/li/listmonk/package.nix b/pkgs/by-name/li/listmonk/package.nix
index 5fb2751d1412..cc7b83e15737 100644
--- a/pkgs/by-name/li/listmonk/package.nix
+++ b/pkgs/by-name/li/listmonk/package.nix
@@ -46,8 +46,9 @@ buildGoModule (finalAttrs: {
         "queries.sql"
         "permissions.json"
         "static/public:/public"
+        "${finalAttrs.passthru.frontend}/altcha.umd.js:/public/static/altcha.umd.js"
         "static/email-templates"
-        "${finalAttrs.passthru.frontend}:/admin"
+        "${finalAttrs.passthru.frontend}/admin:/admin"
         "i18n:/i18n"
       ];
     in
