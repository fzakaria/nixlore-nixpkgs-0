From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pnpm.fetchDeps: create a variable for writing to the pnpm store
Date: Mon, 15 Dec 2025 13:36:03 +0000
Message-ID: <471028.patch.f2bf48a1b9b6@nixpkgs.nixlore.dev>
In-Reply-To: <471028@nixpkgs.nixlore.dev>
References: <471028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471028/commits/f2bf48a1b9b6c23d95e7ff595e038688d943179c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ee4e6c1e34a729e9e312fd7f565a27218674cc4c)
---
 pkgs/development/tools/pnpm/fetch-deps/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
index 91eb685f0671..01a4e7be4a4d 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/default.nix
+++ b/pkgs/development/tools/pnpm/fetch-deps/default.nix
@@ -87,13 +87,15 @@ in
 
             export HOME=$(mktemp -d)
 
+            storePath=$out
+
             # If the packageManager field in package.json is set to a different pnpm version than what is in nixpkgs,
             # any pnpm command would fail in that directory, the following disables this
             pushd ..
             pnpm config set manage-package-manager-versions false
             popd
 
-            pnpm config set store-dir $out
+            pnpm config set store-dir $storePath
             # Some packages produce platform dependent outputs. We do not want to cache those in the global store
             pnpm config set side-effects-cache false
             # As we pin pnpm versions, we don't really care about updates
@@ -122,8 +124,8 @@ in
             runHook preFixup
 
             # Remove timestamp and sort the json files
-            rm -rf $out/{v3,v10}/tmp
-            for f in $(find $out -name "*.json"); do
+            rm -rf $storePath/{v3,v10}/tmp
+            for f in $(find $storePath -name "*.json"); do
               jq --sort-keys "del(.. | .checkedAt?)" $f | sponge $f
             done
 
@@ -139,9 +141,9 @@ in
             # See https://github.com/NixOS/nixpkgs/pull/350063
             # See https://github.com/NixOS/nixpkgs/issues/422889
             if [[ ${toString fetcherVersion} -ge 2 ]]; then
-              find $out -type f -name "*-exec" -print0 | xargs -0 chmod 555
-              find $out -type f -not -name "*-exec" -print0 | xargs -0 chmod 444
-              find $out -type d -print0 | xargs -0 chmod 555
+              find $storePath -type f -name "*-exec" -print0 | xargs -0 chmod 555
+              find $storePath -type f -not -name "*-exec" -print0 | xargs -0 chmod 444
+              find $storePath -type d -print0 | xargs -0 chmod 555
             fi
 
             runHook postFixup
