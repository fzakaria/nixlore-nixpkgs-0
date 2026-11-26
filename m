From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] zammad: run cleanup script before installation
Date: Thu, 26 Nov 2026 15:20:54 +0000
Message-ID: <593683.patch.7b20843197fc@nixpkgs.nixlore.dev>
In-Reply-To: <593683@nixpkgs.nixlore.dev>
References: <593683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593683/commits/7b20843197fc1b77808f73fa351664bdc753c764
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This saves a lot of space.

(cherry picked from commit f4f7b02af626a4402489dbd21112ca16013767c6)
---
 pkgs/by-name/za/zammad/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index 884e717c6e98..296e37c501e3 100644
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
