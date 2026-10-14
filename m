From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/56] fluxer-server: integrate packages
Date: Wed, 14 Oct 2026 17:11:01 +0000
Message-ID: <574069.patch.e99aa1bd6391@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/e99aa1bd6391e72920a1593df5ae006e834e6b94
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/default.nix      |  92 +++++-
 pkgs/servers/web-apps/fluxer/gateway.nix      |   6 +-
 .../servers/web-apps/fluxer/rust-packages.nix | 304 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   1 +
 4 files changed, 389 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/servers/web-apps/fluxer/rust-packages.nix

diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
index b31b26256d52..059109d8609a 100644
--- a/pkgs/servers/web-apps/fluxer/default.nix
+++ b/pkgs/servers/web-apps/fluxer/default.nix
@@ -1,18 +1,87 @@
-{ callPackage, ... }:
+{
+  runCommand,
+  callPackage,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  rustPlatform,
+  nodejs_26,
+  pnpm_11,
+  lib,
+  ...
+}:
 let
   fluxerHashes = {
-    rev = "83bb9d89c8f24f1975ee3a3e4c8c9ddb38d53929";
-    version = "2026.1010.xxx";
-    hash = "sha256-Vw988gKlwT/c83A5B4T2pgCso4Peq9zOrUmeQTND3F0=";
-    cargo.hash = "sha256-LBbkzQ3FBR0WBgDT8+DZWgX+7hyFQf0FgnlzSWY8ifc=";
-    cargo.lib.fluxcore = "sha256-n9hA0WaUyYpXV9ply8QwUgq4NvmBERIebrfzz2lCd/A=";
-    cargo.lib.fluxwebp = "sha256-zz5JD3jiNCx8FOReZmCm4O2F20s7UbMsfZIM2sIcSS0=";
-    cargo.lib.guildMemberListNif = "sha256-lECOMdkbdWAeL829MrWPWGQI44P+4VMnLIp9Jd+xJJo=";
-    cargo.lib.pushMarkdownPlaintext = "sha256-9HDcMd1qfIOJPIw6D9bLR4rSfbz8Zv/wz9zQe3PoZjM=";
-    pnpm.appProxy = "sha256-/CrJW3DyRkMm3HVSw8wBD/SnK9odbNg6p1mlhKF7KjE=";
-    pnpm.api = "sha256-vrBibeznQIJyMA/56p/5IM3pdnURR6XOjhCRvxZcDng=";
+    rev = "fc8b6e4abff1efb4d4c00816de781ec1c758e754";
+    version = "0-unstable-2026-10-24";
+    hash = "sha256-gHD9y3LXcR1TfFREwsBKQa1zufYn3RuyaH+48Z8WUiw=";
+    cargo = {
+      hash = "sha256-mC7Y84XD1GkEPvrQi2sTit3HMRObsDIryfSPmwhf69A=";
+      libFluxcore = "sha256-n9hA0WaUyYpXV9ply8QwUgq4NvmBERIebrfzz2lCd/A=";
+      libFluxwebp = "sha256-zz5JD3jiNCx8FOReZmCm4O2F20s7UbMsfZIM2sIcSS0=";
+      libGuildMemberListNif = "sha256-lECOMdkbdWAeL829MrWPWGQI44P+4VMnLIp9Jd+xJJo=";
+      libPushMarkdownPlaintext = "sha256-9HDcMd1qfIOJPIw6D9bLR4rSfbz8Zv/wz9zQe3PoZjM=";
+    };
+    pnpm = "sha256-UGGXPujQHtN5xgKxYvYH0NZnB0ozbp0GeVcYf3Aqucw=";
     rebar = "sha256-rGSvSCUjH+BedJga2Kq2B7diDT5M68l2xmp9hbDD5xI=";
   };
+  copyCargoDeps =
+    deps:
+    ''cp -r --no-clobber --no-preserve=mode "${deps}/source-registry-0/." "$out/source-registry-0/"'';
+  mergeCargoDeps =
+    # merge several `fetchCargoVendor` derivations into one store
+    # the primary (`root-dep`) derivation also provides the Cargo.lock that cargoDeps expects
+    root-dep: extra-dep-list:
+    runCommand "merge-vendor-deps" { } ''
+      mkdir -p $out
+
+      cp -r --no-preserve=mode "${root-dep}/." "$out/"
+
+      ${lib.join "\n" (lib.map copyCargoDeps extra-dep-list)}
+    '';
+  src = fetchFromGitHub {
+    owner = "fluxerapp";
+    repo = "fluxer";
+    inherit (fluxerHashes) rev hash;
+  };
+  cargoPrimaryDeps = rustPlatform.fetchCargoVendor {
+    inherit (src) ;
+    inherit (fluxerHashes.cargo) hash;
+  };
+  cargoLibFluxcoreDeps = rustPlatform.fetchCargoVendor {
+    inherit (src) ;
+    hash = fluxerHashes.cargo.libFluxcore;
+    sourceRoot = "${src.name}/fluxer_app/rust/libfluxcore";
+  };
+  cargoLibFluxwebpDeps = rustPlatform.fetchCargoVendor {
+    inherit (src) ;
+    hash = fluxerHashes.cargo.libFluxwebp;
+    sourceRoot = "${src.name}/fluxer_app/rust/libfluxwebp";
+  };
+  cargoLibGuildMemberListNifDeps = rustPlatform.fetchCargoVendor {
+    inherit (src) ;
+    hash = fluxerHashes.cargo.libGuildMemberListNif;
+    sourceRoot = "${src.name}/fluxer_gateway/native/guild_member_list_oset_nif";
+  };
+  cargoLibMarkdownPlaintextNifDeps = rustPlatform.fetchCargoVendor {
+    inherit (src) ;
+    hash = fluxerHashes.cargo.libPushMarkdownPlaintext;
+    sourceRoot = "${src.name}/fluxer_gateway/native/push_markdown_plaintext_nif";
+  };
+  cargoDeps = mergeCargoDeps cargoPrimaryDeps [
+    cargoLibFluxcoreDeps
+    cargoLibFluxwebpDeps
+    cargoLibGuildMemberListNifDeps
+    cargoLibMarkdownPlaintextNifDeps
+  ];
+  nodejs = nodejs_26;
+  pnpm = pnpm_11.override { nodejs-slim = nodejs; };
+  pnpmDeps = fetchPnpmDeps {
+    inherit src;
+    inherit pnpm;
+    pname = "fluxer-pnpm-deps-0";
+    fetcherVersion = 4;
+    hash = fluxerHashes.pnpm;
+  };
 in
 {
   fluxer-admin = callPackage ./admin.nix { inherit fluxerHashes; };
@@ -27,4 +96,5 @@ in
   fluxer-static = callPackage ./static.nix { inherit fluxerHashes; };
   fluxer-unfurl = callPackage ./unfurl.nix { inherit fluxerHashes; };
   fluxer-users = callPackage ./users.nix { inherit fluxerHashes; };
+  fluxer-rust-packages = callPackage ./rust-packages.nix { inherit fluxerHashes cargoDeps pnpmDeps; };
 }
diff --git a/pkgs/servers/web-apps/fluxer/gateway.nix b/pkgs/servers/web-apps/fluxer/gateway.nix
index f6dc29147d0e..b4b2171d81d7 100644
--- a/pkgs/servers/web-apps/fluxer/gateway.nix
+++ b/pkgs/servers/web-apps/fluxer/gateway.nix
@@ -47,12 +47,12 @@ let
   cargoExtraDeps = [
     (rustPlatform.fetchCargoVendor {
       inherit src;
-      hash = fluxerHashes.cargo.lib.guildMemberListNif;
+      hash = fluxerHashes.cargo.libGuildMemberListNif;
       sourceRoot = "${src.name}/fluxer_gateway/native/guild_member_list_oset_nif";
     })
     (rustPlatform.fetchCargoVendor {
       inherit src;
-      hash = fluxerHashes.cargo.lib.pushMarkdownPlaintext;
+      hash = fluxerHashes.cargo.libPushMarkdownPlaintext;
       sourceRoot = "${src.name}/fluxer_gateway/native/push_markdown_plaintext_nif";
     })
   ];
@@ -132,7 +132,7 @@ beamPackages.rebar3Relx {
       --set-default FLUXER_ERLANG_NODE_NAME fluxer-gateway@127.0.0.1 \
       --run 'export RELX_OUT_FILE_PATH="''${RELX_OUT_FILE_PATH:-$(mktemp -d)}"' \
       --prefix PATH : "${
-        lib.mkBinPath [
+        lib.makeBinPath [
           coreutils
           gawk
         ]
diff --git a/pkgs/servers/web-apps/fluxer/rust-packages.nix b/pkgs/servers/web-apps/fluxer/rust-packages.nix
new file mode 100644
index 000000000000..76d0e1367b67
--- /dev/null
+++ b/pkgs/servers/web-apps/fluxer/rust-packages.nix
@@ -0,0 +1,304 @@
+{
+  cacert,
+  fetchFromGitHub,
+  fetchpatch,
+  rustPlatform,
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
+  nodejs_26,
+  pnpm_11,
+  pnpmConfigHook,
+  beamMinimal28Packages,
+  rustc,
+  cargo,
+  clang,
+  lld,
+  brotli,
+  makeWrapper,
+  cargoDeps,
+  pnpmDeps,
+  fluxerHashes,
+}:
+let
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
+      $out/lib/fluxer-api-deps
+
+    mkdir -p $out/lib/fluxer-api
+    cp -r fluxer_api/dist/* $out/lib/fluxer-api/
+
+    cat >$out/bin/fluxer-api <<EOF
+    export NODE_PATH="$out/lib/fluxer-api-deps/node_modules"
+    ${lib.getExe nodejs} "$out/lib/fluxer-api/AppEntrypoint.js"
+    EOF
+    chmod +x $out/bin/fluxer-api
+
+    cat >$out/bin/fluxer-api-worker <<EOF
+    export NODE_PATH="$out/lib/fluxer-api-deps/node_modules"
+    ${lib.getExe nodejs} "$out/lib/fluxer-api/WorkerEntrypoint.js"
+    EOF
+    chmod +x $out/bin/fluxer-api-worker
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
+in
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
+        wrapProgram $out/bin/fluxer_gateway \
+          --set-default FLUXER_ERLANG_NODE_NAME fluxer-gateway@127.0.0.1 \
+          --run 'export RELX_OUT_FILE_PATH="''${RELX_OUT_FILE_PATH:-$(mktemp -d)}"' \
+          --prefix PATH : "${
+            lib.makeBinPath [
+              coreutils
+              gawk
+            ]
+          }"
+
+        install --mode=0755 scripts/docker_entrypoint.sh $out/bin/fluxer_gateway-entrypoint
+        substituteInPlace $out/bin/fluxer_gateway-entrypoint \
+          --replace-fail "#!/usr/bin/env sh" "#!${lib.getExe bash}" \
+          --replace-fail "/opt/fluxer_gateway/bin/fluxer_gateway" "$out/bin/fluxer_gateway"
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
+    inherit cargoDeps pnpmDeps;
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
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/strangeglyph/fluxer/commit/e3d482c1fdc2.patch";
+        hash = "sha256-gegp288cAFpa5fpeRFIaaecgn5wRv9neoT9koYqu/Ak=";
+      })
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
+      ${apiPostInstallHook}
+      ${appProxyPostInstallHook}
+      ${mediaProxyPostInstallHook}
+      ${staticPostInstallHook}
+
+      cp ${fluxer-gateway}/bin/* $out/bin/
+    '';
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22cb0b2a7123..45efa711eff7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6856,6 +6856,7 @@ with pkgs;
   freshrss-extensions = recurseIntoAttrs (callPackage ../servers/web-apps/freshrss/extensions { });
 
   inherit (callPackage ../servers/web-apps/fluxer { })
+    fluxer-rust-packages
     fluxer-admin
     fluxer-api
     fluxer-app-proxy
