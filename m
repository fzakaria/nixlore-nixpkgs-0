From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `codexia`, `codexia-web`: init at 0.26.0
Date: Sat, 04 Apr 2026 20:53:01 +0000
Message-ID: <502999.c4187731413@nixpkgs.nixlore.dev>
In-Reply-To: <502999@nixpkgs.nixlore.dev>
References: <502999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502999#issuecomment-4187731413
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here a suggestion of how I would package codexia. I updated to the most recent version and just tested the build and if the applications would run.
```diff
From 520d0f7cd84f729dbfae92ae64c851af5d088d11 Mon Sep 17 00:00:00 2001
From: Thierry Delafontaine <delafthi@pm.me>
Date: Sat, 4 Apr 2026 21:14:31 +0200
Subject: [PATCH] How I would package codexia

---
 pkgs/by-name/co/codexia/package-set.nix | 225 ------------------------
 pkgs/by-name/co/codexia/package.nix     | 180 ++++++++++++++++++-
 pkgs/by-name/co/codexia/web-package.nix |   8 -
 pkgs/top-level/all-packages.nix         |   2 +-
 4 files changed, 175 insertions(+), 240 deletions(-)
 delete mode 100644 pkgs/by-name/co/codexia/package-set.nix
 delete mode 100644 pkgs/by-name/co/codexia/web-package.nix

diff --git a/pkgs/by-name/co/codexia/package-set.nix b/pkgs/by-name/co/codexia/package-set.nix
deleted file mode 100644
index 96d0805d04cc..000000000000
--- a/pkgs/by-name/co/codexia/package-set.nix
+++ /dev/null
@@ -1,225 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  bun,
-  codex,
-  dbus,
-  desktop-file-utils,
-  fetchFromGitHub,
-  cargo-tauri,
-  jq,
-  makeWrapper,
-  moreutils,
-  nodejs_22,
-  openssl,
-  pkg-config,
-  webkitgtk_4_1,
-  writableTmpDirAsHomeHook,
-  wrapGAppsHook3,
-
-  version ? "0.26.0",
-  srcHash ? "sha256-4JlTGBDCeEyeVxATHFxkQyJrjfCrkyA/b9mVGDbbtKA=",
-  source ? fetchFromGitHub {
-    owner = "milisp";
-    repo = "codexia";
-    tag = "v${version}";
-    hash = srcHash;
-  },
-  cargoHash ? "sha256-zHT5iWqvd2V0GWepehneDmGYnfl7XvIA3FHuxy1zIRs=",
-  nodeModulesHash ? "sha256-8Uo4XufXRlbHxZcbzhyfgqAxZ65jXSLFN/3D8ZpIyTU=",
-  nodejs ? nodejs_22,
-}:
-
-let
-  commonMeta = {
-    homepage = "https://github.com/milisp/codexia";
-    changelog = "https://github.com/milisp/codexia/releases/tag/v${version}";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ lostmsu ];
-    sourceProvenance = with lib.sourceTypes; [ fromSource ];
-  };
-
-  src = source;
-
-  # Downstreams can point to a fork or local checkout by overriding `source`.
-  # The dependency hashes only need to be overridden when the lockfiles change.
-  node_modules = stdenv.mkDerivation {
-    pname = "codexia-node_modules";
-    inherit src version;
-
-    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
-      "GIT_PROXY_COMMAND"
-      "SOCKS_SERVER"
-    ];
-
-    nativeBuildInputs = [
-      bun
-      writableTmpDirAsHomeHook
-    ];
-
-    dontConfigure = true;
-    dontFixup = true;
-    dontPatchShebangs = true;
-
-    buildPhase = ''
-      runHook preBuild
-
-      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
-
-      bun install \
-        --cpu="*" \
-        --frozen-lockfile \
-        --ignore-scripts \
-        --no-progress \
-        --os="*"
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      cp -R ./node_modules $out
-
-      runHook postInstall
-    '';
-
-    outputHash = nodeModulesHash;
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
-  };
-
-  commonArgs = {
-    inherit src version cargoHash;
-
-    cargoRoot = "src-tauri";
-    buildAndTestSubdir = "src-tauri";
-    strictDeps = true;
-    doCheck = false;
-
-    postPatch = ''
-      substituteInPlace src-tauri/Cargo.toml \
-        --replace-fail 'features = ["macos-private-api", "protocol-asset", "devtools"]' \
-                       'features = ["macos-private-api", "protocol-asset"]'
-
-      jq '
-        .app.windows |= map(.devtools = false) |
-        .plugins.updater.endpoints = [] |
-        .bundle.createUpdaterArtifacts = false |
-        .bundle.macOS.signingIdentity = null
-      ' src-tauri/tauri.conf.json | sponge src-tauri/tauri.conf.json
-    '';
-
-    configurePhase = ''
-      runHook preConfigure
-
-      cp -R ${node_modules} node_modules
-      chmod -R u+rw node_modules
-      chmod -R u+x node_modules/.bin
-      patchShebangs node_modules
-
-      export HOME=$TMPDIR
-      export PATH="$PWD/node_modules/.bin:$PATH"
-
-      runHook postConfigure
-    '';
-  };
-
-in
-{
-  codexia = rustPlatform.buildRustPackage (
-    finalAttrs:
-    commonArgs
-    // {
-      pname = "codexia";
-
-      nativeBuildInputs = [
-        bun
-        cargo-tauri.hook
-        jq
-        makeWrapper
-        moreutils
-        nodejs
-        pkg-config
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ];
-
-      buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-        dbus
-        openssl
-        webkitgtk_4_1
-      ];
-
-      preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-        gappsWrapperArgs+=(
-          --prefix PATH : "${lib.makeBinPath [ desktop-file-utils ]}"
-        )
-      '';
-
-      tauriBuildFlags = [ "--no-sign" ];
-
-      postInstall =
-        lib.optionalString stdenv.hostPlatform.isDarwin ''
-          mkdir -p $out/bin
-          makeWrapper $out/Applications/codexia.app/Contents/MacOS/codexia $out/bin/codexia
-        ''
-        + ''
-          mkdir -p $out/dist
-          cp -r dist/. $out/dist/
-        '';
-
-      meta = commonMeta // {
-        description = "Desktop workspace and headless server for Codex CLI and Claude Code";
-        mainProgram = "codexia";
-        platforms = cargo-tauri.hook.meta.platforms;
-      };
-    }
-  );
-
-  codexia-web = rustPlatform.buildRustPackage (
-    finalAttrs:
-    commonArgs
-    // {
-      pname = "codexia-web";
-
-      buildNoDefaultFeatures = true;
-      buildFeatures = [ "web" ];
-
-      nativeBuildInputs = [
-        bun
-        jq
-        makeWrapper
-        moreutils
-        nodejs
-        pkg-config
-      ];
-
-      buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-        dbus
-        openssl
-      ];
-
-      preBuild = ''
-        bun run build
-      '';
-
-      postInstall = ''
-        mkdir -p $out/dist
-        cp -r dist/. $out/dist/
-        mv $out/bin/codexia $out/bin/codexia-web
-      '';
-
-      postFixup = ''
-        wrapProgram $out/bin/codexia-web \
-          --prefix PATH : "${lib.makeBinPath [ codex ]}"
-      '';
-
-      meta = commonMeta // {
-        description = "Headless Codexia web server for Codex CLI and Claude Code";
-        mainProgram = "codexia-web";
-        platforms = lib.platforms.linux ++ lib.platforms.darwin;
-      };
-    }
-  );
-}
diff --git a/pkgs/by-name/co/codexia/package.nix b/pkgs/by-name/co/codexia/package.nix
index c3cf30d808b3..4ae4ca528d03 100644
--- a/pkgs/by-name/co/codexia/package.nix
+++ b/pkgs/by-name/co/codexia/package.nix
@@ -1,8 +1,176 @@
-{ lib, callPackages, ... }@args:
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  bun,
+  cargo-tauri,
+  claude-code,
+  codex,
+  curl,
+  dbus,
+  desktop-file-utils,
+  fetchFromGitHub,
+  jq,
+  makeWrapper,
+  moreutils,
+  nix-update-script,
+  nodejs,
+  openssl,
+  pkg-config,
+  webkitgtk_4_1,
+  writableTmpDirAsHomeHook,
+  wrapGAppsHook4,
 
-(callPackages ./package-set.nix (
-  removeAttrs args [
-    "callPackages"
-    "lib"
+  features ? "desktop",
+}:
+assert lib.assertOneOf "features" features [
+  "desktop"
+  "web"
+];
+let
+  isDesktop = features == "desktop";
+  isWeb = features == "web";
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = if isDesktop then "codexia" else "codexia-${features}";
+  version = "0.28.0";
+
+  src = fetchFromGitHub {
+    owner = "milisp";
+    repo = "codexia";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-J6XP9SeIpFgfNKfXyRZ3ZfRJo8kBJzjApj8aVH2OskU=";
+  };
+
+  node_modules = stdenv.mkDerivation {
+    pname = "codexia-node_modules";
+    inherit (finalAttrs) src version;
+
+    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+      "GIT_PROXY_COMMAND"
+      "SOCKS_SERVER"
+    ];
+
+    nativeBuildInputs = [
+      bun
+      writableTmpDirAsHomeHook
+    ];
+
+    dontConfigure = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+
+      bun install \
+        --cpu="*" \
+        --frozen-lockfile \
+        --ignore-scripts \
+        --no-progress \
+        --os="*"
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      find . -type d -name node_modules -exec cp -R --parents {} $out \;
+
+      runHook postInstall
+    '';
+
+    dontFixup = true;
+
+    outputHash = "sha256-FixjRMHww+WEwEPd9npxHrnKEljBLYd41FKdgRLVtgg=";
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+
+  cargoHash = "sha256-BWJZVaEE3MouHDKa3fWZA+UNbXqPv/BqnCwxprnqJDs=";
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = "src-tauri";
+  strictDeps = true;
+  doCheck = false;
+
+  buildNoDefaultFeatures = isWeb;
+  buildFeatures = [ features ];
+
+  nativeBuildInputs = [
+    bun
+    jq
+    makeWrapper
+    moreutils
+    nodejs
+    pkg-config
   ]
-)).codexia
+  ++ lib.optionals isDesktop (
+    [ cargo-tauri.hook ] ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ]
+  );
+
+  buildInputs = [
+    curl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux (
+    [
+      dbus
+      openssl
+    ]
+    ++ lib.optionals isDesktop [ webkitgtk_4_1 ]
+  );
+
+  configurePhase = ''
+    runHook preConfigure
+
+    cp -R ${finalAttrs.node_modules}/. .
+    chmod -R u+w node_modules
+    patchShebangs node_modules
+
+    runHook postConfigure
+  '';
+
+  preFixup = lib.optionalString (isDesktop && stdenv.hostPlatform.isLinux) ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${lib.makeBinPath [ desktop-file-utils ]}"
+    )
+  '';
+
+  tauriBuildFlags = lib.optionals isDesktop [ "--no-sign" ];
+
+  postInstall =
+    lib.optionalString (isDesktop && stdenv.hostPlatform.isDarwin) ''
+      mkdir -p $out/bin
+      makeWrapper $out/Applications/codexia.app/Contents/MacOS/codexia $out/bin/codexia
+    ''
+    + lib.optionalString isWeb ''
+
+      mv $out/bin/codexia $out/bin/${finalAttrs.pname}
+    '';
+
+  postFixup = ''
+    wrapProgram $out/bin/${finalAttrs.pname} \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          claude-code
+          codex
+        ]
+      }"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/milisp/codexia";
+    changelog = "https://github.com/milisp/codexia/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ lostmsu ];
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    description = "Agent Workstation for Codex CLI + Claude Code — with task scheduler, git worktree & remote control, skills management";
+    mainProgram = finalAttrs.pname;
+    platforms =
+      if isDesktop then cargo-tauri.hook.meta.platforms else lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/co/codexia/web-package.nix b/pkgs/by-name/co/codexia/web-package.nix
deleted file mode 100644
index eb8115146849..000000000000
--- a/pkgs/by-name/co/codexia/web-package.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ lib, callPackages, ... }@args:
-
-(callPackages ./package-set.nix (
-  removeAttrs args [
-    "callPackages"
-    "lib"
-  ]
-)).codexia-web
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc5c925104a1..2a367ee1dce3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3741,7 +3741,7 @@ with pkgs;
   codon = callPackage ../development/compilers/codon {
     inherit (llvmPackages) lld stdenv;
   };
-  codexia-web = callPackage ../by-name/co/codexia/web-package.nix { };
+  codexia-web = callPackage ../by-name/co/codexia/package.nix { features = "web"; };
 
   colmapWithCuda = colmap.override { cudaSupport = true; };
 
-- 
2.53.0
```
