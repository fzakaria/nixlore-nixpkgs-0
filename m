From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] zammad: run cleanup script before installation
Date: Fri, 06 Nov 2026 10:59:32 +0000
Message-ID: <583972.patch.f4f7b02af626@nixpkgs.nixlore.dev>
In-Reply-To: <583972@nixpkgs.nixlore.dev>
References: <583972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583972/commits/f4f7b02af626a4402489dbd21112ca16013767c6
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This saves a lot of space.
---
 pkgs/by-name/za/zammad/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index ecc839e93b39..8e9ec7e01ffd 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -18,6 +18,7 @@
   pnpmConfigHook,
   cacert,
   valkey,
+  bash,
   dataDir ? "/var/lib/zammad",
 }:
 
@@ -78,6 +79,7 @@ stdenvNoCC.mkDerivation {
     nodejs
     procps
     cacert
+    bash
   ];
 
   env.RAILS_ENV = "production";
@@ -110,6 +112,7 @@ stdenvNoCC.mkDerivation {
     kill $REDIS_PID
     pg_ctl stop -D postgres-work -m immediate
     rm -r redis-work postgres-work
+    bash ./script/build/cleanup.sh
 
     runHook postBuild
   '';
