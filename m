From: "Victor Nova" <lostfreeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codexia, codexia-web: init at 0.26.0
Date: Tue, 24 Mar 2026 11:02:16 +0000
Message-ID: <502999.patch.d6acde73f6c2@nixpkgs.nixlore.dev>
In-Reply-To: <502999@nixpkgs.nixlore.dev>
References: <502999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502999/commits/d6acde73f6c22a75e5526c1b2b73aa617fd14d19
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codexia/package-set.nix | 225 ++++++++++++++++++++++++
 pkgs/by-name/co/codexia/package.nix     |   8 +
 pkgs/by-name/co/codexia/web-package.nix |   8 +
 pkgs/top-level/all-packages.nix         |   1 +
 4 files changed, 242 insertions(+)
 create mode 100644 pkgs/by-name/co/codexia/package-set.nix
 create mode 100644 pkgs/by-name/co/codexia/package.nix
 create mode 100644 pkgs/by-name/co/codexia/web-package.nix

diff --git a/pkgs/by-name/co/codexia/package-set.nix b/pkgs/by-name/co/codexia/package-set.nix
new file mode 100644
index 000000000000..96d0805d04cc
--- /dev/null
+++ b/pkgs/by-name/co/codexia/package-set.nix
@@ -0,0 +1,225 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  bun,
+  codex,
+  dbus,
+  desktop-file-utils,
+  fetchFromGitHub,
+  cargo-tauri,
+  jq,
+  makeWrapper,
+  moreutils,
+  nodejs_22,
+  openssl,
+  pkg-config,
+  webkitgtk_4_1,
+  writableTmpDirAsHomeHook,
+  wrapGAppsHook3,
+
+  version ? "0.26.0",
+  srcHash ? "sha256-4JlTGBDCeEyeVxATHFxkQyJrjfCrkyA/b9mVGDbbtKA=",
+  source ? fetchFromGitHub {
+    owner = "milisp";
+    repo = "codexia";
+    tag = "v${version}";
+    hash = srcHash;
+  },
+  cargoHash ? "sha256-zHT5iWqvd2V0GWepehneDmGYnfl7XvIA3FHuxy1zIRs=",
+  nodeModulesHash ? "sha256-8Uo4XufXRlbHxZcbzhyfgqAxZ65jXSLFN/3D8ZpIyTU=",
+  nodejs ? nodejs_22,
+}:
+
+let
+  commonMeta = {
+    homepage = "https://github.com/milisp/codexia";
+    changelog = "https://github.com/milisp/codexia/releases/tag/v${version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ lostmsu ];
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+
+  src = source;
+
+  # Downstreams can point to a fork or local checkout by overriding `source`.
+  # The dependency hashes only need to be overridden when the lockfiles change.
+  node_modules = stdenv.mkDerivation {
+    pname = "codexia-node_modules";
+    inherit src version;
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
+    dontFixup = true;
+    dontPatchShebangs = true;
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
+      cp -R ./node_modules $out
+
+      runHook postInstall
+    '';
+
+    outputHash = nodeModulesHash;
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+
+  commonArgs = {
+    inherit src version cargoHash;
+
+    cargoRoot = "src-tauri";
+    buildAndTestSubdir = "src-tauri";
+    strictDeps = true;
+    doCheck = false;
+
+    postPatch = ''
+      substituteInPlace src-tauri/Cargo.toml \
+        --replace-fail 'features = ["macos-private-api", "protocol-asset", "devtools"]' \
+                       'features = ["macos-private-api", "protocol-asset"]'
+
+      jq '
+        .app.windows |= map(.devtools = false) |
+        .plugins.updater.endpoints = [] |
+        .bundle.createUpdaterArtifacts = false |
+        .bundle.macOS.signingIdentity = null
+      ' src-tauri/tauri.conf.json | sponge src-tauri/tauri.conf.json
+    '';
+
+    configurePhase = ''
+      runHook preConfigure
+
+      cp -R ${node_modules} node_modules
+      chmod -R u+rw node_modules
+      chmod -R u+x node_modules/.bin
+      patchShebangs node_modules
+
+      export HOME=$TMPDIR
+      export PATH="$PWD/node_modules/.bin:$PATH"
+
+      runHook postConfigure
+    '';
+  };
+
+in
+{
+  codexia = rustPlatform.buildRustPackage (
+    finalAttrs:
+    commonArgs
+    // {
+      pname = "codexia";
+
+      nativeBuildInputs = [
+        bun
+        cargo-tauri.hook
+        jq
+        makeWrapper
+        moreutils
+        nodejs
+        pkg-config
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ];
+
+      buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+        dbus
+        openssl
+        webkitgtk_4_1
+      ];
+
+      preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+        gappsWrapperArgs+=(
+          --prefix PATH : "${lib.makeBinPath [ desktop-file-utils ]}"
+        )
+      '';
+
+      tauriBuildFlags = [ "--no-sign" ];
+
+      postInstall =
+        lib.optionalString stdenv.hostPlatform.isDarwin ''
+          mkdir -p $out/bin
+          makeWrapper $out/Applications/codexia.app/Contents/MacOS/codexia $out/bin/codexia
+        ''
+        + ''
+          mkdir -p $out/dist
+          cp -r dist/. $out/dist/
+        '';
+
+      meta = commonMeta // {
+        description = "Desktop workspace and headless server for Codex CLI and Claude Code";
+        mainProgram = "codexia";
+        platforms = cargo-tauri.hook.meta.platforms;
+      };
+    }
+  );
+
+  codexia-web = rustPlatform.buildRustPackage (
+    finalAttrs:
+    commonArgs
+    // {
+      pname = "codexia-web";
+
+      buildNoDefaultFeatures = true;
+      buildFeatures = [ "web" ];
+
+      nativeBuildInputs = [
+        bun
+        jq
+        makeWrapper
+        moreutils
+        nodejs
+        pkg-config
+      ];
+
+      buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+        dbus
+        openssl
+      ];
+
+      preBuild = ''
+        bun run build
+      '';
+
+      postInstall = ''
+        mkdir -p $out/dist
+        cp -r dist/. $out/dist/
+        mv $out/bin/codexia $out/bin/codexia-web
+      '';
+
+      postFixup = ''
+        wrapProgram $out/bin/codexia-web \
+          --prefix PATH : "${lib.makeBinPath [ codex ]}"
+      '';
+
+      meta = commonMeta // {
+        description = "Headless Codexia web server for Codex CLI and Claude Code";
+        mainProgram = "codexia-web";
+        platforms = lib.platforms.linux ++ lib.platforms.darwin;
+      };
+    }
+  );
+}
diff --git a/pkgs/by-name/co/codexia/package.nix b/pkgs/by-name/co/codexia/package.nix
new file mode 100644
index 000000000000..c3cf30d808b3
--- /dev/null
+++ b/pkgs/by-name/co/codexia/package.nix
@@ -0,0 +1,8 @@
+{ lib, callPackages, ... }@args:
+
+(callPackages ./package-set.nix (
+  removeAttrs args [
+    "callPackages"
+    "lib"
+  ]
+)).codexia
diff --git a/pkgs/by-name/co/codexia/web-package.nix b/pkgs/by-name/co/codexia/web-package.nix
new file mode 100644
index 000000000000..eb8115146849
--- /dev/null
+++ b/pkgs/by-name/co/codexia/web-package.nix
@@ -0,0 +1,8 @@
+{ lib, callPackages, ... }@args:
+
+(callPackages ./package-set.nix (
+  removeAttrs args [
+    "callPackages"
+    "lib"
+  ]
+)).codexia-web
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe4f2d48b779..fc5c925104a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3741,6 +3741,7 @@ with pkgs;
   codon = callPackage ../development/compilers/codon {
     inherit (llvmPackages) lld stdenv;
   };
+  codexia-web = callPackage ../by-name/co/codexia/web-package.nix { };
 
   colmapWithCuda = colmap.override { cudaSupport = true; };
 
