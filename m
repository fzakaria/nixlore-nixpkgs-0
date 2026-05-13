From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grimoire-deadlock: init at 1.35.1
Date: Wed, 13 May 2026 01:22:25 +0000
Message-ID: <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
In-Reply-To: <519608@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608/commits/66776d3bcaa323bf45fd032be81dfd66076856c6
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: gegnep <96670443+gegnep@users.noreply.github.com>
---
 pkgs/by-name/gr/grimoire-deadlock/package.nix | 175 ++++++++++++++++++
 1 file changed, 175 insertions(+)
 create mode 100644 pkgs/by-name/gr/grimoire-deadlock/package.nix

diff --git a/pkgs/by-name/gr/grimoire-deadlock/package.nix b/pkgs/by-name/gr/grimoire-deadlock/package.nix
new file mode 100644
index 000000000000..1240add684b1
--- /dev/null
+++ b/pkgs/by-name/gr/grimoire-deadlock/package.nix
@@ -0,0 +1,175 @@
+{
+  fetchFromGitHub,
+  pnpm_12,
+  electron_44,
+  stdenv,
+  fetchPnpmDeps,
+  nodejs_24,
+  pnpmConfigHook,
+  makeWrapper,
+  copyDesktopItems,
+  writableTmpDirAsHomeHook,
+  python3,
+  lib,
+  vpkmerge-cli,
+  makeDesktopItem,
+  p7zip,
+  xdg-utils,
+  procps,
+  jq,
+}:
+
+let
+  social-src = fetchFromGitHub {
+    owner = "Slush97";
+    repo = "grimoire-social";
+    rev = "b5811d361450ebe8d863276392ad387a31d8295b";
+    hash = "sha256-D69CEBrGshmGTyoYA8d0CYTdTtmY0xIrpFHDnI2vNdY=";
+  };
+  pnpm = pnpm_12;
+  electron = electron_44;
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "grimoire-deadlock";
+  version = "1.35.1";
+
+  src = fetchFromGitHub {
+    owner = "Slush97";
+    repo = "grimoire";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C3BFeU7UsQYsj+LYg+crzvyoQs7X1VR2ETcjy+e7/A0=";
+  };
+  postUnpack = ''
+    cp -r ${social-src} "$(dirname "$sourceRoot")/grimoire-social"
+    chmod -R u+w "$(dirname "$sourceRoot")/grimoire-social" "$sourceRoot"
+  '';
+
+  postPatch = ''
+    lockedRev=$(jq -r '.nodes."grimoire-social".locked.rev' flake.lock)
+    if [[ "$lockedRev" != "${social-src.rev}" ]]; then
+      echo "grimoire-social pinned to ${social-src.rev}, upstream flake.lock wants $lockedRev"
+      exit 1
+    fi
+  '';
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit (finalAttrs) postUnpack;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-GkJ1wSxBFcuzsHH+Uy/a9w1juFS5bUzH08vzujFK1HA=";
+  };
+
+  nativeBuildInputs = [
+    nodejs_24
+    pnpm
+    pnpmConfigHook
+    makeWrapper
+    copyDesktopItems
+    # electron-builder writes caches under $HOME.
+    writableTmpDirAsHomeHook
+    # node-gyp for the better-sqlite3 rebuild.
+    python3
+    jq
+  ];
+
+  strictDeps = true;
+
+  env = {
+    NO_UPDATE_NOTIFIER = "1";
+    # prod refuses to run without an https value.
+    GRIMOIRE_SOCIAL_BASE_URL = "https://grimoire-social.slusheliott.workers.dev";
+  };
+
+  postConfigure = ''
+    mkdir -p ../grimoire-social/packages/social-types/node_modules
+    ln -s "$PWD/node_modules/zod" ../grimoire-social/packages/social-types/node_modules/zod
+  '';
+
+  preBuild = ''
+    mkdir -p resources/vpkmerge
+    cp ${lib.getExe vpkmerge-cli} resources/vpkmerge/vpkmerge-linux-x86_64
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
+
+    node_modules/.bin/electron-vite build
+
+    npm_config_nodedir=${electron.headers} npm_config_build_from_source=true \
+      node_modules/.bin/electron-builder --dir \
+        --config electron-builder.yml \
+        --config.electronDist="$PWD/electron-dist" \
+        --config.electronVersion=${electron.version} \
+        --config.buildDependenciesFromSource=true
+
+    runHook postBuild
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "grimoire";
+      desktopName = "Grimoire";
+      comment = "Mod manager for Deadlock";
+      exec = "grimoire %U";
+      icon = "grimoire";
+      terminal = false;
+      categories = [ "Game" ];
+      mimeTypes = [ "x-scheme-handler/grimoire" ];
+      startupWMClass = "grimoire";
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/grimoire
+    cp -r release/linux-unpacked/resources $out/share/grimoire/
+
+    for size in 16 24 32 48 64 128 256 512; do
+      install -Dm644 resources/icons/"$size"x"$size".png \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/grimoire.png"
+    done
+
+    makeWrapper ${lib.getExe electron} $out/bin/grimoire \
+      --inherit-argv0 \
+      --set ELECTRON_FORCE_IS_PACKAGED 1 \
+      --set-default VPKMERGE_BINARY ${lib.getExe vpkmerge-cli} \
+      --set-default USE_SYSTEM_7ZA true \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          p7zip
+          xdg-utils
+          procps
+        ]
+      } \
+      --add-flags $out/share/grimoire/resources/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}"
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  passthru = {
+    inherit electron;
+    inherit (finalAttrs) pnpmDeps;
+  };
+
+  meta = {
+    description = "Mod manager and companion tool for Deadlock";
+    homepage = "https://github.com/Slush97/grimoire";
+    changelog = "https://github.com/Slush97/grimoire/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "grimoire";
+    maintainers = with lib.maintainers; [
+      justdeeevin
+      gegnep
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
