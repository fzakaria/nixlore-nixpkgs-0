From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/85] lmstudio: build lms CLI from source instead of binary patching
Date: Sun, 24 May 2026 16:41:08 +0000
Message-ID: <523674.patch.c06f3c30f075@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/c06f3c30f0759300326550f7369e286138877d6e
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the lms CLI from the lmstudio-ai/lmstudio-js monorepo source
(MIT licensed) instead of extracting and binary-patching the compiled
bun binary from the AppImage. The foreground patches are now applied
directly to the TypeScript source before building.

This replaces the fragile JS extraction + substituteInPlace + bun
recompile approach with a proper source build using the upstream
build pipeline (tsc → rollup → bun compile).

The source-built lms is shared between linux.nix and darwin.nix.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/lm/lmstudio/darwin.nix  |  12 ++-
 pkgs/by-name/lm/lmstudio/linux.nix   | 136 +-------------------------
 pkgs/by-name/lm/lmstudio/lms.nix     | 139 +++++++++++++++++++++++++++
 pkgs/by-name/lm/lmstudio/package.nix |   8 +-
 4 files changed, 155 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/by-name/lm/lmstudio/lms.nix

diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
index d857fb008c29..aef8083c4f68 100644
--- a/pkgs/by-name/lm/lmstudio/darwin.nix
+++ b/pkgs/by-name/lm/lmstudio/darwin.nix
@@ -9,6 +9,7 @@
   url,
   hash,
   passthru,
+  lms,
 }:
 stdenv.mkDerivation {
   inherit meta pname version;
@@ -26,7 +27,7 @@ stdenv.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/Applications
+    mkdir -p $out/Applications $out/bin
     cp -r *.app $out/Applications
 
     # Bypass the /Applications path check in the main index.js
@@ -38,10 +39,11 @@ stdenv.mkDerivation {
     local indexJs="$out/Applications/LM Studio.app/Contents/Resources/app/.webpack/main/index.js"
     substituteInPlace "$indexJs" --replace-quiet "'/Applications'" "'/'"
 
-    # Re-sign the main executable, otherwise macOS reports the app as damaged
-    appBundle="$out/Applications/LM Studio.app"
-    mainExe="$appBundle/Contents/MacOS/LM Studio"
-    codesign --force --sign - "$mainExe"
+    # lms cli tool — built from source via lms.nix
+    install -m 755 ${lms}/bin/lms $out/bin/
+
+    # Re-sign the app bundle after patching, otherwise macOS reports it as damaged
+    codesign --force --deep --sign - "$out/Applications/LM Studio.app"
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/lm/lmstudio/linux.nix b/pkgs/by-name/lm/lmstudio/linux.nix
index 5399405daf94..a094716d147f 100644
--- a/pkgs/by-name/lm/lmstudio/linux.nix
+++ b/pkgs/by-name/lm/lmstudio/linux.nix
@@ -10,8 +10,7 @@
   lib,
   passthru,
   graphicsmagick,
-  bun,
-  python3,
+  lms,
 }:
 let
   src = fetchurl { inherit url hash; };
@@ -27,7 +26,7 @@ appimageTools.wrapType2 {
     passthru
     ;
 
-  nativeBuildInputs = [ graphicsmagick bun python3 ];
+  nativeBuildInputs = [ graphicsmagick ];
 
   extraPkgs = pkgs: [ pkgs.ocl-icd ];
 
@@ -50,135 +49,8 @@ appimageTools.wrapType2 {
     substituteInPlace $out/share/applications/lm-studio.desktop \
       --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=lm-studio'
 
-    # lms cli tool — extract JS from bun binary, apply foreground patches, recompile
-    local lmsBin="${appimageContents}/resources/app/.webpack/lms"
-    python3 -c "
-import struct, sys
-with open('$lmsBin', 'rb') as f:
-    f.seek(0, 2)
-    size = f.tell()
-    # Find the start of the JS source (shebang line)
-    f.seek(0)
-    data = f.read()
-    start = data.find(b'#!/usr/bin/env node')
-    # Find the end of JS source (first null byte after start)
-    end = data.index(b'\x00', start)
-    js = data[start:end]
-    with open('lms-source.js', 'wb') as out:
-        out.write(js)
-    print(f'Extracted {len(js)} bytes of JS from offset {start}', file=sys.stderr)
-"
-
-    # Apply foreground patches to the extracted JS source
-    # Patch 1: Add foreground to findOrStartLlmster destructuring
-    substituteInPlace lms-source.js \
-      --replace-fail \
-        'const { installLlmster, maxAttempts = 60, pollIntervalMs = 1000 } = options;' \
-        'const { installLlmster, maxAttempts = 60, pollIntervalMs = 1000, foreground = false } = options;'
-
-    # Patch 2: Capture child from wakeUpServiceFromLocation and block in foreground mode
-    substituteInPlace lms-source.js \
-      --replace-fail \
-        'wakeUpServiceFromLocation(logger, installLocation, isDaemon);' \
-        'const child = wakeUpServiceFromLocation(logger, installLocation, isDaemon, foreground);'
-
-    substituteInPlace lms-source.js \
-      --replace-fail \
-        'logger.debug(`LM Studio daemon became available at port ''${serverStatus2}`);
-      logger.debug(`package=''${serverStatus2.package}, version=''${serverStatus2.version}`);
-      return serverStatus2;' \
-        'logger.debug(`LM Studio daemon became available at port ''${serverStatus2}`);
-      logger.debug(`package=''${serverStatus2.package}, version=''${serverStatus2.version}`);
-      if (foreground && child !== null) { await new Promise((resolve3, reject) => { child.on("exit", (code, signal) => { if (code === 0 || signal === "SIGTERM" || signal === "SIGINT") { resolve3(); } else { reject(new Error(`LM Studio daemon exited with code ''${code}, signal ''${signal}`)); } }); child.on("error", reject); }); }
-      return serverStatus2;'
-
-    # Patch 3: Add foreground parameter to wakeUpServiceFromLocation
-    substituteInPlace lms-source.js \
-      --replace-fail \
-        'function wakeUpServiceFromLocation(logger, installLocation, isDaemon) {' \
-        'function wakeUpServiceFromLocation(logger, installLocation, isDaemon, foreground = false) {'
-
-    # Patch 4: Add foreground spawn mode before existing spawn
-    substituteInPlace lms-source.js \
-      --replace-fail \
-        'try {
-    if (false) {} else {
-      const child = spawn(path, args, {
-        cwd: cwd3,
-        detached: true,
-        stdio: "ignore",
-        env: env3
-      });
-      child.unref();
-      logger.debug("LM Studio daemon process spawned.");
-    }
-  } catch (e) {
-    logger.debug("Failed to launch LM Studio daemon process:", e);
-  }
-}' \
-        'try {
-    if (foreground && process.platform !== "win32") {
-      const child = spawn(path, args, { cwd: cwd3, detached: false, stdio: "inherit", env: env3 });
-      logger.debug(`LM Studio daemon process spawned in foreground (PID ''${child.pid}).`);
-      return child;
-    }
-    if (false) {} else {
-      const child = spawn(path, args, {
-        cwd: cwd3,
-        detached: true,
-        stdio: "ignore",
-        env: env3
-      });
-      child.unref();
-      logger.debug("LM Studio daemon process spawned.");
-    }
-  } catch (e) {
-    logger.debug("Failed to launch LM Studio daemon process:", e);
-  }
-  return null;
-}'
-
-    # Patch 5: Add --foreground CLI option to server start command
-    substituteInPlace lms-source.js \
-      --replace-fail \
-        'required if you are developing a web application.
-    `);' \
-        'required if you are developing a web application.
-    `).option("--foreground", text$1`
-      Run the daemon in the foreground instead of detaching it. The process will block until the
-      daemon exits. Useful for process supervisors (systemd, launchd, etc.) that need to own the
-      daemon lifecycle.
-    `);'
-
-    # Patch 6: Destructure foreground in server start action and pass to createClient
-    substituteInPlace lms-source.js \
-      --replace-fail \
-        'const { port, bind, cors = false, ...logArgs } = options;' \
-        'const { port, bind, cors = false, foreground = false, ...logArgs } = options;'
-
-    # Patch 7: Pass foreground to createClient
-    # Need to find the right createClient call - the one in the server start action
-    # The compiled source uses args2 as the parameter name in createClient
-    substituteInPlace lms-source.js \
-      --replace-fail \
-        'await createClient(logger2, logArgs), true);' \
-        'await createClient(logger2, { ...logArgs, foreground }), true);'
-
-    # Patch 8: Forward foreground from createClient args to findOrStartLlmster
-    substituteInPlace lms-source.js \
-      --replace-fail \
-        'const serverStatus = await findOrStartLlmster({
-      logger: logger2
-    });' \
-        'const serverStatus = await findOrStartLlmster({
-      logger: logger2,
-      foreground: args2.foreground
-    });'
-
-    # Recompile with bun
-    bun build --compile lms-source.js --outfile lms-patched
-
-    install -m 755 lms-patched $out/bin/lms
+    # lms cli tool — built from source via lms.nix
+    install -m 755 ${lms}/bin/lms $out/bin/
 
     patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/bin/lms
   '';
diff --git a/pkgs/by-name/lm/lmstudio/lms.nix b/pkgs/by-name/lm/lmstudio/lms.nix
new file mode 100644
index 000000000000..53e552a4334f
--- /dev/null
+++ b/pkgs/by-name/lm/lmstudio/lms.nix
@@ -0,0 +1,139 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs_25,
+  bun,
+  cacert,
+}:
+let
+  rev = "6115b40e54f94171a1618c1825a3bc716974935b";
+  lmsCliRev = "0b2a176";
+
+  src = fetchFromGitHub {
+    owner = "lmstudio-ai";
+    repo = "lmstudio-js";
+    inherit rev;
+    hash = "sha256-ZuDKjdORsBlzO69j5XZ9hPwWtCGu8pcivG+FPIcOsC0=";
+    fetchSubmodules = true;
+  };
+
+  # Fixed-output derivation to fetch npm dependencies
+  npmDeps = stdenv.mkDerivation {
+    pname = "lms-npm-deps";
+    version = "0.3.43";
+
+    inherit src;
+
+    nativeBuildInputs = [ nodejs_25 cacert ];
+
+    buildPhase = ''
+      export HOME=$TMPDIR
+      npm install --ignore-scripts
+    '';
+
+    installPhase = ''
+      # Remove ALL broken symlinks (workspace links point to source tree paths)
+      find node_modules -type l ! -exec test -e {} \; -print -delete
+      mv node_modules $out
+    '';
+
+    # Workspace symlinks pointing to publish/ and scaffolds/ dirs are fine to remove
+    # but we also need to remove top-level workspace package dirs (lms, lmstudio)
+    dontFixup = true;
+
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+    outputHash = "sha256-PdJBe6K9AvkM5iAv7wL1bdSdesDSMO6ewx0S+yc7sOU=";
+
+    impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+  };
+in
+stdenv.mkDerivation {
+  pname = "lms";
+  version = "0.3.43";
+
+  inherit src;
+
+  patchPhase = ''
+    runHook prePatch
+    patch -p1 -d packages/lms-cli < ${./lms-foreground.patch}
+    patch -p1 < ${./lmstudio-js-foreground.patch}
+    runHook postPatch
+  '';
+
+  nativeBuildInputs = [ nodejs_25 bun ];
+
+  env.TURBO_TELEMETRY_DISABLED = "1";
+  env.DO_NOT_TRACK = "1";
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Link pre-fetched dependencies
+    cp -r ${npmDeps} node_modules
+    chmod -R u+w node_modules
+
+    # Fix shebangs in .bin scripts (they use #!/usr/bin/env which doesn't exist in sandbox)
+    patchShebangs node_modules
+
+    # Re-create workspace symlinks that were removed from the FOD
+    for pkg in packages/lms-cli packages/lms-client packages/lms-common-server \
+               packages/lms-common packages/lms-communication-client \
+               packages/lms-communication-mock packages/lms-communication-server \
+               packages/lms-communication packages/lms-es-plugin-runner \
+               packages/lms-external-backend-interfaces packages/lms-isomorphic \
+               packages/lms-json-schema packages/lms-kv-config packages/lms-lmstudio \
+               packages/lms-shared-types packages/template \
+               publish/cli publish/lms publish/lmstudio publish/sdk \
+               scaffolds/node-typescript scaffolds/node-typescript-empty; do
+      name=$(node -e "try{console.log(require('./$pkg/package.json').name)}catch(e){}")
+      if [ -n "$name" ] && [ -d "$pkg" ]; then
+        scope_dir="node_modules/$(dirname "$name")"
+        mkdir -p "$scope_dir"
+        ln -sfn "$(pwd)/$pkg" "node_modules/$name"
+      fi
+    done
+
+    # 1. Generate ESM package.json shims
+    npm run gen
+
+    # 2. Build all workspace packages
+    npx tsc --build tsconfig.build.json
+
+    # 3. Build the SDK (needed by lms-cli)
+    npx turbo run build --filter=@lmstudio/sdk
+
+    # 4. Build lms-cli TypeScript
+    npx turbo run build --filter=@lmstudio/lms-cli
+
+    # 5. Bundle with rollup and inject commit hash
+    cd publish/cli
+    npm run build-rollup
+    # injectVariables.js needs git; do the replacement directly instead
+    substituteInPlace dist/index.js \
+      --replace-quiet '<LMS-CLI-COMMIT-HASH>' '${lmsCliRev}'
+
+    # 6. Compile with bun
+    bun build dist/index.js --compile --outfile dist/lms
+
+    runHook postBuild
+  '';
+
+  # The bun-compiled binary has embedded JS — stripping destroys it
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 dist/lms $out/bin/lms
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "LM Studio CLI";
+    homepage = "https://github.com/lmstudio-ai/lms";
+    license = lib.licenses.mit;
+    mainProgram = "lms";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index 74b61d9b83a2..3a991dc54e45 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -7,6 +7,8 @@
 let
   pname = "lmstudio";
 
+  lms = callPackage ./lms.nix { };
+
   version_aarch64-linux = "0.4.13-1";
   hash_aarch64-linux = "sha256-3Z+wt8H8QdFiz190Pa+33fkKHf1Df7nzWoUNYz2TrYw=";
   version_aarch64-darwin = "0.4.13-1";
@@ -30,7 +32,7 @@ let
 in
 if stdenv.hostPlatform.system == "aarch64-darwin" then
   callPackage ./darwin.nix {
-    inherit pname meta;
+    inherit pname meta lms;
     passthru.updateScript = ./update.sh;
     version = version_aarch64-darwin;
     url =
@@ -40,7 +42,7 @@ if stdenv.hostPlatform.system == "aarch64-darwin" then
   }
 else if stdenv.hostPlatform.system == "aarch64-linux" then
   callPackage ./linux.nix {
-    inherit pname meta;
+    inherit pname meta lms;
     passthru.updateScript = ./update.sh;
     version = version_aarch64-linux;
     url =
@@ -50,7 +52,7 @@ else if stdenv.hostPlatform.system == "aarch64-linux" then
   }
 else
   callPackage ./linux.nix {
-    inherit pname meta;
+    inherit pname meta lms;
     passthru.updateScript = ./update.sh;
     version = version_x86_64-linux;
     url =
