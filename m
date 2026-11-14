From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sharkey: drop
Date: Sat, 14 Nov 2026 12:21:26 +0000
Message-ID: <588119.patch.ea2ac037fb2d@nixpkgs.nixlore.dev>
In-Reply-To: <588119@nixpkgs.nixlore.dev>
References: <588119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588119/commits/ea2ac037fb2d4703df643487b12b68429dd90646
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sharkey has only received very sporadic releases and is still on a 2025
major version, using Node 22 which is near EOL. Considering its attack
surface, this maintainance state is not acceptable.
---
 pkgs/by-name/sh/sharkey/package.nix | 183 ----------------------------
 pkgs/top-level/aliases.nix          |   1 +
 2 files changed, 1 insertion(+), 183 deletions(-)
 delete mode 100644 pkgs/by-name/sh/sharkey/package.nix

diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
deleted file mode 100644
index 684383e39521..000000000000
--- a/pkgs/by-name/sh/sharkey/package.nix
+++ /dev/null
@@ -1,183 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  nixosTests,
-  bash,
-  cairo,
-  cctools,
-  ffmpeg-headless,
-  giflib,
-  jemalloc,
-  makeWrapper,
-  nix-update-script,
-  nodejs-slim_22,
-  pango,
-  pixman,
-  pkg-config,
-  pnpm_10_34_0,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  python3,
-  vips,
-  xcbuild,
-}:
-
-let
-  pnpm = pnpm_10_34_0.override { nodejs-slim = nodejs-slim_22; };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sharkey";
-  version = "2025.4.7";
-
-  src = fetchFromGitLab {
-    domain = "activitypub.software";
-    owner = "TransFem-org";
-    repo = "Sharkey";
-    tag = finalAttrs.version;
-    hash = "sha256-Gfn/oB9cc7LCeQxrfxuCmF7Z9A3VUGZwnhBip07c0kY=";
-    fetchSubmodules = true;
-  };
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
-    pnpm = pnpm;
-    fetcherVersion = 3;
-    hash = "sha256-wrA5Huv7b/P+5MNbScN9KzNwdHMtuceHu+Lw/C9lKlI=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    nodejs-slim_22
-    pkg-config
-    pnpmConfigHook
-    pnpm
-    python3
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    cctools
-    xcbuild
-  ];
-
-  buildInputs = [
-    cairo
-    pango
-    pixman
-    vips
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    giflib
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    # pnpm.fetchDeps doesn't run build scripts, so we need to run postinstall for this package otherwise the frontend
-    # build fails
-    pushd node_modules/.pnpm/node_modules/v-code-diff
-    pnpm postinstall
-    popd
-
-    # rebuild some node modules that have native dependencies
-    export npm_config_nodedir=${nodejs-slim_22}
-
-    pushd node_modules/.pnpm/node_modules/re2
-    pnpm rebuild
-    popd
-
-    pushd node_modules/.pnpm/node_modules/sharp
-    pnpm run install
-    popd
-
-    pushd node_modules/.pnpm/node_modules/canvas
-    NIX_CFLAGS_COMPILE="-include cstdint $NIX_CFLAGS_COMPILE" pnpm run install
-    popd
-
-    pnpm build
-    node scripts/trim-deps.mjs
-    # FIXME: pruning is broken at the moment
-    # CI=true pnpm prune --prod --ignore-scripts
-
-    runHook postBuild
-  '';
-
-  installPhase =
-    let
-      binPath = lib.makeBinPath [
-        bash
-        nodejs-slim_22
-        pnpm
-      ];
-      libPath = lib.makeLibraryPath [
-        ffmpeg-headless
-        jemalloc
-        stdenv.cc.cc
-      ];
-    in
-    ''
-      runHook preInstall
-
-      # adapted from repo dockerfile
-      # https://activitypub.software/TransFem-org/Sharkey/-/blob/develop/Dockerfile?ref_type=heads
-      mkdir -p $out/sharkey
-      cp -r built fluent-emojis node_modules package.json pnpm-workspace.yaml $out/sharkey/
-
-      mkdir -p $out/sharkey/packages/backend
-      cp -r packages/backend/{assets,built,migration,node_modules,ormconfig.js,package.json} $out/sharkey/packages/backend/
-      mkdir -p $out/sharkey/packages/backend/scripts
-      cp -r packages/backend/scripts/check_connect.js $out/sharkey/packages/backend/scripts/
-
-      mkdir -p $out/sharkey/packages/megalodon
-      cp -r packages/megalodon/{lib,node_modules,package.json} $out/sharkey/packages/megalodon/
-
-      mkdir -p $out/sharkey/packages/misskey-{bubble-game,js,reversi}
-      cp -r packages/misskey-bubble-game/{built,node_modules,package.json} $out/sharkey/packages/misskey-bubble-game/
-      cp -r packages/misskey-js/{built,node_modules,package.json} $out/sharkey/packages/misskey-js/
-      cp -r packages/misskey-reversi/{built,node_modules,package.json} $out/sharkey/packages/misskey-reversi/
-
-      mkdir -p $out/sharkey/packages/frontend{,-embed}
-      cp -r packages/frontend/assets $out/sharkey/packages/frontend/
-      cp -r packages/frontend-embed/assets $out/sharkey/packages/frontend-embed/
-
-      mkdir -p $out/sharkey/tossface-emojis
-      cp -r tossface-emojis/dist $out/sharkey/tossface-emojis/
-
-      # create a wrapper script for running sharkey commands (ie. alias for pnpm run)
-      makeWrapper ${lib.getExe pnpm} $out/bin/sharkey \
-        --chdir $out/sharkey \
-        --add-flags run \
-        --set-default NODE_ENV production \
-        --prefix PATH : ${binPath} \
-        --prefix LD_LIBRARY_PATH : ${libPath}
-
-      runHook postInstall
-    '';
-
-  fixupPhase = ''
-    runHook preFixup
-
-    # cleanup dangling symlinks in node_modules, referencing workspace packages we don't include in the final output
-    rm -r $out/sharkey/node_modules/.pnpm/node_modules/{sw,misskey-js-type-generator,frontend-shared}
-
-    # remove packageManager line from package.json; tries to download a different pnpm version into $HOME otherwise
-    sed -i -e '9d' $out/sharkey/package.json
-
-    runHook postFixup
-  '';
-
-  passthru.tests.sharkey = nixosTests.sharkey;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Sharkish microblogging platform";
-    homepage = "https://joinsharkey.org";
-    changelog = "https://activitypub.software/TransFem-org/Sharkey/-/releases/${finalAttrs.version}";
-    license = lib.licenses.agpl3Only;
-    platforms = with lib.platforms; linux ++ darwin;
-    mainProgram = "sharkey";
-    maintainers = with lib.maintainers; [
-      tmarkus
-    ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c5b3b2f02a4f..ecdd7542f3b8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2490,6 +2490,7 @@ mapAliases {
   shadered = throw "shadered has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   shades-of-gray-theme = throw "'shades-of-gray-theme' has been removed because upstream is a 404"; # Added 2025-12-20
   shared_desktop_ontologies = throw "'shared_desktop_ontologies' has been removed as it had been abandoned upstream"; # Added 2025-11-09
+  sharkey = throw "'sharkey' has been dropped as it has not been updated in a sufficiently timely manner considering its attack surface"; # Added 2026-11-14
   shipyard = throw "'shipyard' has been renamed to/replaced by 'jumppad'"; # Converted to throw 2025-10-27
   shisho = throw "'shisho' has been removed, as it is archived upstream. Consider using 'semgrep', 'opengrep', or 'ast-grep' instead"; # Added 2026-04-28
   sic-image-cli = warnAlias "'sic-image-cli' has been renamed to 'imagineer'" imagineer; # Added 2026-03-29
