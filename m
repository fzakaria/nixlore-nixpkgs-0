From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lasuite-docs-yhub-server: disable database creation
Date: Fri, 13 Nov 2026 23:18:16 +0000
Message-ID: <587885.patch.3c87af89c547@nixpkgs.nixlore.dev>
In-Reply-To: <587885@nixpkgs.nixlore.dev>
References: <587885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587885/commits/3c87af89c5479725a9bb95951573b8ac3a1371f3
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yhub expects to be able to create its own database table
and checks "postgres.pg_database" for it. This patch removes
this behavior, it's not aware of database configuration
outside the POSTGRES= uri and requires more permissions
than available to the DB user in some configurations.
---
 .../disable-db-creation.patch                 | 71 +++++++++++++++++++
 .../la/lasuite-docs-yhub-server/package.nix   | 41 ++++++-----
 2 files changed, 93 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/la/lasuite-docs-yhub-server/disable-db-creation.patch

diff --git a/pkgs/by-name/la/lasuite-docs-yhub-server/disable-db-creation.patch b/pkgs/by-name/la/lasuite-docs-yhub-server/disable-db-creation.patch
new file mode 100644
index 000000000000..b9c20be6170f
--- /dev/null
+++ b/pkgs/by-name/la/lasuite-docs-yhub-server/disable-db-creation.patch
@@ -0,0 +1,71 @@
+diff --git a/bin/init-db.js b/bin/init-db.js
+index b27bf66..d052858 100755
+--- a/bin/init-db.js
++++ b/bin/init-db.js
+@@ -102,35 +102,37 @@ const initTables = async sql => {
+  * @param {string} postgresUrl - postgres://username:password@host:port/database
+  */
+ async function init (postgresUrl) {
+-  log.info({ postgres: postgresUrl ? describeUrl(postgresUrl) : 'configured from env' }, 'initializing database')
+-  // Extract database from URL path
+-  const database = new URL(postgresUrl).pathname.slice(1)
+-  if (database !== '') {
+-    // Step 1: Create database if URL includes one
+-    log.info({ database }, 'ensuring database exists')
+-    // Connect to default 'postgres' database for admin operations
+-    // Preserve query parameters (like ssl=require) when switching database
+-    const url = new URL(postgresUrl)
+-    url.pathname = '/postgres'
+-    const adminDbUrl = url.toString()
+-    const adminSql = postgres(adminDbUrl, { max: 1 })
+-    try {
+-      const dbExists = await adminSql`
+-        SELECT EXISTS (
+-          SELECT FROM pg_database WHERE datname = ${database}
+-        );
+-      `
+-      if (!dbExists || dbExists.length === 0 || !dbExists[0].exists) {
+-        log.info({ database }, 'creating database')
+-        await adminSql.unsafe(`CREATE DATABASE "${database}"`)
+-        log.info({ database }, 'database created')
+-      } else {
+-        log.info({ database }, 'database already exists')
+-      }
+-    } finally {
+-      await adminSql.end({ timeout: 5 })
+-    }
+-  }
++  // NOTE: We disable the following as accessing "postgres.pg_database" might not always
++  //       be possible. When using createLocally this will be ensured by the module.
++  // log.info({ postgres: postgresUrl ? describeUrl(postgresUrl) : 'configured from env' }, 'initializing database')
++  // // Extract database from URL path
++  // const database = new URL(postgresUrl).pathname.slice(1)
++  // if (database !== '') {
++  //   // Step 1: Create database if URL includes one
++  //   log.info({ database }, 'ensuring database exists')
++  //   // Connect to default 'postgres' database for admin operations
++  //   // Preserve query parameters (like ssl=require) when switching database
++  //   const url = new URL(postgresUrl)
++  //   url.pathname = '/postgres'
++  //   const adminDbUrl = url.toString()
++  //   const adminSql = postgres(adminDbUrl, { max: 1 })
++  //   try {
++  //     const dbExists = await adminSql`
++  //       SELECT EXISTS (
++  //         SELECT FROM pg_database WHERE datname = ${database}
++  //       );
++  //     `
++  //     if (!dbExists || dbExists.length === 0 || !dbExists[0].exists) {
++  //       log.info({ database }, 'creating database')
++  //       await adminSql.unsafe(`CREATE DATABASE "${database}"`)
++  //       log.info({ database }, 'database created')
++  //     } else {
++  //       log.info({ database }, 'database already exists')
++  //     }
++  //   } finally {
++  //     await adminSql.end({ timeout: 5 })
++  //   }
++  // }
+ 
+   // Step 2: Create tables
+   log.info('creating tables')
diff --git a/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix b/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix
index d5217d3dab09..15a24555fb60 100644
--- a/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix
@@ -43,30 +43,33 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnBuildScript = "build";
 
-  installPhase = let
-    yhubPatches = [
-      ./allow-db-configuration-without-postgres-conf-parameter.patch
-    ];
-  in ''
-    runHook preInstall
+  installPhase =
+    let
+      yhubPatches = [
+        ./allow-db-configuration-without-postgres-conf-parameter.patch
+        ./disable-db-creation.patch
+      ];
+    in
+    ''
+      runHook preInstall
 
-    mkdir -p $out/{lib,bin}
-    cp -r dist node_modules $out/lib
+      mkdir -p $out/{lib,bin}
+      cp -r dist node_modules $out/lib
 
-    pushd $out/lib/node_modules/@y/hub
-    ${lib.concatStringsSep "\n" (map (patch: "patch --strip=1 -i ${patch}") yhubPatches)}
-    popd
+      pushd $out/lib/node_modules/@y/hub
+      ${lib.concatStringsSep "\n" (map (patch: "patch --strip=1 -i ${patch}") yhubPatches)}
+      popd
 
-    makeWrapper ${lib.getExe nodejs} "$out/bin/yhub-server" \
-      --add-flags "--import $out/lib/dist/sentry.js $out/lib/dist/server.js" \
-      --set NODE_PATH "$out/lib/node_modules"
+      makeWrapper ${lib.getExe nodejs} "$out/bin/yhub-server" \
+        --add-flags "--import $out/lib/dist/sentry.js $out/lib/dist/server.js" \
+        --set NODE_PATH "$out/lib/node_modules"
 
-    makeWrapper ${lib.getExe nodejs} $out/bin/y-init-db \
-      --add-flags "$out/lib/node_modules/@y/hub/bin/init-db.js" \
-      --set NODE_PATH "$out/lib/node_modules"
+      makeWrapper ${lib.getExe nodejs} $out/bin/y-init-db \
+        --add-flags "$out/lib/node_modules/@y/hub/bin/init-db.js" \
+        --set NODE_PATH "$out/lib/node_modules"
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
   meta = {
     description = "Collaborative note taking, wiki and documentation platform";
