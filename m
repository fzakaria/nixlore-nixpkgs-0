From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] treewide: rename `prisma` -> `prisma_6`, `prisma-engines` -> `prisma-engines_6`
Date: Thu, 19 Feb 2026 14:31:44 +0000
Message-ID: <492116.patch.be6a7cb16c7d@nixpkgs.nixlore.dev>
In-Reply-To: <492116@nixpkgs.nixlore.dev>
References: <492116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492116/commits/be6a7cb16c7d04ce5e4d0ee802509823773d4262
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d677ffb53ae66e3494146bc45e90a3defd28d07e)
---
 pkgs/by-name/do/documenso/package.nix         |  18 +--
 pkgs/by-name/gh/ghostfolio/package.nix        |  16 +--
 pkgs/by-name/li/linkwarden/package.nix        |  20 ++--
 pkgs/by-name/pr/prisma-engines/package.nix    |  90 --------------
 pkgs/by-name/pr/prisma-engines/setup-hook.sh  |   4 -
 pkgs/by-name/pr/prisma-engines_6/package.nix  |  90 ++++++++++++++
 .../by-name/pr/prisma-engines_6/setup-hook.sh |   4 +
 pkgs/by-name/pr/prisma/package.nix            | 110 ------------------
 pkgs/by-name/pr/prisma/test-cli.nix           |  64 ----------
 pkgs/by-name/pr/prisma_6/package.nix          | 110 ++++++++++++++++++
 pkgs/by-name/pr/prisma_6/test-cli.nix         |  64 ++++++++++
 pkgs/by-name/um/umami/package.nix             |   8 +-
 pkgs/by-name/zi/zipline/package.nix           |  14 +--
 .../web-apps/pingvin-share/backend.nix        |   4 +-
 pkgs/top-level/aliases.nix                    |   2 +
 15 files changed, 310 insertions(+), 308 deletions(-)
 delete mode 100644 pkgs/by-name/pr/prisma-engines/package.nix
 delete mode 100644 pkgs/by-name/pr/prisma-engines/setup-hook.sh
 create mode 100644 pkgs/by-name/pr/prisma-engines_6/package.nix
 create mode 100644 pkgs/by-name/pr/prisma-engines_6/setup-hook.sh
 delete mode 100644 pkgs/by-name/pr/prisma/package.nix
 delete mode 100644 pkgs/by-name/pr/prisma/test-cli.nix
 create mode 100644 pkgs/by-name/pr/prisma_6/package.nix
 create mode 100644 pkgs/by-name/pr/prisma_6/test-cli.nix

diff --git a/pkgs/by-name/do/documenso/package.nix b/pkgs/by-name/do/documenso/package.nix
index 48bdbc537603..7d2f14d63774 100644
--- a/pkgs/by-name/do/documenso/package.nix
+++ b/pkgs/by-name/do/documenso/package.nix
@@ -6,8 +6,8 @@
   pixman,
   fetchFromGitHub,
   buildNpmPackage,
-  prisma,
-  prisma-engines,
+  prisma_6,
+  prisma-engines_6,
   vips,
   pkg-config,
   cairo,
@@ -34,9 +34,9 @@ buildNpmPackage {
 
   env.PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
 
-  env.PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines}/lib/libquery_engine.node";
-  env.PRISMA_QUERY_ENGINE_BINARY = "${prisma-engines}/bin/query-engine";
-  env.PRISMA_SCHEMA_ENGINE_BINARY = "${prisma-engines}/bin/schema-engine";
+  env.PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines_6}/lib/libquery_engine.node";
+  env.PRISMA_QUERY_ENGINE_BINARY = "${prisma-engines_6}/bin/query-engine";
+  env.PRISMA_SCHEMA_ENGINE_BINARY = "${prisma-engines_6}/bin/schema-engine";
   env.TURBO_NO_UPDATE_NOTIFIER = "true";
   env.TURBO_FORCE = "true";
   env.TURBO_REMOTE_CACHE_ENABLED = "false";
@@ -81,11 +81,11 @@ buildNpmPackage {
           cat > $out/bin/${pname} <<EOF
     #!${bash}/bin/bash
     export PKG_CONFIG_PATH=${openssl.dev}/lib/pkgconfig;
-    export PRISMA_QUERY_ENGINE_LIBRARY=${prisma-engines}/lib/libquery_engine.node
-    export PRISMA_QUERY_ENGINE_BINARY=${prisma-engines}/bin/query-engine
-    export PRISMA_SCHEMA_ENGINE_BINARY=${prisma-engines}
+    export PRISMA_QUERY_ENGINE_LIBRARY=${prisma-engines_6}/lib/libquery_engine.node
+    export PRISMA_QUERY_ENGINE_BINARY=${prisma-engines_6}/bin/query-engine
+    export PRISMA_SCHEMA_ENGINE_BINARY=${prisma-engines_6}
     cd $out/apps/remix
-    ${prisma}/bin/prisma migrate deploy --schema ../../packages/prisma/schema.prisma
+    ${prisma_6}/bin/prisma migrate deploy --schema ../../packages/prisma/schema.prisma
     ${nodejs}/bin/node build/server/main.js
     EOF
           chmod +x $out/bin/${pname}
diff --git a/pkgs/by-name/gh/ghostfolio/package.nix b/pkgs/by-name/gh/ghostfolio/package.nix
index 252ad1ce03f6..96a79d8bd7b8 100644
--- a/pkgs/by-name/gh/ghostfolio/package.nix
+++ b/pkgs/by-name/gh/ghostfolio/package.nix
@@ -5,8 +5,8 @@
   nodejs,
   faketty,
   openssl,
-  prisma,
-  prisma-engines,
+  prisma_6,
+  prisma-engines_6,
 }:
 
 buildNpmPackage rec {
@@ -30,7 +30,7 @@ buildNpmPackage rec {
   npmDepsHash = "sha256-EMLQUZaL6u5jsOgBa67bivUHItJo8JeGZLbIq6tJdgE=";
 
   nativeBuildInputs = [
-    prisma
+    prisma_6
     faketty
   ];
 
@@ -67,11 +67,11 @@ buildNpmPackage rec {
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ openssl ]} \
       ${lib.concatStringsSep " " (
         lib.mapAttrsToList (name: value: "--set ${name} ${lib.escapeShellArg value}") {
-          PRISMA_SCHEMA_ENGINE_BINARY = lib.getExe' prisma-engines "schema-engine";
-          PRISMA_QUERY_ENGINE_BINARY = lib.getExe' prisma-engines "query-engine";
-          PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines}/lib/libquery_engine.node";
-          PRISMA_INTROSPECTION_ENGINE_BINARY = lib.getExe' prisma-engines "introspection-engine";
-          PRISMA_FMT_BINARY = lib.getExe' prisma-engines "prisma-fmt";
+          PRISMA_SCHEMA_ENGINE_BINARY = lib.getExe' prisma-engines_6 "schema-engine";
+          PRISMA_QUERY_ENGINE_BINARY = lib.getExe' prisma-engines_6 "query-engine";
+          PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines_6}/lib/libquery_engine.node";
+          PRISMA_INTROSPECTION_ENGINE_BINARY = lib.getExe' prisma-engines_6 "introspection-engine";
+          PRISMA_FMT_BINARY = lib.getExe' prisma-engines_6 "prisma-fmt";
         }
       )}
 
diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
index f0fa1bda1f2b..3d8289cbbec3 100644
--- a/pkgs/by-name/li/linkwarden/package.nix
+++ b/pkgs/by-name/li/linkwarden/package.nix
@@ -13,8 +13,8 @@
   openssl,
   google-fonts,
   playwright-driver,
-  prisma,
-  prisma-engines,
+  prisma_6,
+  prisma-engines_6,
 }:
 
 let
@@ -80,7 +80,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeBinaryWrapper
     nodejs
-    prisma
+    prisma_6
     yarn-berry
     yarn-berry.yarnBerryConfigHook
   ];
@@ -104,9 +104,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   preBuild = ''
     export PRISMA_CLIENT_ENGINE_TYPE='binary'
-    export PRISMA_QUERY_ENGINE_LIBRARY="${prisma-engines}/lib/libquery_engine.node"
-    export PRISMA_QUERY_ENGINE_BINARY="${prisma-engines}/bin/query-engine"
-    export PRISMA_SCHEMA_ENGINE_BINARY="${prisma-engines}/bin/schema-engine"
+    export PRISMA_QUERY_ENGINE_LIBRARY="${prisma-engines_6}/lib/libquery_engine.node"
+    export PRISMA_QUERY_ENGINE_BINARY="${prisma-engines_6}/bin/query-engine"
+    export PRISMA_SCHEMA_ENGINE_BINARY="${prisma-engines_6}/bin/schema-engine"
   '';
 
   buildPhase = ''
@@ -155,7 +155,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ${lib.getExe' nodejs "npm"} start --prefix $out/share/linkwarden/apps/worker
     else
       echo "Starting server"
-      ${lib.getExe prisma} migrate deploy --schema $out/share/linkwarden/packages/prisma/schema.prisma \
+      ${lib.getExe prisma_6} migrate deploy --schema $out/share/linkwarden/packages/prisma/schema.prisma \
         && ${lib.getExe' nodejs "npm"} start --prefix $out/share/linkwarden/apps/web -- -H \$LINKWARDEN_HOST -p \$LINKWARDEN_PORT
     fi
     " > $out/bin/start.sh
@@ -170,9 +170,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         ]
       }" \
       --set-default PRISMA_CLIENT_ENGINE_TYPE 'binary' \
-      --set-default PRISMA_QUERY_ENGINE_LIBRARY "${prisma-engines}/lib/libquery_engine.node" \
-      --set-default PRISMA_QUERY_ENGINE_BINARY "${prisma-engines}/bin/query-engine" \
-      --set-default PRISMA_SCHEMA_ENGINE_BINARY "${prisma-engines}/bin/schema-engine" \
+      --set-default PRISMA_QUERY_ENGINE_LIBRARY "${prisma-engines_6}/lib/libquery_engine.node" \
+      --set-default PRISMA_QUERY_ENGINE_BINARY "${prisma-engines_6}/bin/query-engine" \
+      --set-default PRISMA_SCHEMA_ENGINE_BINARY "${prisma-engines_6}/bin/schema-engine" \
       --set-default PLAYWRIGHT_LAUNCH_OPTIONS_EXECUTABLE_PATH ${playwright-driver.browsers-chromium}/chromium-*/chrome-linux/chrome \
       --set-default LINKWARDEN_CACHE_DIR /var/cache/linkwarden \
       --set-default LINKWARDEN_HOST localhost \
diff --git a/pkgs/by-name/pr/prisma-engines/package.nix b/pkgs/by-name/pr/prisma-engines/package.nix
deleted file mode 100644
index 4cc6faae054a..000000000000
--- a/pkgs/by-name/pr/prisma-engines/package.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  openssl,
-  pkg-config,
-  protobuf,
-  rustPlatform,
-  stdenv,
-}:
-
-# Updating this package will force an update for prisma. The
-# version of prisma-engines and prisma must be the same for them to
-# function correctly.
-rustPlatform.buildRustPackage rec {
-  pname = "prisma-engines";
-  version = "6.18.0";
-
-  src = fetchFromGitHub {
-    owner = "prisma";
-    repo = "prisma-engines";
-    rev = version;
-    hash = "sha256-p198o8ON5mGPCxK+gE0mW+JVyQlNsCsqwa8D4MNBkpA=";
-  };
-
-  cargoHash = "sha256-bNl04GoxLX+B8dPgqWL/VarreBVebjwNDwQjtQcJnsg=";
-
-  # Use system openssl.
-  OPENSSL_NO_VENDOR = 1;
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ openssl ];
-
-  preBuild = ''
-    export OPENSSL_DIR=${lib.getDev openssl}
-    export OPENSSL_LIB_DIR=${lib.getLib openssl}/lib
-
-    export PROTOC=${protobuf}/bin/protoc
-    export PROTOC_INCLUDE="${protobuf}/include";
-
-    export SQLITE_MAX_VARIABLE_NUMBER=250000
-    export SQLITE_MAX_EXPR_DEPTH=10000
-
-    export GIT_HASH=0000000000000000000000000000000000000000
-  '';
-
-  cargoBuildFlags = [
-    "-p"
-    "query-engine"
-    "-p"
-    "query-engine-node-api"
-    "-p"
-    "schema-engine-cli"
-    "-p"
-    "prisma-fmt"
-  ];
-
-  postInstall = ''
-    mv $out/lib/libquery_engine${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libquery_engine.node
-  '';
-
-  # Tests are long to compile
-  doCheck = false;
-
-  setupHook = ./setup-hook.sh;
-
-  meta = {
-    description = "Collection of engines that power the core stack for Prisma";
-    homepage = "https://www.prisma.io/";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
-    mainProgram = "prisma";
-    maintainers = with lib.maintainers; [
-      tomhoule
-      aqrln
-    ];
-  };
-}
-
-### Troubleshooting
-# Here's an example application using Prisma with Nix: https://github.com/pimeys/nix-prisma-example
-# At example's `flake.nix` shellHook, notice the requirement of defining environment variables for prisma, it's values will show on `prisma --version`.
-# Read the example's README: https://github.com/pimeys/nix-prisma-example/blob/main/README.md
-# Prisma requires 2 packages, `prisma-engines` and `prisma`, to be at *exact* same versions.
-# Certify at `package.json` that dependencies "@prisma/client" and "prisma" are equal, meaning no caret (`^`) in version.
-# Configure NPM to use exact version: `npm config set save-exact=true`
-# Delete `package-lock.json`, delete `node_modules` directory and run `npm install`.
-# Run prisma client from `node_modules/.bin/prisma`.
-# Run `./node_modules/.bin/prisma --version` and check if both prisma packages versions are equal, current platform is `linux-nixos`, and other keys equal to the prisma environment variables you defined for prisma.
-# Test prisma with `generate`, `db push`, etc. It should work. If not, open an issue.
diff --git a/pkgs/by-name/pr/prisma-engines/setup-hook.sh b/pkgs/by-name/pr/prisma-engines/setup-hook.sh
deleted file mode 100644
index 9579b47666bf..000000000000
--- a/pkgs/by-name/pr/prisma-engines/setup-hook.sh
+++ /dev/null
@@ -1,4 +0,0 @@
-export PRISMA_SCHEMA_ENGINE_BINARY="@out@/bin/schema-engine"
-export PRISMA_QUERY_ENGINE_BINARY="@out@/bin/query-engine"
-export PRISMA_QUERY_ENGINE_LIBRARY="@out@/lib/libquery_engine.node"
-export PRISMA_FMT_BINARY="@out@/bin/prisma-fmt"
diff --git a/pkgs/by-name/pr/prisma-engines_6/package.nix b/pkgs/by-name/pr/prisma-engines_6/package.nix
new file mode 100644
index 000000000000..bc4ed481a259
--- /dev/null
+++ b/pkgs/by-name/pr/prisma-engines_6/package.nix
@@ -0,0 +1,90 @@
+{
+  fetchFromGitHub,
+  lib,
+  openssl,
+  pkg-config,
+  protobuf,
+  rustPlatform,
+  stdenv,
+}:
+
+# Updating this package will force an update for prisma. The
+# version of prisma-engines and prisma must be the same for them to
+# function correctly.
+rustPlatform.buildRustPackage rec {
+  pname = "prisma-engines_6";
+  version = "6.18.0";
+
+  src = fetchFromGitHub {
+    owner = "prisma";
+    repo = "prisma-engines";
+    rev = version;
+    hash = "sha256-p198o8ON5mGPCxK+gE0mW+JVyQlNsCsqwa8D4MNBkpA=";
+  };
+
+  cargoHash = "sha256-bNl04GoxLX+B8dPgqWL/VarreBVebjwNDwQjtQcJnsg=";
+
+  # Use system openssl.
+  OPENSSL_NO_VENDOR = 1;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  preBuild = ''
+    export OPENSSL_DIR=${lib.getDev openssl}
+    export OPENSSL_LIB_DIR=${lib.getLib openssl}/lib
+
+    export PROTOC=${protobuf}/bin/protoc
+    export PROTOC_INCLUDE="${protobuf}/include";
+
+    export SQLITE_MAX_VARIABLE_NUMBER=250000
+    export SQLITE_MAX_EXPR_DEPTH=10000
+
+    export GIT_HASH=0000000000000000000000000000000000000000
+  '';
+
+  cargoBuildFlags = [
+    "-p"
+    "query-engine"
+    "-p"
+    "query-engine-node-api"
+    "-p"
+    "schema-engine-cli"
+    "-p"
+    "prisma-fmt"
+  ];
+
+  postInstall = ''
+    mv $out/lib/libquery_engine${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libquery_engine.node
+  '';
+
+  # Tests are long to compile
+  doCheck = false;
+
+  setupHook = ./setup-hook.sh;
+
+  meta = {
+    description = "Collection of engines that power the core stack for Prisma";
+    homepage = "https://www.prisma.io/";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    mainProgram = "prisma";
+    maintainers = with lib.maintainers; [
+      tomhoule
+      aqrln
+    ];
+  };
+}
+
+### Troubleshooting
+# Here's an example application using Prisma with Nix: https://github.com/pimeys/nix-prisma-example
+# At example's `flake.nix` shellHook, notice the requirement of defining environment variables for prisma, it's values will show on `prisma --version`.
+# Read the example's README: https://github.com/pimeys/nix-prisma-example/blob/main/README.md
+# Prisma requires 2 packages, `prisma-engines` and `prisma`, to be at *exact* same versions.
+# Certify at `package.json` that dependencies "@prisma/client" and "prisma" are equal, meaning no caret (`^`) in version.
+# Configure NPM to use exact version: `npm config set save-exact=true`
+# Delete `package-lock.json`, delete `node_modules` directory and run `npm install`.
+# Run prisma client from `node_modules/.bin/prisma`.
+# Run `./node_modules/.bin/prisma --version` and check if both prisma packages versions are equal, current platform is `linux-nixos`, and other keys equal to the prisma environment variables you defined for prisma.
+# Test prisma with `generate`, `db push`, etc. It should work. If not, open an issue.
diff --git a/pkgs/by-name/pr/prisma-engines_6/setup-hook.sh b/pkgs/by-name/pr/prisma-engines_6/setup-hook.sh
new file mode 100644
index 000000000000..9579b47666bf
--- /dev/null
+++ b/pkgs/by-name/pr/prisma-engines_6/setup-hook.sh
@@ -0,0 +1,4 @@
+export PRISMA_SCHEMA_ENGINE_BINARY="@out@/bin/schema-engine"
+export PRISMA_QUERY_ENGINE_BINARY="@out@/bin/query-engine"
+export PRISMA_QUERY_ENGINE_LIBRARY="@out@/lib/libquery_engine.node"
+export PRISMA_FMT_BINARY="@out@/bin/prisma-fmt"
diff --git a/pkgs/by-name/pr/prisma/package.nix b/pkgs/by-name/pr/prisma/package.nix
deleted file mode 100644
index c11cf736c986..000000000000
--- a/pkgs/by-name/pr/prisma/package.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenv,
-  nodejs,
-  pnpm_10,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  prisma-engines,
-  jq,
-  makeWrapper,
-  moreutils,
-  callPackage,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "prisma";
-  version = "6.18.0";
-
-  src = fetchFromGitHub {
-    owner = "prisma";
-    repo = "prisma";
-    rev = finalAttrs.version;
-    hash = "sha256-+WRWa59HlHN2CsYZfr/ptdW3iOuOPfDil8sLR5dWRA4=";
-  };
-
-  nativeBuildInputs = [
-    nodejs
-    pnpmConfigHook
-    pnpm_10
-    jq
-    makeWrapper
-    moreutils
-  ];
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
-    pnpm = pnpm_10;
-    fetcherVersion = 1;
-    hash = "sha256-Et1UiZO2zyw9FHW0OuYK7AMfhIy5j7Q7GDQjaL6gjyg=";
-  };
-
-  patchPhase = ''
-    runHook prePatch
-
-    for package in packages/*; do
-      jq --arg version $version '.version = $version' $package/package.json | sponge $package/package.json
-    done
-
-    runHook postPatch
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    pnpm build
-
-    runHook postBuild
-  '';
-
-  # FIXME: Use pnpm deploy: https://github.com/pnpm/pnpm/issues/5315
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib/prisma
-
-    # Fetch CLI workspace dependencies
-    deps_json=$(pnpm list --filter ./packages/cli --prod --depth Infinity --json)
-    deps=$(jq -r '[.. | strings | select(startswith("link:../")) | sub("^link:../"; "")] | unique[]' <<< "$deps_json")
-
-    # Remove unnecessary external dependencies
-    find . -name node_modules -type d -prune -exec rm -rf {} +
-    pnpm install --offline --ignore-scripts --frozen-lockfile --prod
-    cp -r node_modules $out/lib/prisma
-
-    # Only install cli and its workspace dependencies
-    for package in cli $deps; do
-      filename=$(npm pack --json ./packages/$package | jq -r '.[].filename')
-      mkdir -p $out/lib/prisma/packages/$package
-      [ -d "packages/$package/node_modules" ] && \
-        cp -r packages/$package/node_modules $out/lib/prisma/packages/$package
-      tar xf $filename --strip-components=1 -C $out/lib/prisma/packages/$package
-    done
-
-    # Remove dangling symlinks to packages we didn't copy to $out
-    find $out/lib/prisma/node_modules/.pnpm/node_modules -type l -exec test ! -e {} \; -delete
-
-    makeWrapper "${lib.getExe nodejs}" "$out/bin/prisma" \
-      --add-flags "$out/lib/prisma/packages/cli/build/index.js" \
-      --set PRISMA_SCHEMA_ENGINE_BINARY ${prisma-engines}/bin/schema-engine \
-      --set PRISMA_QUERY_ENGINE_BINARY ${prisma-engines}/bin/query-engine \
-      --set PRISMA_QUERY_ENGINE_LIBRARY ${lib.getLib prisma-engines}/lib/libquery_engine.node
-
-    runHook postInstall
-  '';
-
-  dontStrip = true;
-
-  passthru.tests = {
-    cli = callPackage ./test-cli.nix { };
-  };
-
-  meta = {
-    description = "Next-generation ORM for Node.js and TypeScript";
-    homepage = "https://www.prisma.io/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ aqrln ];
-    mainProgram = "prisma";
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/pr/prisma/test-cli.nix b/pkgs/by-name/pr/prisma/test-cli.nix
deleted file mode 100644
index d0449df3fc05..000000000000
--- a/pkgs/by-name/pr/prisma/test-cli.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  runCommand,
-  prisma,
-  prisma-engines,
-  sqlite-interactive,
-}:
-
-let
-  prismaMajorVersion = lib.versions.majorMinor prisma.version;
-  enginesMajorVersion = lib.versions.majorMinor prisma-engines.version;
-in
-runCommand "prisma-cli-tests"
-  {
-    nativeBuildInputs = [
-      prisma
-      sqlite-interactive
-    ];
-    meta.timeout = 60;
-  }
-  ''
-    mkdir $out
-    cd $out
-
-    if [ "${prismaMajorVersion}" != "${enginesMajorVersion}" ]; then
-      echo "prisma in version ${prismaMajorVersion} and prisma-engines in ${enginesMajorVersion}. Major versions must match."
-      exit 1
-    fi
-
-    # Ensure CLI runs
-    prisma --help > /dev/null
-
-    # Init a new project
-    prisma init > /dev/null
-
-    # Create a simple data model
-    cat << EOF > prisma/schema.prisma
-    datasource db {
-      provider = "sqlite"
-      url      = "file:test.db"
-    }
-
-    generator js {
-      provider = "prisma-client-js"
-    }
-
-    model A {
-      id Int    @id @default(autoincrement())
-      b  String @default("foo")
-    }
-    EOF
-
-    # Format
-    prisma format > /dev/null
-
-    # Create the database
-    prisma db push --skip-generate > /dev/null
-
-    # The database file should exist and be a SQLite database
-    sqlite3 prisma/test.db "SELECT id, b FROM A" > /dev/null
-
-    # Introspect the database
-    prisma db pull > /dev/null
-  ''
diff --git a/pkgs/by-name/pr/prisma_6/package.nix b/pkgs/by-name/pr/prisma_6/package.nix
new file mode 100644
index 000000000000..cb8270d8161e
--- /dev/null
+++ b/pkgs/by-name/pr/prisma_6/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  nodejs,
+  pnpm_10,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  prisma-engines_6,
+  jq,
+  makeWrapper,
+  moreutils,
+  callPackage,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prisma_6";
+  version = "6.18.0";
+
+  src = fetchFromGitHub {
+    owner = "prisma";
+    repo = "prisma";
+    rev = finalAttrs.version;
+    hash = "sha256-+WRWa59HlHN2CsYZfr/ptdW3iOuOPfDil8sLR5dWRA4=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm_10
+    jq
+    makeWrapper
+    moreutils
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_10;
+    fetcherVersion = 1;
+    hash = "sha256-Et1UiZO2zyw9FHW0OuYK7AMfhIy5j7Q7GDQjaL6gjyg=";
+  };
+
+  patchPhase = ''
+    runHook prePatch
+
+    for package in packages/*; do
+      jq --arg version $version '.version = $version' $package/package.json | sponge $package/package.json
+    done
+
+    runHook postPatch
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+
+    runHook postBuild
+  '';
+
+  # FIXME: Use pnpm deploy: https://github.com/pnpm/pnpm/issues/5315
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/prisma
+
+    # Fetch CLI workspace dependencies
+    deps_json=$(pnpm list --filter ./packages/cli --prod --depth Infinity --json)
+    deps=$(jq -r '[.. | strings | select(startswith("link:../")) | sub("^link:../"; "")] | unique[]' <<< "$deps_json")
+
+    # Remove unnecessary external dependencies
+    find . -name node_modules -type d -prune -exec rm -rf {} +
+    pnpm install --offline --ignore-scripts --frozen-lockfile --prod
+    cp -r node_modules $out/lib/prisma
+
+    # Only install cli and its workspace dependencies
+    for package in cli $deps; do
+      filename=$(npm pack --json ./packages/$package | jq -r '.[].filename')
+      mkdir -p $out/lib/prisma/packages/$package
+      [ -d "packages/$package/node_modules" ] && \
+        cp -r packages/$package/node_modules $out/lib/prisma/packages/$package
+      tar xf $filename --strip-components=1 -C $out/lib/prisma/packages/$package
+    done
+
+    # Remove dangling symlinks to packages we didn't copy to $out
+    find $out/lib/prisma/node_modules/.pnpm/node_modules -type l -exec test ! -e {} \; -delete
+
+    makeWrapper "${lib.getExe nodejs}" "$out/bin/prisma" \
+      --add-flags "$out/lib/prisma/packages/cli/build/index.js" \
+      --set PRISMA_SCHEMA_ENGINE_BINARY ${prisma-engines_6}/bin/schema-engine \
+      --set PRISMA_QUERY_ENGINE_BINARY ${prisma-engines_6}/bin/query-engine \
+      --set PRISMA_QUERY_ENGINE_LIBRARY ${lib.getLib prisma-engines_6}/lib/libquery_engine.node
+
+    runHook postInstall
+  '';
+
+  dontStrip = true;
+
+  passthru.tests = {
+    cli = callPackage ./test-cli.nix { };
+  };
+
+  meta = {
+    description = "Next-generation ORM for Node.js and TypeScript";
+    homepage = "https://www.prisma.io/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aqrln ];
+    mainProgram = "prisma";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/pr/prisma_6/test-cli.nix b/pkgs/by-name/pr/prisma_6/test-cli.nix
new file mode 100644
index 000000000000..72f0f22af251
--- /dev/null
+++ b/pkgs/by-name/pr/prisma_6/test-cli.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  runCommand,
+  prisma_6,
+  prisma-engines_6,
+  sqlite-interactive,
+}:
+
+let
+  prismaMajorVersion = lib.versions.majorMinor prisma_6.version;
+  enginesMajorVersion = lib.versions.majorMinor prisma-engines_6.version;
+in
+runCommand "prisma-cli-tests"
+  {
+    nativeBuildInputs = [
+      prisma_6
+      sqlite-interactive
+    ];
+    meta.timeout = 60;
+  }
+  ''
+    mkdir $out
+    cd $out
+
+    if [ "${prismaMajorVersion}" != "${enginesMajorVersion}" ]; then
+      echo "prisma in version ${prismaMajorVersion} and prisma-engines in ${enginesMajorVersion}. Major versions must match."
+      exit 1
+    fi
+
+    # Ensure CLI runs
+    prisma --help > /dev/null
+
+    # Init a new project
+    prisma init > /dev/null
+
+    # Create a simple data model
+    cat << EOF > prisma/schema.prisma
+    datasource db {
+      provider = "sqlite"
+      url      = "file:test.db"
+    }
+
+    generator js {
+      provider = "prisma-client-js"
+    }
+
+    model A {
+      id Int    @id @default(autoincrement())
+      b  String @default("foo")
+    }
+    EOF
+
+    # Format
+    prisma format > /dev/null
+
+    # Create the database
+    prisma db push --skip-generate > /dev/null
+
+    # The database file should exist and be a SQLite database
+    sqlite3 prisma/test.db "SELECT id, b FROM A" > /dev/null
+
+    # Introspect the database
+    prisma db pull > /dev/null
+  ''
diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index 3f638bbc4460..1726d7e8acde 100644
--- a/pkgs/by-name/um/umami/package.nix
+++ b/pkgs/by-name/um/umami/package.nix
@@ -9,8 +9,8 @@
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpm,
-  prisma,
-  prisma-engines,
+  prisma_6,
+  prisma-engines_6,
   openssl,
   rustPlatform,
   # build variables
@@ -41,7 +41,7 @@ let
 
   # Pin the specific version of prisma to the one used by upstream
   # to guarantee compatibility.
-  prisma-engines' = prisma-engines.overrideAttrs (old: rec {
+  prisma-engines' = prisma-engines_6.overrideAttrs (old: rec {
     version = "6.19.0";
     src = fetchFromGitHub {
       owner = "prisma";
@@ -57,7 +57,7 @@ let
       hash = cargoHash;
     };
   });
-  prisma' = (prisma.override { prisma-engines = prisma-engines'; }).overrideAttrs (old: rec {
+  prisma' = (prisma_6.override { prisma-engines_6 = prisma-engines'; }).overrideAttrs (old: rec {
     version = "6.19.0";
     src = fetchFromGitHub {
       owner = "prisma";
diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
index 4fd324064a41..c98e2c0cbb37 100644
--- a/pkgs/by-name/zi/zipline/package.nix
+++ b/pkgs/by-name/zi/zipline/package.nix
@@ -7,7 +7,7 @@
   pnpmConfigHook,
   nodejs_24,
   makeWrapper,
-  prisma-engines,
+  prisma-engines_6,
   ffmpeg,
   openssl,
   vips,
@@ -24,11 +24,11 @@ let
     NEXT_TELEMETRY_DISABLED = "1";
     FFMPEG_PATH = lib.getExe ffmpeg;
     FFPROBE_PATH = lib.getExe' ffmpeg "ffprobe";
-    PRISMA_SCHEMA_ENGINE_BINARY = lib.getExe' prisma-engines "schema-engine";
-    PRISMA_QUERY_ENGINE_BINARY = lib.getExe' prisma-engines "query-engine";
-    PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines}/lib/libquery_engine.node";
-    PRISMA_INTROSPECTION_ENGINE_BINARY = lib.getExe' prisma-engines "introspection-engine";
-    PRISMA_FMT_BINARY = lib.getExe' prisma-engines "prisma-fmt";
+    PRISMA_SCHEMA_ENGINE_BINARY = lib.getExe' prisma-engines_6 "schema-engine";
+    PRISMA_QUERY_ENGINE_BINARY = lib.getExe' prisma-engines_6 "query-engine";
+    PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines_6}/lib/libquery_engine.node";
+    PRISMA_INTROSPECTION_ENGINE_BINARY = lib.getExe' prisma-engines_6 "introspection-engine";
+    PRISMA_FMT_BINARY = lib.getExe' prisma-engines_6 "prisma-fmt";
   };
 
   pnpm' = pnpm_10.override { nodejs = nodejs_24; };
@@ -128,7 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    inherit prisma-engines;
+    prisma-engines = prisma-engines_6;
     tests = { inherit (nixosTests) zipline; };
     updateScript = nix-update-script { };
   };
diff --git a/pkgs/servers/web-apps/pingvin-share/backend.nix b/pkgs/servers/web-apps/pingvin-share/backend.nix
index fc9ea5c55c17..7c259ca80faa 100644
--- a/pkgs/servers/web-apps/pingvin-share/backend.nix
+++ b/pkgs/servers/web-apps/pingvin-share/backend.nix
@@ -3,7 +3,7 @@
   buildNpmPackage,
   vips,
   pkg-config,
-  prisma,
+  prisma_6,
   src,
   version,
   nixosTests,
@@ -28,7 +28,7 @@ buildNpmPackage {
   buildInputs = [ vips ];
   nativeBuildInputs = [
     pkg-config
-    prisma
+    prisma_6
   ];
 
   npmDepsHash = "sha256-bc2suSGa7YTonIhUxEtNzdIUeUBubwJ6upW2tydVCnU=";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 37d78111672e..81c8ed47300d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1310,6 +1310,8 @@ mapAliases {
   preload = throw "'preload' has been removed due to lack of usage and being broken since its introduction into nixpkgs"; # Added 2025-11-29
   presage = throw "presage has been removed, as it has been unmaintained since 2018"; # Added 2025-06-19
   preserves-nim = throw "'preserves-nim' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
+  prisma = prisma_6; # Added 2026-02-19
+  prisma-engines = prisma-engines_6; # Added 2026-02-19
   private-gpt = throw "'private-gpt' has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2025-07-28
   probe-rs = throw "'probe-rs' has been renamed to/replaced by 'probe-rs-tools'"; # Converted to throw 2025-10-27
   proj_7 = throw "proj_7 has been removed, as it was broken and unused"; # Added 2025-09-16
