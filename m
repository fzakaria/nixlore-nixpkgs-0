From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/85] lmstudio: patch lms CLI with --foreground support
Date: Sun, 24 May 2026 16:41:07 +0000
Message-ID: <523674.patch.7f7681c0d6d9@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/7f7681c0d6d9b61d5c6a17f2a0ee9b363b98167f
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extract JS source from the bun-compiled lms binary, apply foreground
patches via substituteInPlace, and recompile with bun. This adds a
--foreground flag to `lms server start` so process supervisors can
own the daemon lifecycle.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/lm/lmstudio/linux.nix            | 135 +++++++++++++++++-
 pkgs/by-name/lm/lmstudio/lms-foreground.patch |  58 ++++++++
 .../lm/lmstudio/lmstudio-js-foreground.patch  |  97 +++++++++++++
 3 files changed, 287 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/lm/lmstudio/lms-foreground.patch
 create mode 100644 pkgs/by-name/lm/lmstudio/lmstudio-js-foreground.patch

diff --git a/pkgs/by-name/lm/lmstudio/linux.nix b/pkgs/by-name/lm/lmstudio/linux.nix
index 3ee92f83149c..5399405daf94 100644
--- a/pkgs/by-name/lm/lmstudio/linux.nix
+++ b/pkgs/by-name/lm/lmstudio/linux.nix
@@ -10,6 +10,8 @@
   lib,
   passthru,
   graphicsmagick,
+  bun,
+  python3,
 }:
 let
   src = fetchurl { inherit url hash; };
@@ -25,7 +27,7 @@ appimageTools.wrapType2 {
     passthru
     ;
 
-  nativeBuildInputs = [ graphicsmagick ];
+  nativeBuildInputs = [ graphicsmagick bun python3 ];
 
   extraPkgs = pkgs: [ pkgs.ocl-icd ];
 
@@ -48,8 +50,135 @@ appimageTools.wrapType2 {
     substituteInPlace $out/share/applications/lm-studio.desktop \
       --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=lm-studio'
 
-    # lms cli tool
-    install -m 755 ${appimageContents}/resources/app/.webpack/lms $out/bin/
+    # lms cli tool — extract JS from bun binary, apply foreground patches, recompile
+    local lmsBin="${appimageContents}/resources/app/.webpack/lms"
+    python3 -c "
+import struct, sys
+with open('$lmsBin', 'rb') as f:
+    f.seek(0, 2)
+    size = f.tell()
+    # Find the start of the JS source (shebang line)
+    f.seek(0)
+    data = f.read()
+    start = data.find(b'#!/usr/bin/env node')
+    # Find the end of JS source (first null byte after start)
+    end = data.index(b'\x00', start)
+    js = data[start:end]
+    with open('lms-source.js', 'wb') as out:
+        out.write(js)
+    print(f'Extracted {len(js)} bytes of JS from offset {start}', file=sys.stderr)
+"
+
+    # Apply foreground patches to the extracted JS source
+    # Patch 1: Add foreground to findOrStartLlmster destructuring
+    substituteInPlace lms-source.js \
+      --replace-fail \
+        'const { installLlmster, maxAttempts = 60, pollIntervalMs = 1000 } = options;' \
+        'const { installLlmster, maxAttempts = 60, pollIntervalMs = 1000, foreground = false } = options;'
+
+    # Patch 2: Capture child from wakeUpServiceFromLocation and block in foreground mode
+    substituteInPlace lms-source.js \
+      --replace-fail \
+        'wakeUpServiceFromLocation(logger, installLocation, isDaemon);' \
+        'const child = wakeUpServiceFromLocation(logger, installLocation, isDaemon, foreground);'
+
+    substituteInPlace lms-source.js \
+      --replace-fail \
+        'logger.debug(`LM Studio daemon became available at port ''${serverStatus2}`);
+      logger.debug(`package=''${serverStatus2.package}, version=''${serverStatus2.version}`);
+      return serverStatus2;' \
+        'logger.debug(`LM Studio daemon became available at port ''${serverStatus2}`);
+      logger.debug(`package=''${serverStatus2.package}, version=''${serverStatus2.version}`);
+      if (foreground && child !== null) { await new Promise((resolve3, reject) => { child.on("exit", (code, signal) => { if (code === 0 || signal === "SIGTERM" || signal === "SIGINT") { resolve3(); } else { reject(new Error(`LM Studio daemon exited with code ''${code}, signal ''${signal}`)); } }); child.on("error", reject); }); }
+      return serverStatus2;'
+
+    # Patch 3: Add foreground parameter to wakeUpServiceFromLocation
+    substituteInPlace lms-source.js \
+      --replace-fail \
+        'function wakeUpServiceFromLocation(logger, installLocation, isDaemon) {' \
+        'function wakeUpServiceFromLocation(logger, installLocation, isDaemon, foreground = false) {'
+
+    # Patch 4: Add foreground spawn mode before existing spawn
+    substituteInPlace lms-source.js \
+      --replace-fail \
+        'try {
+    if (false) {} else {
+      const child = spawn(path, args, {
+        cwd: cwd3,
+        detached: true,
+        stdio: "ignore",
+        env: env3
+      });
+      child.unref();
+      logger.debug("LM Studio daemon process spawned.");
+    }
+  } catch (e) {
+    logger.debug("Failed to launch LM Studio daemon process:", e);
+  }
+}' \
+        'try {
+    if (foreground && process.platform !== "win32") {
+      const child = spawn(path, args, { cwd: cwd3, detached: false, stdio: "inherit", env: env3 });
+      logger.debug(`LM Studio daemon process spawned in foreground (PID ''${child.pid}).`);
+      return child;
+    }
+    if (false) {} else {
+      const child = spawn(path, args, {
+        cwd: cwd3,
+        detached: true,
+        stdio: "ignore",
+        env: env3
+      });
+      child.unref();
+      logger.debug("LM Studio daemon process spawned.");
+    }
+  } catch (e) {
+    logger.debug("Failed to launch LM Studio daemon process:", e);
+  }
+  return null;
+}'
+
+    # Patch 5: Add --foreground CLI option to server start command
+    substituteInPlace lms-source.js \
+      --replace-fail \
+        'required if you are developing a web application.
+    `);' \
+        'required if you are developing a web application.
+    `).option("--foreground", text$1`
+      Run the daemon in the foreground instead of detaching it. The process will block until the
+      daemon exits. Useful for process supervisors (systemd, launchd, etc.) that need to own the
+      daemon lifecycle.
+    `);'
+
+    # Patch 6: Destructure foreground in server start action and pass to createClient
+    substituteInPlace lms-source.js \
+      --replace-fail \
+        'const { port, bind, cors = false, ...logArgs } = options;' \
+        'const { port, bind, cors = false, foreground = false, ...logArgs } = options;'
+
+    # Patch 7: Pass foreground to createClient
+    # Need to find the right createClient call - the one in the server start action
+    # The compiled source uses args2 as the parameter name in createClient
+    substituteInPlace lms-source.js \
+      --replace-fail \
+        'await createClient(logger2, logArgs), true);' \
+        'await createClient(logger2, { ...logArgs, foreground }), true);'
+
+    # Patch 8: Forward foreground from createClient args to findOrStartLlmster
+    substituteInPlace lms-source.js \
+      --replace-fail \
+        'const serverStatus = await findOrStartLlmster({
+      logger: logger2
+    });' \
+        'const serverStatus = await findOrStartLlmster({
+      logger: logger2,
+      foreground: args2.foreground
+    });'
+
+    # Recompile with bun
+    bun build --compile lms-source.js --outfile lms-patched
+
+    install -m 755 lms-patched $out/bin/lms
 
     patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/bin/lms
   '';
diff --git a/pkgs/by-name/lm/lmstudio/lms-foreground.patch b/pkgs/by-name/lm/lmstudio/lms-foreground.patch
new file mode 100644
index 000000000000..8010a28bea29
--- /dev/null
+++ b/pkgs/by-name/lm/lmstudio/lms-foreground.patch
@@ -0,0 +1,58 @@
+diff --git a/src/createClient.ts b/src/createClient.ts
+index fbcc612..d3bef87 100644
+--- a/src/createClient.ts
++++ b/src/createClient.ts
+@@ -84,6 +84,7 @@ export interface CreateClientArgs {
+   yes?: boolean;
+   host?: string;
+   port?: number;
++  foreground?: boolean;
+ }
+ 
+ export interface CreateClientOpts {}
+@@ -145,7 +146,7 @@ export async function createClient(
+   }
+   if (port === undefined && host === "127.0.0.1") {
+     // Use shared helper to find or start llmster
+-    const serverStatus = await findOrStartLlmster({ logger });
++    const serverStatus = await findOrStartLlmster({ logger, foreground: args.foreground });
+ 
+     if (serverStatus !== null) {
+       const baseUrl = `ws://${host}:${serverStatus.port}`;
+diff --git a/src/subcommands/server.ts b/src/subcommands/server.ts
+index cdb133b..48c675a 100644
+--- a/src/subcommands/server.ts
++++ b/src/subcommands/server.ts
+@@ -23,6 +23,7 @@ type ServerStartCommandOptions = OptionValues &
+     port?: number;
+     bind?: string;
+     cors?: boolean;
++    foreground?: boolean;
+   };
+ 
+ type ServerStopCommandOptions = OptionValues & CreateClientArgs & LogLevelArgs;
+@@ -92,14 +93,22 @@ const start = new Command<[], ServerStartCommandOptions>()
+       Enable CORS on the server. Allows any website you visit to access the server. This is
+       required if you are developing a web application.
+     `,
++  )
++  .option(
++    "--foreground",
++    text`
++      Run the daemon in the foreground instead of detaching it. The process will block until the
++      daemon exits. Useful for process supervisors (systemd, launchd, etc.) that need to own the
++      daemon lifecycle.
++    `,
+   );
+ 
+ addLogLevelOptions(start);
+ 
+ start.action(async options => {
+-  const { port, bind, cors = false, ...logArgs } = options;
++  const { port, bind, cors = false, foreground = false, ...logArgs } = options;
+   const logger = createLogger(logArgs);
+-  await using client = await createClient(logger, logArgs);
++  await using client = await createClient(logger, { ...logArgs, foreground });
+   if (cors) {
+     logger.warnText`
+       CORS is enabled. This means any website you visit can use the LM Studio server.
diff --git a/pkgs/by-name/lm/lmstudio/lmstudio-js-foreground.patch b/pkgs/by-name/lm/lmstudio/lmstudio-js-foreground.patch
new file mode 100644
index 000000000000..7d324e6579e3
--- /dev/null
+++ b/pkgs/by-name/lm/lmstudio/lmstudio-js-foreground.patch
@@ -0,0 +1,97 @@
+diff --git a/packages/lms-common-server/src/findOrStartLlmster.ts b/packages/lms-common-server/src/findOrStartLlmster.ts
+index 9cc4bb4..351de45 100644
+--- a/packages/lms-common-server/src/findOrStartLlmster.ts
++++ b/packages/lms-common-server/src/findOrStartLlmster.ts
+@@ -1,5 +1,5 @@
+ import { apiServerPorts, type LoggerInterface } from "@lmstudio/lms-common";
+-import { spawn } from "child_process";
++import { spawn, type ChildProcess } from "child_process";
+ import { existsSync, readFileSync, writeFileSync } from "fs";
+ import { join } from "path";
+ import { findLMStudioHome } from "./findLMStudioHome.js";
+@@ -32,6 +32,12 @@ export interface FindOrStartLlmsterOptions {
+    * Interval in milliseconds between polling attempts. Defaults to 1000ms.
+    */
+   pollIntervalMs?: number;
++  /**
++   * When true, the daemon process is spawned in the foreground (attached, stdio inherited) instead
++   * of being detached.  The returned promise will not resolve until the daemon exits.  Useful for
++   * process supervisors that need to own the daemon lifecycle.
++   */
++  foreground?: boolean;
+ }
+ 
+ /**
+@@ -44,7 +50,7 @@ export interface FindOrStartLlmsterOptions {
+ export async function findOrStartLlmster(
+   options: FindOrStartLlmsterOptions = {},
+ ): Promise<APIServerStatus | null> {
+-  const { installLlmster, maxAttempts = 60, pollIntervalMs = 1000 } = options;
++  const { installLlmster, maxAttempts = 60, pollIntervalMs = 1000, foreground = false } = options;
+   const logger: LoggerInterface = (options.logger ?? console) as LoggerInterface;
+ 
+   // 1. Try to find an already running daemon.
+@@ -114,7 +120,7 @@ export async function findOrStartLlmster(
+   }
+ 
+   // 3. Start the daemon from the resolved installation.
+-  wakeUpServiceFromLocation(logger, installLocation, isDaemon);
++  const child = wakeUpServiceFromLocation(logger, installLocation, isDaemon, foreground);
+ 
+   // 4. Poll for the daemon to become available.
+   for (let attempt = 1; attempt <= maxAttempts; attempt++) {
+@@ -124,6 +130,22 @@ export async function findOrStartLlmster(
+     if (serverStatus !== null) {
+       logger.debug(`LM Studio daemon became available at port ${serverStatus}`);
+       logger.debug(`package=${serverStatus.package}, version=${serverStatus.version}`);
++
++      if (foreground && child !== null) {
++        // Block until the foreground child exits so the caller's process
++        // supervisor can track the lifecycle.
++        await new Promise<void>((resolve, reject) => {
++          child.on("exit", (code, signal) => {
++            if (code === 0 || signal === "SIGTERM" || signal === "SIGINT") {
++              resolve();
++            } else {
++              reject(new Error(`LM Studio daemon exited with code ${code}, signal ${signal}`));
++            }
++          });
++          child.on("error", reject);
++        });
++      }
++
+       return serverStatus;
+     }
+   }
+@@ -215,7 +237,8 @@ function wakeUpServiceFromLocation(
+   logger: LoggerInterface,
+   installLocation: InstallLocation,
+   isDaemon: boolean,
+-) {
++  foreground: boolean = false,
++): ChildProcess | null {
+   logger.info("Waking up LM Studio service...");
+ 
+   const args: Array<string> = [];
+@@ -237,6 +260,14 @@ function wakeUpServiceFromLocation(
+   } as NodeJS.ProcessEnv;
+ 
+   try {
++    if (foreground && process.platform !== "win32") {
++      // Foreground mode: keep the child attached so a process supervisor can
++      // own its lifecycle via signals / wait.
++      const child = spawn(path, args, { cwd, detached: false, stdio: "inherit", env });
++      logger.debug(`LM Studio daemon process spawned in foreground (PID ${child.pid}).`);
++      return child;
++    }
++
+     if (process.platform === "win32" && isDaemon) {
+       // On Windows + daemon, launch via PowerShell's Start-Process with a Hidden window style
+       // to avoid opening a console window.
+@@ -274,4 +305,6 @@ function wakeUpServiceFromLocation(
+   } catch (e) {
+     logger.debug("Failed to launch LM Studio daemon process:", e);
+   }
++
++  return null;
+ }
