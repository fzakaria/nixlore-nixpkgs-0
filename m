From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] karakeep: v0.27.1 -> v0.29.3
Date: Tue, 23 Dec 2025 22:23:59 +0000
Message-ID: <471957.c3688121470@nixpkgs.nixlore.dev>
In-Reply-To: <471957@nixpkgs.nixlore.dev>
References: <471957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471957#issuecomment-3688121470
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

replace-warn was used since it operated on a list of files. I have replaced replace-warn --subst-var-by to make it more explicit.

Diff of rendered scripts after replacing --replace-warn with --subst-var-by.

helpers/migrate
```diff
tetov@basar ~/s/nixpkgs ({} qv be (empty)) [SIGHUP]> git diff --no-index --no-ext-diff result-*/lib/karakeep/migrate
diff --git a/result-replace-warn/lib/karakeep/migrate b/result-subst-by/lib/karakeep/migrate
index 62e6bf2a8c2e..4b518fe2a264 100755
--- a/result-replace-warn/lib/karakeep/migrate
+++ b/result-subst-by/lib/karakeep/migrate
@@ -1,13 +1,11 @@
 #!/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash
 set -eu -o pipefail
-KARAKEEP_LIB_PATH=/nix/store/i1mxrf592vmg35f06qas3fci575lw3gw-karakeep-0.29.3/lib/karakeep
-RELEASE=0.29.3
-NODE_ENV=production
+export RELEASE=0.29.3
+export NODE_ENV=production
 
 [[ -d "$DATA_DIR" ]]   # Ensure DATA_DIR is defined and exists
 
 # Drizzle will look for configuration in the working directory
-cd "$KARAKEEP_LIB_PATH/packages/db"
+cd "/nix/store/c13m2wpia9jr8iwf9ix53xcjm2q76889-karakeep-0.29.3/lib/karakeep"/packages/db
 
-export RELEASE NODE_ENV
-exec "$KARAKEEP_LIB_PATH/node_modules/.bin/drizzle-kit" migrate
+exec "/nix/store/c13m2wpia9jr8iwf9ix53xcjm2q76889-karakeep-0.29.3/lib/karakeep"/node_modules/.bin/drizzle-kit migrate
```
helpers/start-web
```diff
> git diff --no-index --no-ext-diff result-*/lib/karakeep/start-web
diff --git a/result-replace-warn/lib/karakeep/start-web b/result-subst-by/lib/karakeep/start-web
index c30234429009..ef4c2db93d5f 100755
--- a/result-replace-warn/lib/karakeep/start-web
+++ b/result-subst-by/lib/karakeep/start-web
@@ -1,11 +1,10 @@
 #!/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash
 set -eu -o pipefail
-KARAKEEP_LIB_PATH=/nix/store/i1mxrf592vmg35f06qas3fci575lw3gw-karakeep-0.29.3/lib/karakeep
-RELEASE=0.29.3
-NODEJS=/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1
-NODE_ENV=production
 
 [[ -d "$DATA_DIR" ]]   # Ensure DATA_DIR is defined and exists
 
-export RELEASE NODE_ENV
-exec "$NODEJS/bin/node" "$KARAKEEP_LIB_PATH/apps/web/.next/standalone/apps/web/server.js"
+export RELEASE=0.29.3
+export NODE_ENV=production
+
+exec /nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node  \
+     "/nix/store/c13m2wpia9jr8iwf9ix53xcjm2q76889-karakeep-0.29.3/lib/karakeep"/apps/web/.next/standalone/apps/web/server.js
```
helpers/start-workers
```diff
> git diff --no-index --no-ext-diff result-*/lib/karakeep/start-workers
diff --git a/result-replace-warn/lib/karakeep/start-workers b/result-subst-by/lib/karakeep/start-workers
index d7a3299f9bf2..a7806cae581b 100755
--- a/result-replace-warn/lib/karakeep/start-workers
+++ b/result-subst-by/lib/karakeep/start-workers
@@ -1,14 +1,12 @@
 #!/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash
 set -eu -o pipefail
-KARAKEEP_LIB_PATH=/nix/store/i1mxrf592vmg35f06qas3fci575lw3gw-karakeep-0.29.3/lib/karakeep
-RELEASE=0.29.3
-NODEJS=/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1
-NODE_ENV=production
-NODE_PATH="$KARAKEEP_LIB_PATH/apps/workers"
 
 [[ -d "$DATA_DIR" ]]   # Ensure DATA_DIR is defined and exists
 
-cd "$KARAKEEP_LIB_PATH/apps/workers"
+export RELEASE=0.29.3
+export NODE_ENV=production
+export NODE_PATH="/nix/store/c13m2wpia9jr8iwf9ix53xcjm2q76889-karakeep-0.29.3/lib/karakeep"/apps/workers
 
-export RELEASE NODE_ENV NODE_PATH
-exec "$NODEJS/bin/node" "$KARAKEEP_LIB_PATH/apps/workers/dist/index.js"
+cd "$NODE_PATH"
+
+exec /nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node "$NODE_PATH"/dist/index.js
```
helpers/karakeep
```diff
> git diff --no-index --no-ext-diff result-*/bin/karakeep
diff --git a/result-replace-warn/bin/karakeep b/result-subst-by/bin/karakeep
index aca138dc2cb2..3e1bcfe0797d 100755
--- a/result-replace-warn/bin/karakeep
+++ b/result-subst-by/bin/karakeep
@@ -1,5 +1,3 @@
 #!/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash
 set -eu -o pipefail
-KARAKEEP_LIB_PATH=/nix/store/i1mxrf592vmg35f06qas3fci575lw3gw-karakeep-0.29.3/lib/karakeep
-NODEJS=/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1
-exec "$NODEJS/bin/node" "$KARAKEEP_LIB_PATH/apps/cli/dist/index.mjs" "$@"
+exec /nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node "/nix/store/c13m2wpia9jr8iwf9ix53xcjm2q76889-karakeep-0.29.3/lib/karakeep"/apps/cli/dist/index.mjs "$@"
```
