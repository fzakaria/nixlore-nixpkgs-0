From: "Eric Roberts" <eric@ericroberts.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karakeep: 0.26.0 -> 0.27.0
Date: Wed, 10 Sep 2025 17:28:09 +0000
Message-ID: <441830.patch.367f80b85877@nixpkgs.nixlore.dev>
In-Reply-To: <441830@nixpkgs.nixlore.dev>
References: <441830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441830/commits/367f80b85877ba1fe9be784cb363a98e8a56b210
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Tim Englart <timenglartdev@gmail.com>
---
 pkgs/by-name/ka/karakeep/helpers/migrate          |  5 ++++-
 pkgs/by-name/ka/karakeep/helpers/start-workers    |  5 ++++-
 pkgs/by-name/ka/karakeep/package.nix              | 12 ++++++++----
 .../ka/karakeep/patches/fix-migrations-path.patch | 15 ---------------
 4 files changed, 16 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/by-name/ka/karakeep/patches/fix-migrations-path.patch

diff --git a/pkgs/by-name/ka/karakeep/helpers/migrate b/pkgs/by-name/ka/karakeep/helpers/migrate
index 92f4705e5cd7..840471705d8e 100755
--- a/pkgs/by-name/ka/karakeep/helpers/migrate
+++ b/pkgs/by-name/ka/karakeep/helpers/migrate
@@ -6,5 +6,8 @@ NODE_ENV=production
 
 [[ -d "$DATA_DIR" ]]	# Ensure DATA_DIR is defined and exists
 
+# Drizzle will look for configuration in the working directory
+cd "$KARAKEEP_LIB_PATH/packages/db"
+
 export RELEASE NODE_ENV
-exec "$KARAKEEP_LIB_PATH/node_modules/.bin/tsx" "$KARAKEEP_LIB_PATH/packages/db/migrate.ts" "$@"
+exec "$KARAKEEP_LIB_PATH/node_modules/.bin/drizzle-kit" migrate
diff --git a/pkgs/by-name/ka/karakeep/helpers/start-workers b/pkgs/by-name/ka/karakeep/helpers/start-workers
index 9bb764f6ed3c..d897a14ddf41 100755
--- a/pkgs/by-name/ka/karakeep/helpers/start-workers
+++ b/pkgs/by-name/ka/karakeep/helpers/start-workers
@@ -2,10 +2,13 @@
 set -eu -o pipefail
 KARAKEEP_LIB_PATH=
 RELEASE=
+NODEJS=
 NODE_ENV=production
 NODE_PATH="$KARAKEEP_LIB_PATH/apps/workers"
 
 [[ -d "$DATA_DIR" ]]	# Ensure DATA_DIR is defined and exists
 
+cd "$KARAKEEP_LIB_PATH/apps/workers"
+
 export RELEASE NODE_ENV NODE_PATH
-exec "$KARAKEEP_LIB_PATH/node_modules/.bin/tsx" "$KARAKEEP_LIB_PATH/apps/workers/index.ts"
+exec "$NODEJS/bin/node" "$KARAKEEP_LIB_PATH/apps/workers/dist/index.js"
diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index f85048581e5c..eb3596cb836f 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -17,18 +17,17 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "karakeep";
-  version = "0.26.0";
+  version = "0.27.0";
 
   src = fetchFromGitHub {
     owner = "karakeep-app";
     repo = "karakeep";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t5mQmrBrXc1wl5PRCdEHZvIEMxeCokrd0x4YhZU+qE0=";
+    hash = "sha256-KkRCMS/g+xCQyVh1qB/kf5Seqrn2McYBaUHqKOeigCA=";
   };
 
   patches = [
     ./patches/use-local-font.patch
-    ./patches/fix-migrations-path.patch
     ./patches/dont-lock-pnpm-version.patch
   ];
   postPatch = ''
@@ -54,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     };
 
     fetcherVersion = 1;
-    hash = "sha256-8NdYEcslo9dxSyJbNWzO81/MrDLO+QyrhQN1hwM0/j4=";
+    hash = "sha256-74jLff9v2+qc09b8ArooUX6qpFt2tDNW3ZayHPcDVj0=";
   };
   buildPhase = ''
     runHook preBuild
@@ -77,6 +76,11 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm run build
     popd
 
+    echo "Building apps/workers"
+    pushd apps/workers
+    pnpm run build
+    popd
+
     runHook postBuild
   '';
 
diff --git a/pkgs/by-name/ka/karakeep/patches/fix-migrations-path.patch b/pkgs/by-name/ka/karakeep/patches/fix-migrations-path.patch
deleted file mode 100644
index dfc49380b64d..000000000000
--- a/pkgs/by-name/ka/karakeep/patches/fix-migrations-path.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-Without this change the migrations script will fail if the working directory
-isn't the same directory this file is located in. To improve usability we
-specify the migrations folder relative to __dirname, which doesn't depend on the
-working directory.
-
----
---- a/packages/db/migrate.ts
-+++ b/packages/db/migrate.ts
-@@ -1,4 +1,5 @@
- import { db } from "./drizzle";
- import { migrate } from "drizzle-orm/better-sqlite3/migrator";
-+import path from "path";
-
--migrate(db, { migrationsFolder: "./drizzle" });
-+migrate(db, { migrationsFolder: path.join(__dirname, "./drizzle") });
