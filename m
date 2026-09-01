From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Tue, 01 Sep 2026 03:03:23 +0000
Message-ID: <555814.r5073602102@nixpkgs.nixlore.dev>
In-Reply-To: <555814@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#pullrequestreview-5073602102
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The split in this PR was not functional as two separate packages. `t3code-desktop` still installed the CLI and a second server tree, so it conflicted with `t3code-cli`. The CLI also retained the desktop dependency set.

I fixed this in the patch below. The desktop package now contains only its desktop files and uses the server from `t3code-cli`. The CLI installs only the server's production dependencies. The update script updates both dependency sets.

Please apply the patch and **keep the commit body brief**.
The PR description has drifted away from the standard nixpkgs template, so please switch it back and update the checklist.
Also make sure the commit and PR description follow the automation/AI policy.

Patch
```diff
diff --git a/pkgs/by-name/t3/t3code-cli/package.nix b/pkgs/by-name/t3/t3code-cli/package.nix
index 401349d0cedc..b255676cf37f 100644
--- a/pkgs/by-name/t3/t3code-cli/package.nix
+++ b/pkgs/by-name/t3/t3code-cli/package.nix
@@ -80,20 +80,21 @@ symlinkJoin {
   '';
 
   passthru = {
+    inherit wrapperArgs;
     unwrapped = t3code-unwrapped;
     resourceMonitor = t3code-resource-monitor;
   }
   // t3code-unwrapped.passthru;
 
   meta = {
-    description = "T3 Code server and CLI";
+    description = "Web-based agent harness control surface";
+    mainProgram = "t3";
     inherit (t3code-unwrapped.meta)
       homepage
       downloadPage
       changelog
       license
       maintainers
-      mainProgram
       platforms
       ;
   };
diff --git a/pkgs/by-name/t3/t3code-cli/unwrapped.nix b/pkgs/by-name/t3/t3code-cli/unwrapped.nix
index c145e9f209e3..b5f78df78e80 100644
--- a/pkgs/by-name/t3/t3code-cli/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code-cli/unwrapped.nix
@@ -4,11 +4,12 @@
   installShellFiles,
   lib,
   makeBinaryWrapper,
-  nix-update-script,
+  nix-update,
   node-gyp,
   nodejs,
   python3,
   stdenv,
+  writeShellScript,
   xcbuild,
   fetchPnpmDeps,
   pnpm_11,
@@ -42,6 +43,14 @@ stdenv.mkDerivation (
         --replace-fail 'const host = explicitHost || "localhost";' \
                        'const host = explicitHost || "127.0.0.1";'
     ''
+    + lib.optionalString enableDesktop ''
+      # Keep the desktop-only files in a separate output tree while reusing
+      # the server-only package as the desktop backend.
+      substituteInPlace apps/desktop/src/app/DesktopEnvironment.ts \
+        --replace-fail \
+          'const serverRoot =' \
+          'const serverRoot = process.env.T3CODE_SERVER_ROOT ? process.env.T3CODE_SERVER_ROOT :'
+    ''
     + lib.optionalString (!enableDesktop) ''
       # `build:desktop` builds the server and desktop workspaces together;
       # server-only builds drop the desktop workspace from the filters.
@@ -71,9 +80,9 @@ stdenv.mkDerivation (
       # `@t3tools/contracts` and `@t3tools/shared`.
       "@t3tools/monorepo"
       "t3..."
-      "@t3tools/desktop..."
       "@t3tools/scripts..."
-    ];
+    ]
+    ++ lib.optionals enableDesktop [ "@t3tools/desktop..." ];
 
     pnpmDeps = fetchPnpmDeps {
       inherit pnpm;
@@ -85,7 +94,11 @@ stdenv.mkDerivation (
         ;
 
       fetcherVersion = 4;
-      hash = "sha256-y/sJIluwbn65APmJ2p07FK1ScXpetCloTHtQzZMchDU=";
+      hash =
+        if enableDesktop then
+          "sha256-y/sJIluwbn65APmJ2p07FK1ScXpetCloTHtQzZMchDU="
+        else
+          "sha256-50m7xmI66AlTVLBwOtX7RmTdazJgxzrdXi9FGvRwnrk=";
     };
 
     preBuild = ''
@@ -121,34 +134,38 @@ stdenv.mkDerivation (
     installPhase = ''
       runHook preInstall
 
-      mkdir --parents "$out"/libexec/t3code/apps/server
-      cp --recursive --no-preserve=mode node_modules "$out"/libexec/t3code
-      cp --recursive --no-preserve=mode apps/server/{node_modules,dist} "$out"/libexec/t3code/apps/server
     ''
-    + lib.optionalString enableDesktop ''
-      mkdir --parents "$out"/libexec/t3code/apps/desktop
-      cp --recursive --no-preserve=mode \
-        apps/desktop/{package.json,node_modules,dist-electron} \
-        "$out"/libexec/t3code/apps/desktop
+    + lib.optionalString (!enableDesktop) ''
+      mkdir --parents "$out"/libexec/t3code/apps
+      pnpm --offline --config.inject-workspace-packages=true \
+        --filter t3 deploy --prod "$out"/libexec/t3code/apps/server
 
-      mkdir --parents "$out"/libexec/t3code/apps/desktop/prod-resources
-      install --mode=444 ${
-        if stdenv.hostPlatform.isDarwin then
-          "assets/prod/black-macos-1024.png"
-        else
-          "assets/prod/black-universal-1024.png"
-      } "$out"/libexec/t3code/apps/desktop/prod-resources/icon.png
-    ''
-    + ''
       find "$out"/libexec/t3code -xtype l -delete
 
       makeWrapper ${lib.getExe nodejs} "$out"/bin/t3 \
         --add-flags "$out"/libexec/t3code/apps/server/dist/bin.mjs
     ''
+    + lib.optionalString enableDesktop ''
+      mkdir --parents "$out"/libexec/t3code-desktop/apps/desktop
+      cp --recursive --no-preserve=mode node_modules "$out"/libexec/t3code-desktop
+      cp --recursive --no-preserve=mode \
+        apps/desktop/{package.json,node_modules,dist-electron} \
+        "$out"/libexec/t3code-desktop/apps/desktop
+
+      mkdir --parents "$out"/libexec/t3code-desktop/apps/desktop/prod-resources
+      install --mode=444 ${
+        if stdenv.hostPlatform.isDarwin then
+          "assets/prod/black-macos-1024.png"
+        else
+          "assets/prod/black-universal-1024.png"
+      } "$out"/libexec/t3code-desktop/apps/desktop/prod-resources/icon.png
+
+      find "$out"/libexec/t3code-desktop -xtype l -delete
+    ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # node-pty tries to chmod this helper at runtime, but the Nix store is
       # immutable by then.
-      find "$out"/libexec/t3code \
+      find "$out"/libexec \
         -path '*/node-pty/prebuilds/darwin-*/spawn-helper' \
         -exec chmod 755 {} +
     ''
@@ -156,21 +173,23 @@ stdenv.mkDerivation (
       runHook postInstall
     '';
 
-    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      for shell in bash fish zsh; do
-        installShellCompletion --cmd t3 --"$shell" <("$out/bin/t3" --completions "$shell")
-      done
-    '';
+    postInstall =
+      lib.optionalString (!enableDesktop && stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+        ''
+          for shell in bash fish zsh; do
+            installShellCompletion --cmd t3 --"$shell" <("$out/bin/t3" --completions "$shell")
+          done
+        '';
 
     passthru = {
-      updateScript = nix-update-script {
-        attrPath = "t3code-cli.unwrapped";
-        extraArgs = [ "--use-github-releases" ];
-      };
+      updateScript = writeShellScript "t3code-update" ''
+        set -eu
+        ${lib.getExe nix-update} t3code-cli.unwrapped --use-github-releases
+        ${lib.getExe nix-update} t3code-desktop.unwrapped --version=skip --no-src
+      '';
     };
 
     meta = {
-      description = "Minimal web GUI for coding agents";
       homepage = "https://t3.codes";
       downloadPage = "https://t3.codes/download";
       changelog = "https://github.com/pingdotgg/t3code/releases/tag/${finalAttrs.src.tag}";
@@ -179,7 +198,6 @@ stdenv.mkDerivation (
         iamanaws
         qweered
       ];
-      mainProgram = "t3";
       inherit (nodejs.meta) platforms;
     };
   }
diff --git a/pkgs/by-name/t3/t3code-desktop/package.nix b/pkgs/by-name/t3/t3code-desktop/package.nix
index 3a86a370384f..c19e5c6ce705 100644
--- a/pkgs/by-name/t3/t3code-desktop/package.nix
+++ b/pkgs/by-name/t3/t3code-desktop/package.nix
@@ -8,35 +8,40 @@
   libicns,
   writeDarwinBundle,
   enableAzureDevOps ? false,
-  azure-cli,
-  azure-cli-extensions,
   enableBitbucket ? false,
-  bitbucket-cli,
   enableClaude ? false,
-  claude-code,
   enableCodex ? true,
-  codex,
   enableCursor ? false,
-  code-cursor,
   enableCursorCli ? false,
-  cursor-cli,
   enableGitHub ? true,
-  gh,
   enableGit ? true,
-  git,
   enableGitLab ? false,
-  glab,
   enableJujutsu ? false,
-  jujutsu,
   enableOpencode ? false,
-  opencode,
   enableResourceMonitor ? true,
   t3code-cli,
 }:
 
 let
   appName = "T3 Code (Alpha)";
-  t3code-unwrapped = t3code-cli.unwrapped.override { enableDesktop = true; };
+  electron = electron_43;
+  configuredCli = t3code-cli.override {
+    inherit
+      enableAzureDevOps
+      enableBitbucket
+      enableClaude
+      enableCodex
+      enableCursor
+      enableCursorCli
+      enableGitHub
+      enableGit
+      enableGitLab
+      enableJujutsu
+      enableOpencode
+      enableResourceMonitor
+      ;
+  };
+  t3code-unwrapped = configuredCli.unwrapped.override { enableDesktop = true; };
   desktopIcon =
     if stdenv.hostPlatform.isDarwin then
       "${t3code-unwrapped.src}/assets/prod/black-macos-1024.png"
@@ -48,7 +53,7 @@ let
   desktopItem = makeDesktopItem {
     name = "t3code";
     desktopName = appName;
-    comment = "Minimal web GUI for coding agents";
+    comment = "Desktop agent harness control surface";
     exec = "t3code-desktop %U";
     terminal = false;
     icon = "t3code";
@@ -56,38 +61,6 @@ let
     categories = [ "Development" ];
   };
 
-  runtimePackages =
-    lib.optionals enableAzureDevOps [
-      (azure-cli.withExtensions [ azure-cli-extensions.azure-devops ])
-    ]
-    ++ lib.optionals enableBitbucket [ bitbucket-cli ]
-    ++ lib.optionals enableClaude [ claude-code ]
-    ++ lib.optionals enableCodex [ codex ]
-    ++ lib.optionals enableCursor [ code-cursor ]
-    ++ lib.optionals enableCursorCli [ cursor-cli ]
-    ++ lib.optionals enableGitHub [ gh ]
-    ++ lib.optionals enableGit [ git ]
-    ++ lib.optionals enableGitLab [ glab ]
-    ++ lib.optionals enableJujutsu [ jujutsu ]
-    ++ lib.optionals enableOpencode [ opencode ];
-
-  # Kept in lockstep with `t3code`: the desktop app spawns the server backend
-  # as a child process, which inherits this environment. The resource monitor
-  # sidecar is shared through the `t3code` passthru so both wrappers point at
-  # the same build.
-  wrapperArgs =
-    lib.optionals (runtimePackages != [ ]) [
-      "--prefix"
-      "PATH"
-      ":"
-      (lib.makeBinPath runtimePackages)
-    ]
-    ++ lib.optionals enableResourceMonitor [
-      "--set-default"
-      "T3CODE_RESOURCE_MONITOR_PATH"
-      (lib.getExe t3code-cli.resourceMonitor)
-    ];
-
 in
 symlinkJoin {
   pname = "t3code-desktop";
@@ -105,16 +78,11 @@ symlinkJoin {
     writeDarwinBundle
   ];
 
-  # Must stay a matching major with what the monorepo's desktop workspace
-  # expects (see `t3code-unwrapped`, which builds against
-  # `ELECTRON_SKIP_BINARY_DOWNLOAD=1`).
   postBuild = ''
-    # Electron is intentionally owned by this package alone, so headless
-    # users of `t3code` do not pull the Electron/GTK/GStreamer stack into
-    # their closure.
-    makeWrapper ${lib.getExe electron_43} "$out/bin/t3code-desktop" \
-      --add-flags "$out/libexec/t3code/apps/desktop" \
-      --inherit-argv0 ${lib.escapeShellArgs wrapperArgs}
+    makeWrapper ${lib.getExe electron} "$out/bin/t3code-desktop" \
+      --add-flags "$out/libexec/t3code-desktop/apps/desktop" \
+      --set T3CODE_SERVER_ROOT "${configuredCli.unwrapped}/libexec/t3code" \
+      --inherit-argv0 ${lib.escapeShellArgs configuredCli.wrapperArgs}
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir --parents "$out/Applications/${appName}.app/Contents/"{MacOS,Resources}
@@ -138,8 +106,11 @@ symlinkJoin {
       "$out"/share/icons/hicolor/scalable/apps/t3code.svg
   '';
 
+  passthru.unwrapped = t3code-unwrapped;
+
   meta = {
-    description = "Minimal web GUI for coding agents";
+    description = "Desktop agent harness control surface";
+    mainProgram = "t3code-desktop";
     inherit (t3code-unwrapped.meta)
       homepage
       downloadPage
@@ -148,6 +119,5 @@ symlinkJoin {
       maintainers
       platforms
       ;
-    mainProgram = "t3code-desktop";
   };
 }
```
---

_AI assistance: Codex (GPT-5.6-Sol) was used while preparing this review and patch; I reviewed and understand the changes._
