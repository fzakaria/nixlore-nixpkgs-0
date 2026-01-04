From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] karakeep: replace with subst-var-by for more explicit replacements
Date: Sun, 04 Jan 2026 21:36:58 +0000
Message-ID: <476961.patch.36ee5d11dbb6@nixpkgs.nixlore.dev>
In-Reply-To: <476961@nixpkgs.nixlore.dev>
References: <476961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476961/commits/36ee5d11dbb649b778017c012fa13c93582f256e
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cee0fc6e3609dc30b695816fbee3bd9339d3b93b)
---
 pkgs/by-name/ka/karakeep/helpers/karakeep      |  4 +---
 pkgs/by-name/ka/karakeep/helpers/migrate       | 10 ++++------
 pkgs/by-name/ka/karakeep/helpers/start-web     | 11 +++++------
 pkgs/by-name/ka/karakeep/helpers/start-workers | 14 ++++++--------
 pkgs/by-name/ka/karakeep/package.nix           |  6 +++---
 5 files changed, 19 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ka/karakeep/helpers/karakeep b/pkgs/by-name/ka/karakeep/helpers/karakeep
index a749bbdd0b1f..9c29e9e80b7f 100755
--- a/pkgs/by-name/ka/karakeep/helpers/karakeep
+++ b/pkgs/by-name/ka/karakeep/helpers/karakeep
@@ -1,5 +1,3 @@
 #!/usr/bin/env bash
 set -eu -o pipefail
-KARAKEEP_LIB_PATH=
-NODEJS=
-exec "$NODEJS/bin/node" "$KARAKEEP_LIB_PATH/apps/cli/dist/index.mjs" "$@"
+exec @NODEJS@/bin/node "@KARAKEEP_LIB_PATH@"/apps/cli/dist/index.mjs "$@"
diff --git a/pkgs/by-name/ka/karakeep/helpers/migrate b/pkgs/by-name/ka/karakeep/helpers/migrate
index 840471705d8e..b0281b555fd8 100755
--- a/pkgs/by-name/ka/karakeep/helpers/migrate
+++ b/pkgs/by-name/ka/karakeep/helpers/migrate
@@ -1,13 +1,11 @@
 #!/usr/bin/env bash
 set -eu -o pipefail
-KARAKEEP_LIB_PATH=
-RELEASE=
-NODE_ENV=production
+export RELEASE=@VERSION@
+export NODE_ENV=production
 
 [[ -d "$DATA_DIR" ]]	# Ensure DATA_DIR is defined and exists
 
 # Drizzle will look for configuration in the working directory
-cd "$KARAKEEP_LIB_PATH/packages/db"
+cd "@KARAKEEP_LIB_PATH@"/packages/db
 
-export RELEASE NODE_ENV
-exec "$KARAKEEP_LIB_PATH/node_modules/.bin/drizzle-kit" migrate
+exec "@KARAKEEP_LIB_PATH@"/node_modules/.bin/drizzle-kit migrate
diff --git a/pkgs/by-name/ka/karakeep/helpers/start-web b/pkgs/by-name/ka/karakeep/helpers/start-web
index daa6a93167b3..d7d438737ee1 100755
--- a/pkgs/by-name/ka/karakeep/helpers/start-web
+++ b/pkgs/by-name/ka/karakeep/helpers/start-web
@@ -1,11 +1,10 @@
 #!/usr/bin/env bash
 set -eu -o pipefail
-KARAKEEP_LIB_PATH=
-RELEASE=
-NODEJS=
-NODE_ENV=production
 
 [[ -d "$DATA_DIR" ]]	# Ensure DATA_DIR is defined and exists
 
-export RELEASE NODE_ENV
-exec "$NODEJS/bin/node" "$KARAKEEP_LIB_PATH/apps/web/.next/standalone/apps/web/server.js"
+export RELEASE=@VERSION@
+export NODE_ENV=production
+
+exec @NODEJS@/bin/node  \
+     "@KARAKEEP_LIB_PATH@"/apps/web/.next/standalone/apps/web/server.js
diff --git a/pkgs/by-name/ka/karakeep/helpers/start-workers b/pkgs/by-name/ka/karakeep/helpers/start-workers
index d897a14ddf41..72c0f169d5e8 100755
--- a/pkgs/by-name/ka/karakeep/helpers/start-workers
+++ b/pkgs/by-name/ka/karakeep/helpers/start-workers
@@ -1,14 +1,12 @@
 #!/usr/bin/env bash
 set -eu -o pipefail
-KARAKEEP_LIB_PATH=
-RELEASE=
-NODEJS=
-NODE_ENV=production
-NODE_PATH="$KARAKEEP_LIB_PATH/apps/workers"
 
 [[ -d "$DATA_DIR" ]]	# Ensure DATA_DIR is defined and exists
 
-cd "$KARAKEEP_LIB_PATH/apps/workers"
+export RELEASE=@VERSION@
+export NODE_ENV=production
+export NODE_PATH="@KARAKEEP_LIB_PATH@"/apps/workers
 
-export RELEASE NODE_ENV NODE_PATH
-exec "$NODEJS/bin/node" "$KARAKEEP_LIB_PATH/apps/workers/dist/index.js"
+cd "$NODE_PATH"
+
+exec @NODEJS@/bin/node "$NODE_PATH"/dist/index.js
diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index 8505455b3682..7805c84f23d6 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -120,9 +120,9 @@ stdenv.mkDerivation (finalAttrs: {
       HELPER_SCRIPT_NAME="$(basename "$HELPER_SCRIPT")"
       cp "$HELPER_SCRIPT" "$KARAKEEP_LIB_PATH/"
       substituteInPlace "$KARAKEEP_LIB_PATH/$HELPER_SCRIPT_NAME" \
-        --replace-warn "KARAKEEP_LIB_PATH=" "KARAKEEP_LIB_PATH=$KARAKEEP_LIB_PATH" \
-        --replace-warn "RELEASE=" "RELEASE=${finalAttrs.version}" \
-        --replace-warn "NODEJS=" "NODEJS=${nodejs}"
+        --subst-var-by KARAKEEP_LIB_PATH "$KARAKEEP_LIB_PATH" \
+        --subst-var-by VERSION "${finalAttrs.version}" \
+        --subst-var-by NODEJS "${nodejs}"
       chmod +x "$KARAKEEP_LIB_PATH/$HELPER_SCRIPT_NAME"
       patchShebangs "$KARAKEEP_LIB_PATH/$HELPER_SCRIPT_NAME"
     done
