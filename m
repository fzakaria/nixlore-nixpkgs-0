From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/56] fluxer-server: remove individual packages in favor of integrated package
Date: Wed, 14 Oct 2026 17:11:03 +0000
Message-ID: <574069.patch.b92b763bf365@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/b92b763bf36517ccfb36e26d075faa2bd31243ee
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/admin.nix        |  46 ---
 pkgs/servers/web-apps/fluxer/api.nix          |  94 -----
 pkgs/servers/web-apps/fluxer/app-proxy.nix    | 151 --------
 pkgs/servers/web-apps/fluxer/default.nix      | 346 ++++++++++++++++--
 pkgs/servers/web-apps/fluxer/gateway.nix      | 154 --------
 pkgs/servers/web-apps/fluxer/gifs.nix         |  33 --
 pkgs/servers/web-apps/fluxer/media-proxy.nix  |  82 -----
 pkgs/servers/web-apps/fluxer/messages.nix     |  35 --
 pkgs/servers/web-apps/fluxer/push.nix         |  33 --
 .../servers/web-apps/fluxer/rust-packages.nix | 304 ---------------
 pkgs/servers/web-apps/fluxer/snowflakes.nix   |  33 --
 pkgs/servers/web-apps/fluxer/static.nix       |  36 --
 pkgs/servers/web-apps/fluxer/unfurl.nix       |  33 --
 pkgs/servers/web-apps/fluxer/users.nix        |  34 --
 pkgs/top-level/all-packages.nix               |  15 +-
 15 files changed, 312 insertions(+), 1117 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/fluxer/admin.nix
 delete mode 100644 pkgs/servers/web-apps/fluxer/api.nix
 delete mode 100644 pkgs/servers/web-apps/fluxer/app-proxy.nix
 delete mode 100644 pkgs/servers/web-apps/fluxer/gateway.nix
 delete mode 100644 pkgs/servers/web-apps/fluxer/gifs.nix
 delete mode 100644 pkgs/servers/web-apps/fluxer/media-proxy.nix
 delete mode 100644 pkgs/servers/web-apps/fluxer/messages.nix
 delete mode 100644 pkgs/servers/web-apps/fluxer/push.nix
 delete mode 100644 pkgs/servers/web-apps/fluxer/rust-packages.nix
 delete mode 100644 pkgs/servers/web-apps/fluxer/snowflakes.nix
 delete mode 100644 pkgs/servers/web-apps/fluxer/static.nix
 delete mode 100644 pkgs/servers/web-apps/fluxer/unfurl.nix
 delete mode 100644 pkgs/servers/web-apps/fluxer/users.nix

diff --git a/pkgs/servers/web-apps/fluxer/admin.nix b/pkgs/servers/web-apps/fluxer/admin.nix
deleted file mode 100644
index 9dd22d1739ae..000000000000
--- a/pkgs/servers/web-apps/fluxer/admin.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  rustPlatform,
-  fetchFromGitHub,
-  tailwindcss_4,
-  cacert,
-  lib,
-  fluxerHashes,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "fluxer-admin";
-  inherit (fluxerHashes) version;
-  cargoHash = fluxerHashes.cargo.hash;
-
-  src = fetchFromGitHub {
-    owner = "fluxerapp";
-    repo = "fluxer";
-    inherit (fluxerHashes) rev hash;
-  };
-
-  nativeBuildInputs = [
-    tailwindcss_4
-  ];
-
-  nativeCheckInputs = [
-    cacert
-  ];
-
-  buildAndTestSubdir = "fluxer_admin";
-
-  # Required for the tests in https://github.com/fluxerapp/fluxer/blob/dfdfffe5de0662eb1fab9b1cc0208748825ff3eb/fluxer_admin/src/templates/components/tooltip.rs
-  checkType = "debug";
-
-  # TODO patch build script instead
-  preBuild = ''
-    mkdir -p node_modules/.bin
-    ln -s ${lib.getExe tailwindcss_4} node_modules/.bin/tailwindcss
-  '';
-
-  meta = {
-    description = "Admin console for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Plus;
-    homepage = "https://github.com/fluxerapp/fluxer";
-    maintainers = [ lib.maintainers.strangeglyph ];
-    mainProgram = "fluxer_admin";
-  };
-})
diff --git a/pkgs/servers/web-apps/fluxer/api.nix b/pkgs/servers/web-apps/fluxer/api.nix
deleted file mode 100644
index e03b27507687..000000000000
--- a/pkgs/servers/web-apps/fluxer/api.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  stdenv,
-  pnpm_11,
-  nodejs_26,
-  nodejs-slim_26,
-  pkg-config,
-  pnpmConfigHook,
-  makeBinaryWrapper,
-  fetchFromGitHub,
-  fetchPnpmDeps,
-  lib,
-  fluxerHashes,
-}:
-let
-  nodejs = nodejs_26;
-  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_26; };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fluxer-api";
-  inherit (fluxerHashes) version;
-
-  src = fetchFromGitHub {
-    owner = "fluxerapp";
-    repo = "fluxer";
-    inherit (fluxerHashes) rev hash;
-  };
-
-  env.npm_config_nodedir = nodejs;
-
-  nativeBuildInputs = [
-    makeBinaryWrapper
-    nodejs
-    pnpm
-    pnpmConfigHook
-    pkg-config
-  ];
-
-  pnpmWorkspaces = [ "fluxer_api..." ];
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs)
-      pname
-      version
-      src
-      pnpmWorkspaces
-      ;
-    inherit pnpm;
-    fetcherVersion = 4;
-    hash = fluxerHashes.pnpm.api;
-  };
-
-  buildPhase = ''
-    runHook preBuild
-
-    pnpm --filter fluxer_api run build
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/{bin,lib}
-
-    pnpm config set --location=project injectWorkspacePackages true
-    pnpm deploy \
-      --filter=fluxer_api \
-      --prod \
-      $out/lib
-
-    mkdir -p $out/lib/fluxer-api
-    cp -r fluxer_api/dist/* $out/lib/fluxer-api/
-
-    cat >$out/bin/fluxer-api <<EOF
-    NODE_PATH="$out/lib/node_modules"
-    ${lib.getExe nodejs} "$out/lib/fluxer-api/AppEntrypoint.js"
-    EOF
-
-    cat >$out/bin/fluxer-api-worker <<EOF
-    NODE_PATH="$out/lib/node_modules"
-    ${lib.getExe nodejs} "$out/lib/fluxer-api/WorkerEntrypoint.js"
-    EOF
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "HTTP API and background workers for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Plus;
-    homepage = "https://github.com/fluxerapp/fluxer";
-    maintainers = [ lib.maintainers.strangeglyph ];
-    mainProgram = "fluxer-api";
-  };
-})
diff --git a/pkgs/servers/web-apps/fluxer/app-proxy.nix b/pkgs/servers/web-apps/fluxer/app-proxy.nix
deleted file mode 100644
index 6ab776d76a00..000000000000
--- a/pkgs/servers/web-apps/fluxer/app-proxy.nix
+++ /dev/null
@@ -1,151 +0,0 @@
-{
-  nodejs_26,
-  nodejs-slim_26,
-  pnpm_11,
-  cacert,
-  cargo,
-  clang,
-  lld,
-  brotli,
-  buildWasmBindgenCli,
-  makeWrapper,
-  pnpmConfigHook,
-  pkg-config,
-  fetchPnpmDeps,
-  fetchCrate,
-  fetchFromGitHub,
-  rustPlatform,
-  runCommand,
-  lib,
-  fluxerHashes,
-}:
-let
-  nodejs = nodejs_26;
-  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_26; };
-  wasm-bindgen-cli = buildWasmBindgenCli rec {
-    src = fetchCrate {
-      pname = "wasm-bindgen-cli";
-      version = "0.2.128";
-      hash = "sha256-a7lcXJnnZkYReja+iUO7NqqrWyv3toxnUgQb8s4IS5s=";
-    };
-
-    cargoDeps = rustPlatform.fetchCargoVendor {
-      inherit src;
-      inherit (src) pname version;
-      hash = "sha256-R1Tas33Ursy8kqsxguAkG0ZhNed2n5uFTAhw1l2qlLY=";
-    };
-  };
-
-  copyVendorDeps =
-    deps:
-    ''cp -r --no-clobber --no-preserve=mode "${deps}/source-registry-0/." "$out/source-registry-0/"'';
-  mergeVendorDeps =
-    root-dep: extra-dep-list:
-    runCommand "merge-vendor-deps" { } ''
-      mkdir -p $out
-
-      cp -r --no-preserve=mode "${root-dep}/." "$out/"
-
-      ${lib.join "\n" (lib.map copyVendorDeps extra-dep-list)}
-    '';
-in
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "fluxer-app-proxy";
-  inherit (fluxerHashes) version;
-
-  src = fetchFromGitHub {
-    owner = "fluxerapp";
-    repo = "fluxer";
-    inherit (fluxerHashes) rev hash;
-  };
-
-  env.npm_config_nodedir = nodejs;
-  env.BUNDLE_LOCAL_ASSETS = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-    nodejs
-    pnpm
-    pnpmConfigHook
-    pkg-config
-    cargo
-    clang.cc
-    lld
-    brotli
-    wasm-bindgen-cli
-  ];
-
-  nativeCheckInputs = [
-    cacert
-  ];
-
-  cargoRootDep = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) src;
-    hash = fluxerHashes.cargo.hash;
-  };
-  cargoExtraDeps = [
-    (rustPlatform.fetchCargoVendor {
-      inherit (finalAttrs) src;
-      hash = fluxerHashes.cargo.lib.fluxcore;
-      sourceRoot = "${finalAttrs.src.name}/fluxer_app/rust/libfluxcore";
-    })
-    (rustPlatform.fetchCargoVendor {
-      inherit (finalAttrs) src;
-      hash = fluxerHashes.cargo.lib.fluxwebp;
-      sourceRoot = "${finalAttrs.src.name}/fluxer_app/rust/libfluxwebp";
-    })
-  ];
-  cargoDeps = mergeVendorDeps finalAttrs.cargoRootDep finalAttrs.cargoExtraDeps;
-
-  buildAndTestSubdir = "fluxer_app_proxy";
-
-  pnpmWorkspaces = [ "fluxer_app..." ];
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs)
-      pname
-      version
-      src
-      pnpmWorkspaces
-      ;
-    inherit pnpm;
-    fetcherVersion = 4;
-    hash = fluxerHashes.pnpm.appProxy;
-  };
-
-  postPatch = ''
-    patchShebangs --build tools/ci/run.sh
-    patchShebangs --build fluxer_app_proxy/scripts/precompress_assets.sh
-  '';
-
-  postBuild = ''
-    (
-      unset CARGO_TARGET_DIR
-      cd fluxer_app
-      pnpm build
-    )
-
-    bash fluxer_app_proxy/scripts/precompress_assets.sh fluxer_app/dist
-  '';
-
-  postInstall = ''
-    mkdir -p $out/share/fluxer_app_proxy
-    cp -r fluxer_app/dist/* $out/share/fluxer_app_proxy
-
-    wrapProgram $out/bin/fluxer_app_proxy \
-      --set-default FLUXER_STATIC_DIR $out/share/fluxer_app_proxy
-  '';
-
-  meta = {
-    description = "Web app and edge proxy for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = with lib.licenses; [
-      agpl3Plus # fluxer
-      cc-by-40 # fluxer_app/src/media/images/i-like-food.svg
-      mit # fluxer_app/src/media/images/neko.png, fluxer_app/src/features/accessibility/components/NekoSprite.tsx
-      asl20 # fluxer_app/src/features/ui/components/icons/InboxIcon.tsx
-    ];
-    homepage = "https://github.com/fluxerapp/fluxer";
-    maintainers = [ lib.maintainers.strangeglyph ];
-    mainProgram = "fluxer_app_proxy";
-  };
-})
diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
index 7afabc987777..4b4b692838fe 100644
--- a/pkgs/servers/web-apps/fluxer/default.nix
+++ b/pkgs/servers/web-apps/fluxer/default.nix
@@ -1,16 +1,65 @@
 {
-  runCommand,
-  callPackage,
+  cacert,
   fetchFromGitHub,
-  fetchPnpmDeps,
   rustPlatform,
+  fetchCrate,
+  buildWasmBindgenCli,
+  lib,
+  tailwindcss_4,
+  pkg-config,
+  vips,
+  libheif,
+  nasm,
+  yasm,
+  jemalloc,
+  zlib,
+  ffmpeg-headless,
+  lcms2,
+  libwebp,
+  libyuv,
+  libde265,
+  dav1d,
+  libaom,
+  zstd,
+  coreutils,
+  gawk,
+  git,
+  bash,
   nodejs_26,
   pnpm_11,
-  lib,
-  ...
+  pnpmConfigHook,
+  beamMinimal28Packages,
+  rustc,
+  cargo,
+  clang,
+  lld,
+  brotli,
+  makeWrapper,
+  runCommand,
+  fetchPnpmDeps,
+  fluxerHashes ? lib.importJSON ./pin.json,
 }:
 let
-  fluxerHashes = lib.importJSON ./pin.json;
+  # build tools
+  nodejs = nodejs_26;
+  pnpm = pnpm_11.override { nodejs-slim = nodejs; };
+  beamPackages = beamMinimal28Packages;
+  zstdStatic = zstd.override { enableStatic = true; };
+  wasm-bindgen-cli = buildWasmBindgenCli rec {
+    src = fetchCrate {
+      pname = "wasm-bindgen-cli";
+      version = "0.2.128";
+      hash = "sha256-a7lcXJnnZkYReja+iUO7NqqrWyv3toxnUgQb8s4IS5s=";
+    };
+
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      inherit src;
+      inherit (src) pname version;
+      hash = "sha256-R1Tas33Ursy8kqsxguAkG0ZhNed2n5uFTAhw1l2qlLY=";
+    };
+  };
+
+  # cargo deps
   copyCargoDeps =
     deps:
     ''cp -r --no-clobber --no-preserve=mode "${deps}/source-registry-0/." "$out/source-registry-0/"'';
@@ -31,26 +80,26 @@ let
     inherit (fluxerHashes) rev hash;
   };
   cargoPrimaryDeps = rustPlatform.fetchCargoVendor {
-    inherit (src) ;
+    inherit src;
     inherit (fluxerHashes.cargo) hash;
   };
   cargoLibFluxcoreDeps = rustPlatform.fetchCargoVendor {
-    inherit (src) ;
+    inherit src;
     hash = fluxerHashes.cargo.libFluxcore;
     sourceRoot = "${src.name}/fluxer_app/rust/libfluxcore";
   };
   cargoLibFluxwebpDeps = rustPlatform.fetchCargoVendor {
-    inherit (src) ;
+    inherit src;
     hash = fluxerHashes.cargo.libFluxwebp;
     sourceRoot = "${src.name}/fluxer_app/rust/libfluxwebp";
   };
   cargoLibGuildMemberListNifDeps = rustPlatform.fetchCargoVendor {
-    inherit (src) ;
+    inherit src;
     hash = fluxerHashes.cargo.libGuildMemberListNif;
     sourceRoot = "${src.name}/fluxer_gateway/native/guild_member_list_oset_nif";
   };
   cargoLibMarkdownPlaintextNifDeps = rustPlatform.fetchCargoVendor {
-    inherit (src) ;
+    inherit src;
     hash = fluxerHashes.cargo.libPushMarkdownPlaintext;
     sourceRoot = "${src.name}/fluxer_gateway/native/push_markdown_plaintext_nif";
   };
@@ -60,28 +109,255 @@ let
     cargoLibGuildMemberListNifDeps
     cargoLibMarkdownPlaintextNifDeps
   ];
-  nodejs = nodejs_26;
-  pnpm = pnpm_11.override { nodejs-slim = nodejs; };
-  pnpmDeps = fetchPnpmDeps {
-    inherit src;
-    inherit pnpm;
-    pname = "fluxer-pnpm-deps-0";
-    fetcherVersion = 4;
-    hash = fluxerHashes.pnpm;
-  };
+
+  # hooks
+  adminPostInstallHook = ''
+    mv $out/bin/fluxer_admin $out/bin/fluxer-admin
+  '';
+  apiPostBuildHook = ''
+    pnpm --filter fluxer_api run build
+  '';
+  apiPostInstallHook = ''
+    mkdir -p $out/lib/fluxer-api-deps
+
+    pnpm config set --location=project injectWorkspacePackages true
+    pnpm deploy \
+      --filter=fluxer_api \
+      --prod \
+      $out/lib/fluxer-api
+
+    mkdir -p $out/lib/fluxer-api
+    cp -r fluxer_api/dist $out/lib/fluxer-api/dist
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/fluxer-api \
+      --add-flags "$out/lib/fluxer-api/dist/AppEntrypoint.js"
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/fluxer-api-worker \
+      --add-flags "$out/lib/fluxer-api/dist/WorkerEntrypoint.js"
+  '';
+  appProxyPostPatchHook = ''
+    patchShebangs --build tools/ci/run.sh
+    patchShebangs --build fluxer_app_proxy/scripts/precompress_assets.sh
+  '';
+  appProxyPostBuildHook = ''
+    (
+      unset CARGO_TARGET_DIR
+      cd fluxer_app
+      pnpm build
+    )
+
+    bash fluxer_app_proxy/scripts/precompress_assets.sh fluxer_app/dist
+  '';
+  appProxyPostInstallHook = ''
+    mkdir -p $out/share/fluxer_app_proxy
+    cp -r fluxer_app/dist/* $out/share/fluxer_app_proxy
+
+    wrapProgram $out/bin/fluxer_app_proxy \
+      --set-default FLUXER_STATIC_DIR $out/share/fluxer_app_proxy
+
+    mv $out/bin/fluxer_app_proxy $out/bin/fluxer-app-proxy
+  '';
+  mediaProxyPostInstallHook = ''
+    wrapProgram $out/bin/fluxer-media-proxy \
+      --suffix LD_PRELOAD : ${jemalloc}/lib/libjemalloc.so \
+      --set-default MALLOC_CONF "background_thread:true,metadata_thp:auto,dirty_decay_ms:5000,muzzy_decay_ms:5000" \
+      --set-default VIPS_CONCURRENCY 1 \
+      --set-default VIPS_DISC_THRESHOLD 1g
+  '';
+  staticPostInstallHook = ''
+    mkdir -p $out/share/fluxer-static
+
+    cp -r fluxer_static/* $out/share/fluxer-static
+  '';
 in
-{
-  fluxer-admin = callPackage ./admin.nix { inherit fluxerHashes; };
-  fluxer-api = callPackage ./api.nix { inherit fluxerHashes; };
-  fluxer-app-proxy = callPackage ./app-proxy.nix { inherit fluxerHashes; };
-  fluxer-gateway = callPackage ./gateway.nix { inherit fluxerHashes; };
-  fluxer-gifs = callPackage ./gifs.nix { inherit fluxerHashes; };
-  fluxer-media-proxy = callPackage ./media-proxy.nix { inherit fluxerHashes; };
-  fluxer-messages = callPackage ./messages.nix { inherit fluxerHashes; };
-  fluxer-push = callPackage ./push.nix { inherit fluxerHashes; };
-  fluxer-snowflakes = callPackage ./snowflakes.nix { inherit fluxerHashes; };
-  fluxer-static = callPackage ./static.nix { inherit fluxerHashes; };
-  fluxer-unfurl = callPackage ./unfurl.nix { inherit fluxerHashes; };
-  fluxer-users = callPackage ./users.nix { inherit fluxerHashes; };
-  fluxer-rust-packages = callPackage ./rust-packages.nix { inherit fluxerHashes cargoDeps pnpmDeps; };
-}
+rustPlatform.buildRustPackage (
+  finalAttrs:
+  let
+    fluxer-gateway = beamPackages.rebar3Relx {
+      pname = "fluxer-gateway";
+      inherit (finalAttrs) src version;
+
+      releaseType = "release";
+      profile = "prod";
+
+      env.REBAR_SKIP_PROJECT_PLUGINS = "1";
+
+      nativeBuildInputs = [
+        cargo
+        rustc
+        rustPlatform.cargoSetupHook
+        makeWrapper
+      ];
+
+      buildInputs = [
+        coreutils
+        gawk
+      ];
+
+      checkouts =
+        (beamPackages.fetchRebar3Deps {
+          inherit (finalAttrs) version;
+          name = "fluxer-gateway-deps-0";
+          src = "${finalAttrs.src}/fluxer_gateway";
+          sha256 = fluxerHashes.rebar;
+        }).overrideAttrs
+          (
+            final: prev: {
+              nativeBuildInputs = (prev.nativeBuildInputs or [ ]) ++ [
+                git
+                cacert
+              ];
+              postInstall = ''
+                find $out -name .git -prune -execdir rm -r {} +
+              '';
+            }
+          );
+
+      cargoDeps = finalAttrs.cargoDeps;
+
+      postPatch = ''
+        cp fluxer_gateway/config/sys.config{.template,}
+
+        patchShebangs --build tools/ci/run.sh
+      '';
+
+      preConfigure = ''
+        cd fluxer_gateway
+      '';
+
+      postConfigure =
+        let
+          pkg = "eqwalizer_support";
+        in
+        ''
+          mv _checkouts/${pkg}/${pkg} intermediate-dir
+          rm -r _checkouts/${pkg}
+          mv intermediate-dir _checkouts/${pkg}
+
+          substituteInPlace _checkouts/ezstd/Makefile \
+            --replace-fail '@./build_deps.sh' '@${lib.getExe bash} build_deps.sh'
+
+          # Prevent ezstd from fetching and building its own zstd
+          mkdir -p _checkouts/ezstd/_build/deps/zstd/lib
+          cp ${zstd.dev}/include/*.h _checkouts/ezstd/_build/deps/zstd/lib
+          cp ${zstdStatic.out}/lib/libzstd.a _checkouts/ezstd/_build/deps/zstd/lib
+        '';
+
+      postFixup = ''
+        mv $out/bin/fluxer_gateway $out/bin/.fluxer_gateway
+
+        install --mode=0755 scripts/docker_entrypoint.sh $out/bin/fluxer-gateway
+        substituteInPlace $out/bin/fluxer-gateway \
+          --replace-fail "#!/usr/bin/env sh" "#!${lib.getExe bash}" \
+          --replace-fail "/opt/fluxer_gateway/bin/fluxer_gateway" "$out/bin/.fluxer_gateway"
+
+        wrapProgram $out/bin/fluxer-gateway \
+          --set-default FLUXER_ERLANG_NODE_NAME fluxer-gateway@127.0.0.1 \
+          --run 'export RELX_OUT_FILE_PATH="''${RELX_OUT_FILE_PATH:-$(mktemp -d)}"' \
+          --prefix PATH : "${
+            lib.makeBinPath [
+              coreutils
+              gawk
+            ]
+          }"
+      '';
+    };
+  in
+  {
+    pname = "fluxer-server";
+    inherit (fluxerHashes) version;
+
+    src = fetchFromGitHub {
+      owner = "fluxerapp";
+      repo = "fluxer";
+      inherit (fluxerHashes) rev hash;
+    };
+
+    env.npm_config_nodedir = nodejs;
+    env.BUNDLE_LOCAL_ASSETS = true;
+
+    inherit cargoDeps;
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit src;
+      inherit pnpm;
+      pname = "fluxer-pnpm-deps-0";
+      fetcherVersion = 4;
+      hash = fluxerHashes.pnpm;
+    };
+
+    nativeBuildInputs = [
+      nasm
+      yasm
+      pkg-config
+      makeWrapper
+      tailwindcss_4
+      nodejs
+      pnpm
+      pnpmConfigHook
+      cargo
+      clang.cc
+      lld
+      brotli
+      wasm-bindgen-cli
+    ];
+
+    nativeCheckInputs = [
+      cacert
+    ];
+
+    buildInputs = [
+      zlib
+      vips
+      libheif
+      ffmpeg-headless
+      lcms2
+      libwebp
+      libyuv
+      libde265
+      dav1d
+      libaom
+      jemalloc
+    ];
+
+    buildFeatures = [
+      "scylla"
+    ];
+
+    postPatch = ''
+      ${appProxyPostPatchHook}
+    '';
+
+    postBuild = ''
+      ${apiPostBuildHook}
+      ${appProxyPostBuildHook}
+    '';
+
+    postInstall = ''
+      ${adminPostInstallHook}
+      ${apiPostInstallHook}
+      ${appProxyPostInstallHook}
+      ${mediaProxyPostInstallHook}
+      ${staticPostInstallHook}
+
+      cp ${fluxer-gateway}/bin/* $out/bin/
+    '';
+
+    passthru = {
+      updateScript = ./update.py;
+    };
+
+    meta = {
+      description = "Rust packages for Fluxer, a free and open source instant messaging and VoIP chat app";
+      license = with lib.licenses; [
+        agpl3Plus # fluxer
+        cc-by-40 # fluxer_app/src/media/images/i-like-food.svg
+        mit # fluxer_app/src/media/images/neko.png, fluxer_app/src/features/accessibility/components/NekoSprite.tsx
+        asl20 # fluxer_app/src/features/ui/components/icons/InboxIcon.tsx
+      ];
+      homepage = "https://github.com/fluxerapp/fluxer";
+      maintainers = [ lib.maintainers.strangeglyph ];
+
+    };
+  }
+)
diff --git a/pkgs/servers/web-apps/fluxer/gateway.nix b/pkgs/servers/web-apps/fluxer/gateway.nix
deleted file mode 100644
index b4b2171d81d7..000000000000
--- a/pkgs/servers/web-apps/fluxer/gateway.nix
+++ /dev/null
@@ -1,154 +0,0 @@
-{
-  rustPlatform,
-  fetchFromGitHub,
-  runCommand,
-  makeWrapper,
-  cacert,
-  coreutils,
-  gawk,
-  git,
-  beamMinimal28Packages,
-  cargo,
-  rustc,
-  bash,
-  zstd,
-  lib,
-  fluxerHashes,
-}:
-let
-  beamPackages = beamMinimal28Packages;
-  zstdStatic = zstd.override { enableStatic = true; };
-
-  pname = "fluxer-gateway";
-
-  src = fetchFromGitHub {
-    owner = "fluxerapp";
-    repo = "fluxer";
-    inherit (fluxerHashes) rev hash;
-  };
-
-  copyVendorDeps =
-    deps:
-    ''cp -r --no-clobber --no-preserve=mode "${deps}/source-registry-0/." "$out/source-registry-0/"'';
-  mergeVendorDeps =
-    root-dep: extra-dep-list:
-    runCommand "merge-vendor-deps" { } ''
-      mkdir -p $out
-
-      cp -r --no-preserve=mode "${root-dep}/." "$out/"
-
-      ${lib.join "\n" (lib.map copyVendorDeps extra-dep-list)}
-    '';
-
-  cargoRootDep = rustPlatform.fetchCargoVendor {
-    inherit src;
-    hash = fluxerHashes.cargo.hash;
-  };
-  cargoExtraDeps = [
-    (rustPlatform.fetchCargoVendor {
-      inherit src;
-      hash = fluxerHashes.cargo.libGuildMemberListNif;
-      sourceRoot = "${src.name}/fluxer_gateway/native/guild_member_list_oset_nif";
-    })
-    (rustPlatform.fetchCargoVendor {
-      inherit src;
-      hash = fluxerHashes.cargo.libPushMarkdownPlaintext;
-      sourceRoot = "${src.name}/fluxer_gateway/native/push_markdown_plaintext_nif";
-    })
-  ];
-in
-beamPackages.rebar3Relx {
-  inherit pname src;
-  inherit (fluxerHashes) version;
-
-  releaseType = "release";
-  profile = "prod";
-
-  env.REBAR_SKIP_PROJECT_PLUGINS = "1";
-
-  nativeBuildInputs = [
-    cargo
-    rustc
-    rustPlatform.cargoSetupHook
-    makeWrapper
-  ];
-
-  buildInputs = [
-    coreutils
-    gawk
-  ];
-
-  checkouts =
-    (beamPackages.fetchRebar3Deps {
-      inherit (fluxerHashes) version;
-      name = pname;
-      src = "${src}/fluxer_gateway";
-      sha256 = fluxerHashes.rebar;
-    }).overrideAttrs
-      (
-        final: prev: {
-          nativeBuildInputs = (prev.nativeBuildInputs or [ ]) ++ [
-            git
-            cacert
-          ];
-          postInstall = ''
-            find $out -name .git -prune -execdir rm -r {} +
-          '';
-        }
-      );
-
-  cargoDeps = mergeVendorDeps cargoRootDep cargoExtraDeps;
-
-  postPatch = ''
-    cp fluxer_gateway/config/sys.config{.template,}
-
-    patchShebangs --build tools/ci/run.sh
-  '';
-
-  preConfigure = ''
-    cd fluxer_gateway
-  '';
-
-  postConfigure =
-    let
-      pkg = "eqwalizer_support";
-    in
-    ''
-      mv _checkouts/${pkg}/${pkg} intermediate-dir
-      rm -r _checkouts/${pkg}
-      mv intermediate-dir _checkouts/${pkg}
-
-      substituteInPlace _checkouts/ezstd/Makefile \
-        --replace-fail '@./build_deps.sh' '@${lib.getExe bash} build_deps.sh'
-
-      # Prevent ezstd from fetching and building its own zstd
-      mkdir -p _checkouts/ezstd/_build/deps/zstd/lib
-      cp ${zstd.dev}/include/*.h _checkouts/ezstd/_build/deps/zstd/lib
-      cp ${zstdStatic.out}/lib/libzstd.a _checkouts/ezstd/_build/deps/zstd/lib
-    '';
-
-  postFixup = ''
-    wrapProgram $out/bin/fluxer_gateway \
-      --set-default FLUXER_ERLANG_NODE_NAME fluxer-gateway@127.0.0.1 \
-      --run 'export RELX_OUT_FILE_PATH="''${RELX_OUT_FILE_PATH:-$(mktemp -d)}"' \
-      --prefix PATH : "${
-        lib.makeBinPath [
-          coreutils
-          gawk
-        ]
-      }"
-
-    install --mode=0755 scripts/docker_entrypoint.sh $out/bin/fluxer_gateway-entrypoint
-    substituteInPlace $out/bin/fluxer_gateway-entrypoint \
-      --replace-fail "#!/usr/bin/env sh" "#!${lib.getExe bash}" \
-      --replace-fail "/opt/fluxer_gateway/bin/fluxer_gateway" "$out/bin/fluxer_gateway"
-  '';
-
-  meta = {
-    description = "Realtime gateway for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Plus;
-    homepage = "https://github.com/fluxerapp/fluxer";
-    maintainers = [ lib.maintainers.strangeglyph ];
-    mainProgram = "fluxer_gateway-entrypoint";
-  };
-}
diff --git a/pkgs/servers/web-apps/fluxer/gifs.nix b/pkgs/servers/web-apps/fluxer/gifs.nix
deleted file mode 100644
index 4530cf378c7f..000000000000
--- a/pkgs/servers/web-apps/fluxer/gifs.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  cacert,
-  fetchFromGitHub,
-  rustPlatform,
-  lib,
-  fluxerHashes,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "fluxer-gifs";
-  inherit (fluxerHashes) version;
-
-  src = fetchFromGitHub {
-    owner = "fluxerapp";
-    repo = "fluxer";
-    inherit (fluxerHashes) rev hash;
-  };
-
-  cargoHash = fluxerHashes.cargo.hash;
-
-  buildAndTestSubdir = "fluxer_gifs";
-
-  nativeCheckInputs = [
-    cacert
-  ];
-
-  meta = {
-    description = "Gif search and proxy service for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Plus;
-    homepage = "https://github.com/fluxerapp/fluxer";
-    maintainers = [ lib.maintainers.strangeglyph ];
-    mainProgram = "fluxer-gifs";
-  };
-})
diff --git a/pkgs/servers/web-apps/fluxer/media-proxy.nix b/pkgs/servers/web-apps/fluxer/media-proxy.nix
deleted file mode 100644
index e50b107bea04..000000000000
--- a/pkgs/servers/web-apps/fluxer/media-proxy.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  pkg-config,
-  vips,
-  libheif,
-  nasm,
-  yasm,
-  jemalloc,
-  zlib,
-  ffmpeg-headless,
-  lcms2,
-  libwebp,
-  libyuv,
-  libde265,
-  dav1d,
-  libaom,
-  cacert,
-  fetchFromGitHub,
-  rustPlatform,
-  lib,
-  fluxerHashes,
-  makeWrapper,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "fluxer-media-proxy";
-  inherit (fluxerHashes) version;
-
-  src = fetchFromGitHub {
-    owner = "fluxerapp";
-    repo = "fluxer";
-    inherit (fluxerHashes) rev hash;
-  };
-
-  cargoHash = fluxerHashes.cargo.hash;
-
-  buildAndTestSubdir = "fluxer_media_proxy";
-
-  nativeBuildInputs = [
-    nasm
-    yasm
-    pkg-config
-    makeWrapper
-  ];
-
-  nativeCheckInputs = [
-    cacert
-  ];
-
-  buildInputs = [
-    zlib
-    vips
-    libheif
-    ffmpeg-headless
-    lcms2
-    libwebp
-    libyuv
-    libde265
-    dav1d
-    libaom
-    jemalloc
-  ];
-
-  # Seems like a mismatch with the upstream media libraries
-  checkFlags = [
-    "--skip=media_process::tests::animated_apng::apng_with_saturated_num_plays_clamps_per_format_instead_of_failing"
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/fluxer-media-proxy \
-      --suffix LD_PRELOAD : ${jemalloc}/lib/libjemalloc.so \
-      --set-default MALLOC_CONF "background_thread:true,metadata_thp:auto,dirty_decay_ms:5000,muzzy_decay_ms:5000" \
-      --set-default VIPS_CONCURRENCY 1 \
-      --set-default VIPS_DISC_THRESHOLD 1g
-  '';
-
-  meta = {
-    description = "High-throughput media transcoding proxy for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Plus;
-    homepage = "https://github.com/fluxerapp/fluxer";
-    maintainers = [ lib.maintainers.strangeglyph ];
-    mainProgram = "fluxer-media-proxy";
-  };
-})
diff --git a/pkgs/servers/web-apps/fluxer/messages.nix b/pkgs/servers/web-apps/fluxer/messages.nix
deleted file mode 100644
index 94c0263c3bd1..000000000000
--- a/pkgs/servers/web-apps/fluxer/messages.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  cacert,
-  fetchFromGitHub,
-  rustPlatform,
-  lib,
-  fluxerHashes,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "fluxer-messages";
-  inherit (fluxerHashes) version;
-
-  src = fetchFromGitHub {
-    owner = "fluxerapp";
-    repo = "fluxer";
-    inherit (fluxerHashes) rev hash;
-  };
-
-  cargoHash = fluxerHashes.cargo.hash;
-
-  buildFeatures = [ "scylla" ];
-  buildAndTestSubdir = "fluxer_messages";
-  checkType = "debug"; # because of fluxer_svc/src/transport.rs:533:20
-
-  nativeCheckInputs = [
-    cacert
-  ];
-
-  meta = {
-    description = "Message storage service for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Plus;
-    homepage = "https://github.com/fluxerapp/fluxer";
-    maintainers = [ lib.maintainers.strangeglyph ];
-    mainProgram = "fluxer-messages";
-  };
-})
diff --git a/pkgs/servers/web-apps/fluxer/push.nix b/pkgs/servers/web-apps/fluxer/push.nix
deleted file mode 100644
index 5f38ddf1ed5a..000000000000
--- a/pkgs/servers/web-apps/fluxer/push.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  cacert,
-  fetchFromGitHub,
-  rustPlatform,
-  lib,
-  fluxerHashes,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "fluxer-push";
-  inherit (fluxerHashes) version;
-
-  src = fetchFromGitHub {
-    owner = "fluxerapp";
-    repo = "fluxer";
-    inherit (fluxerHashes) rev hash;
-  };
-
-  cargoHash = fluxerHashes.cargo.hash;
-
-  buildAndTestSubdir = "fluxer_push";
-
-  nativeCheckInputs = [
-    cacert
-  ];
-
-  meta = {
-    description = "Push notification delivery service and push relay for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Plus;
-    homepage = "https://github.com/fluxerapp/fluxer";
-    maintainers = [ lib.maintainers.strangeglyph ];
-    mainProgram = "fluxer-push";
-  };
-})
diff --git a/pkgs/servers/web-apps/fluxer/rust-packages.nix b/pkgs/servers/web-apps/fluxer/rust-packages.nix
deleted file mode 100644
index 76d0e1367b67..000000000000
--- a/pkgs/servers/web-apps/fluxer/rust-packages.nix
+++ /dev/null
@@ -1,304 +0,0 @@
-{
-  cacert,
-  fetchFromGitHub,
-  fetchpatch,
-  rustPlatform,
-  fetchCrate,
-  buildWasmBindgenCli,
-  lib,
-  tailwindcss_4,
-  pkg-config,
-  vips,
-  libheif,
-  nasm,
-  yasm,
-  jemalloc,
-  zlib,
-  ffmpeg-headless,
-  lcms2,
-  libwebp,
-  libyuv,
-  libde265,
-  dav1d,
-  libaom,
-  zstd,
-  coreutils,
-  gawk,
-  git,
-  bash,
-  nodejs_26,
-  pnpm_11,
-  pnpmConfigHook,
-  beamMinimal28Packages,
-  rustc,
-  cargo,
-  clang,
-  lld,
-  brotli,
-  makeWrapper,
-  cargoDeps,
-  pnpmDeps,
-  fluxerHashes,
-}:
-let
-  nodejs = nodejs_26;
-  pnpm = pnpm_11.override { nodejs-slim = nodejs; };
-  beamPackages = beamMinimal28Packages;
-  zstdStatic = zstd.override { enableStatic = true; };
-  wasm-bindgen-cli = buildWasmBindgenCli rec {
-    src = fetchCrate {
-      pname = "wasm-bindgen-cli";
-      version = "0.2.128";
-      hash = "sha256-a7lcXJnnZkYReja+iUO7NqqrWyv3toxnUgQb8s4IS5s=";
-    };
-
-    cargoDeps = rustPlatform.fetchCargoVendor {
-      inherit src;
-      inherit (src) pname version;
-      hash = "sha256-R1Tas33Ursy8kqsxguAkG0ZhNed2n5uFTAhw1l2qlLY=";
-    };
-  };
-
-  apiPostBuildHook = ''
-    pnpm --filter fluxer_api run build
-  '';
-  apiPostInstallHook = ''
-    mkdir -p $out/lib/fluxer-api-deps
-
-    pnpm config set --location=project injectWorkspacePackages true
-    pnpm deploy \
-      --filter=fluxer_api \
-      --prod \
-      $out/lib/fluxer-api-deps
-
-    mkdir -p $out/lib/fluxer-api
-    cp -r fluxer_api/dist/* $out/lib/fluxer-api/
-
-    cat >$out/bin/fluxer-api <<EOF
-    export NODE_PATH="$out/lib/fluxer-api-deps/node_modules"
-    ${lib.getExe nodejs} "$out/lib/fluxer-api/AppEntrypoint.js"
-    EOF
-    chmod +x $out/bin/fluxer-api
-
-    cat >$out/bin/fluxer-api-worker <<EOF
-    export NODE_PATH="$out/lib/fluxer-api-deps/node_modules"
-    ${lib.getExe nodejs} "$out/lib/fluxer-api/WorkerEntrypoint.js"
-    EOF
-    chmod +x $out/bin/fluxer-api-worker
-  '';
-  appProxyPostPatchHook = ''
-    patchShebangs --build tools/ci/run.sh
-    patchShebangs --build fluxer_app_proxy/scripts/precompress_assets.sh
-  '';
-  appProxyPostBuildHook = ''
-    (
-      unset CARGO_TARGET_DIR
-      cd fluxer_app
-      pnpm build
-    )
-
-    bash fluxer_app_proxy/scripts/precompress_assets.sh fluxer_app/dist
-  '';
-  appProxyPostInstallHook = ''
-    mkdir -p $out/share/fluxer_app_proxy
-    cp -r fluxer_app/dist/* $out/share/fluxer_app_proxy
-
-    wrapProgram $out/bin/fluxer_app_proxy \
-      --set-default FLUXER_STATIC_DIR $out/share/fluxer_app_proxy
-  '';
-  mediaProxyPostInstallHook = ''
-    wrapProgram $out/bin/fluxer-media-proxy \
-      --suffix LD_PRELOAD : ${jemalloc}/lib/libjemalloc.so \
-      --set-default MALLOC_CONF "background_thread:true,metadata_thp:auto,dirty_decay_ms:5000,muzzy_decay_ms:5000" \
-      --set-default VIPS_CONCURRENCY 1 \
-      --set-default VIPS_DISC_THRESHOLD 1g
-  '';
-  staticPostInstallHook = ''
-    mkdir -p $out/share/fluxer-static
-
-    cp -r fluxer_static/* $out/share/fluxer-static
-  '';
-in
-rustPlatform.buildRustPackage (
-  finalAttrs:
-  let
-    fluxer-gateway = beamPackages.rebar3Relx {
-      pname = "fluxer-gateway";
-      inherit (finalAttrs) src version;
-
-      releaseType = "release";
-      profile = "prod";
-
-      env.REBAR_SKIP_PROJECT_PLUGINS = "1";
-
-      nativeBuildInputs = [
-        cargo
-        rustc
-        rustPlatform.cargoSetupHook
-        makeWrapper
-      ];
-
-      buildInputs = [
-        coreutils
-        gawk
-      ];
-
-      checkouts =
-        (beamPackages.fetchRebar3Deps {
-          inherit (finalAttrs) version;
-          name = "fluxer-gateway-deps-0";
-          src = "${finalAttrs.src}/fluxer_gateway";
-          sha256 = fluxerHashes.rebar;
-        }).overrideAttrs
-          (
-            final: prev: {
-              nativeBuildInputs = (prev.nativeBuildInputs or [ ]) ++ [
-                git
-                cacert
-              ];
-              postInstall = ''
-                find $out -name .git -prune -execdir rm -r {} +
-              '';
-            }
-          );
-
-      cargoDeps = finalAttrs.cargoDeps;
-
-      postPatch = ''
-        cp fluxer_gateway/config/sys.config{.template,}
-
-        patchShebangs --build tools/ci/run.sh
-      '';
-
-      preConfigure = ''
-        cd fluxer_gateway
-      '';
-
-      postConfigure =
-        let
-          pkg = "eqwalizer_support";
-        in
-        ''
-          mv _checkouts/${pkg}/${pkg} intermediate-dir
-          rm -r _checkouts/${pkg}
-          mv intermediate-dir _checkouts/${pkg}
-
-          substituteInPlace _checkouts/ezstd/Makefile \
-            --replace-fail '@./build_deps.sh' '@${lib.getExe bash} build_deps.sh'
-
-          # Prevent ezstd from fetching and building its own zstd
-          mkdir -p _checkouts/ezstd/_build/deps/zstd/lib
-          cp ${zstd.dev}/include/*.h _checkouts/ezstd/_build/deps/zstd/lib
-          cp ${zstdStatic.out}/lib/libzstd.a _checkouts/ezstd/_build/deps/zstd/lib
-        '';
-
-      postFixup = ''
-        wrapProgram $out/bin/fluxer_gateway \
-          --set-default FLUXER_ERLANG_NODE_NAME fluxer-gateway@127.0.0.1 \
-          --run 'export RELX_OUT_FILE_PATH="''${RELX_OUT_FILE_PATH:-$(mktemp -d)}"' \
-          --prefix PATH : "${
-            lib.makeBinPath [
-              coreutils
-              gawk
-            ]
-          }"
-
-        install --mode=0755 scripts/docker_entrypoint.sh $out/bin/fluxer_gateway-entrypoint
-        substituteInPlace $out/bin/fluxer_gateway-entrypoint \
-          --replace-fail "#!/usr/bin/env sh" "#!${lib.getExe bash}" \
-          --replace-fail "/opt/fluxer_gateway/bin/fluxer_gateway" "$out/bin/fluxer_gateway"
-      '';
-    };
-  in
-  {
-    pname = "fluxer-server";
-    inherit (fluxerHashes) version;
-
-    src = fetchFromGitHub {
-      owner = "fluxerapp";
-      repo = "fluxer";
-      inherit (fluxerHashes) rev hash;
-    };
-
-    env.npm_config_nodedir = nodejs;
-    env.BUNDLE_LOCAL_ASSETS = true;
-
-    inherit cargoDeps pnpmDeps;
-
-    nativeBuildInputs = [
-      nasm
-      yasm
-      pkg-config
-      makeWrapper
-      tailwindcss_4
-      nodejs
-      pnpm
-      pnpmConfigHook
-      cargo
-      clang.cc
-      lld
-      brotli
-      wasm-bindgen-cli
-    ];
-
-    nativeCheckInputs = [
-      cacert
-    ];
-
-    buildInputs = [
-      zlib
-      vips
-      libheif
-      ffmpeg-headless
-      lcms2
-      libwebp
-      libyuv
-      libde265
-      dav1d
-      libaom
-      jemalloc
-    ];
-
-    buildFeatures = [
-      "scylla"
-    ];
-
-    patches = [
-      (fetchpatch {
-        url = "https://github.com/strangeglyph/fluxer/commit/e3d482c1fdc2.patch";
-        hash = "sha256-gegp288cAFpa5fpeRFIaaecgn5wRv9neoT9koYqu/Ak=";
-      })
-    ];
-
-    postPatch = ''
-      ${appProxyPostPatchHook}
-    '';
-
-    postBuild = ''
-      ${apiPostBuildHook}
-      ${appProxyPostBuildHook}
-    '';
-
-    postInstall = ''
-      ${apiPostInstallHook}
-      ${appProxyPostInstallHook}
-      ${mediaProxyPostInstallHook}
-      ${staticPostInstallHook}
-
-      cp ${fluxer-gateway}/bin/* $out/bin/
-    '';
-
-    meta = {
-      description = "Rust packages for Fluxer, a free and open source instant messaging and VoIP chat app";
-      license = with lib.licenses; [
-        agpl3Plus # fluxer
-        cc-by-40 # fluxer_app/src/media/images/i-like-food.svg
-        mit # fluxer_app/src/media/images/neko.png, fluxer_app/src/features/accessibility/components/NekoSprite.tsx
-        asl20 # fluxer_app/src/features/ui/components/icons/InboxIcon.tsx
-      ];
-      homepage = "https://github.com/fluxerapp/fluxer";
-      maintainers = [ lib.maintainers.strangeglyph ];
-
-    };
-  }
-)
diff --git a/pkgs/servers/web-apps/fluxer/snowflakes.nix b/pkgs/servers/web-apps/fluxer/snowflakes.nix
deleted file mode 100644
index 9801f6230094..000000000000
--- a/pkgs/servers/web-apps/fluxer/snowflakes.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  cacert,
-  fetchFromGitHub,
-  rustPlatform,
-  lib,
-  fluxerHashes,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "fluxer-snowflakes";
-  inherit (fluxerHashes) version;
-
-  src = fetchFromGitHub {
-    owner = "fluxerapp";
-    repo = "fluxer";
-    inherit (fluxerHashes) rev hash;
-  };
-
-  cargoHash = fluxerHashes.cargo.hash;
-
-  buildAndTestSubdir = "fluxer_snowflakes";
-
-  nativeCheckInputs = [
-    cacert
-  ];
-
-  meta = {
-    description = "Snowflake ID service for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Plus;
-    homepage = "https://github.com/fluxerapp/fluxer";
-    maintainers = [ lib.maintainers.strangeglyph ];
-    mainProgram = "fluxer-snowflakes";
-  };
-})
diff --git a/pkgs/servers/web-apps/fluxer/static.nix b/pkgs/servers/web-apps/fluxer/static.nix
deleted file mode 100644
index ac8cbfcb7d84..000000000000
--- a/pkgs/servers/web-apps/fluxer/static.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  fetchFromGitHub,
-  stdenv,
-  lib,
-  fluxerHashes,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fluxer-static";
-
-  inherit (fluxerHashes) version;
-
-  src = fetchFromGitHub {
-    owner = "fluxerapp";
-    repo = "fluxer";
-    inherit (fluxerHashes) rev hash;
-  };
-
-  installPhase = ''
-    mkdir -p $out/share/fluxer-static
-
-    cp -r fluxer_static/* $out/share/fluxer-static
-  '';
-
-  meta = {
-    description = "Static asset bundle for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license =
-      with lib.licenses;
-      AND [
-        cc-by-sa-40 # fluxer assets
-        cc-by-40 # Twemoji redist
-        # TODO spellcheck licenses - fluxer_static/desktop/spellcheck/dictionaries/NOTICE.md
-      ];
-    homepage = "https://github.com/fluxerapp/fluxer";
-    maintainers = [ lib.maintainers.strangeglyph ];
-  };
-})
diff --git a/pkgs/servers/web-apps/fluxer/unfurl.nix b/pkgs/servers/web-apps/fluxer/unfurl.nix
deleted file mode 100644
index f9f48aef6741..000000000000
--- a/pkgs/servers/web-apps/fluxer/unfurl.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  cacert,
-  fetchFromGitHub,
-  rustPlatform,
-  lib,
-  fluxerHashes,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "fluxer-unfurl";
-  inherit (fluxerHashes) version;
-
-  src = fetchFromGitHub {
-    owner = "fluxerapp";
-    repo = "fluxer";
-    inherit (fluxerHashes) rev hash;
-  };
-
-  cargoHash = fluxerHashes.cargo.hash;
-
-  buildAndTestSubdir = "fluxer_unfurl";
-
-  nativeCheckInputs = [
-    cacert
-  ];
-
-  meta = {
-    description = "Link unfurl and embed service for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Plus;
-    homepage = "https://github.com/fluxerapp/fluxer";
-    maintainers = [ lib.maintainers.strangeglyph ];
-    mainProgram = "fluxer-unfurl";
-  };
-})
diff --git a/pkgs/servers/web-apps/fluxer/users.nix b/pkgs/servers/web-apps/fluxer/users.nix
deleted file mode 100644
index 8ef464e5ed24..000000000000
--- a/pkgs/servers/web-apps/fluxer/users.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  cacert,
-  fetchFromGitHub,
-  rustPlatform,
-  lib,
-  fluxerHashes,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "fluxer-users";
-  inherit (fluxerHashes) version;
-
-  src = fetchFromGitHub {
-    owner = "fluxerapp";
-    repo = "fluxer";
-    inherit (fluxerHashes) rev hash;
-  };
-
-  cargoHash = fluxerHashes.cargo.hash;
-
-  buildFeatures = [ "scylla" ];
-  buildAndTestSubdir = "fluxer_users";
-
-  nativeCheckInputs = [
-    cacert
-  ];
-
-  meta = {
-    description = "User storage service for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Plus;
-    homepage = "https://github.com/fluxerapp/fluxer";
-    maintainers = [ lib.maintainers.strangeglyph ];
-    mainProgram = "fluxer-users";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45efa711eff7..1fae157c2455 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6855,20 +6855,7 @@ with pkgs;
   freshrss = callPackage ../servers/web-apps/freshrss { };
   freshrss-extensions = recurseIntoAttrs (callPackage ../servers/web-apps/freshrss/extensions { });
 
-  inherit (callPackage ../servers/web-apps/fluxer { })
-    fluxer-rust-packages
-    fluxer-admin
-    fluxer-api
-    fluxer-app-proxy
-    fluxer-gateway
-    fluxer-gifs
-    fluxer-media-proxy
-    fluxer-messages
-    fluxer-push
-    fluxer-snowflakes
-    fluxer-static
-    fluxer-unfurl
-    fluxer-users;
+  fluxer-server = callPackage ../servers/web-apps/fluxer { };
 
   grafanaPlugins = recurseIntoAttrs (callPackages ../servers/monitoring/grafana/plugins { });
 
