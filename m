From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zammad: enable strictDeps, enable structuredAttrs
Date: Mon, 30 Nov 2026 14:54:20 +0000
Message-ID: <595605.patch.131c21894296@nixpkgs.nixlore.dev>
In-Reply-To: <595605@nixpkgs.nixlore.dev>
References: <595605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595605/commits/131c218942964342de125bdbfd7986ee8afd1f3f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zammad/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index 296e37c501e3..17d5c63bdf98 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -82,6 +82,8 @@ stdenvNoCC.mkDerivation {
     bash
   ];
 
+  strictDeps = true;
+
   env.RAILS_ENV = "production";
 
   pnpmDeps = fetchPnpmDeps {
@@ -107,7 +109,7 @@ stdenvNoCC.mkDerivation {
     createuser -h $PWD/postgres-work zammad -R -S
     createdb -h $PWD/postgres-work --encoding=utf8 --owner=zammad zammad
 
-    rake DATABASE_URL="postgresql:///zammad?host=$PWD/postgres-work" assets:precompile
+    ${rubyEnv}/bin/rake DATABASE_URL="postgresql:///zammad?host=$PWD/postgres-work" assets:precompile
 
     kill $REDIS_PID
     pg_ctl stop -D postgres-work -m immediate
@@ -144,6 +146,8 @@ stdenvNoCC.mkDerivation {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://zammad.com/en/product/releases/${
       lib.replaceString "." "-" (lib.removeSuffix ".0" version)
