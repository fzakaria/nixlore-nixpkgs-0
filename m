From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxer-desktop: init at 0.0.8-unstable-2026-04-09
Date: Sun, 08 Mar 2026 11:03:32 +0000
Message-ID: <497870.patch.1ae22cc2ac82@nixpkgs.nixlore.dev>
In-Reply-To: <497870@nixpkgs.nixlore.dev>
References: <497870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497870/commits/1ae22cc2ac826b381b1200fa445aa4d176db72f5
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: roufpup <pup@awoo.ren>
---
 .../electron-builder-config.patch             |  21 +++
 pkgs/by-name/fl/fluxer-desktop/package.nix    | 151 ++++++++++++++++++
 2 files changed, 172 insertions(+)
 create mode 100644 pkgs/by-name/fl/fluxer-desktop/electron-builder-config.patch
 create mode 100644 pkgs/by-name/fl/fluxer-desktop/package.nix

diff --git a/pkgs/by-name/fl/fluxer-desktop/electron-builder-config.patch b/pkgs/by-name/fl/fluxer-desktop/electron-builder-config.patch
new file mode 100644
index 000000000000..d0d38b9318a4
--- /dev/null
+++ b/pkgs/by-name/fl/fluxer-desktop/electron-builder-config.patch
@@ -0,0 +1,21 @@
+diff --git a/electron-builder.config.cjs b/electron-builder.config.cjs
+index f8f8328c..129d9251 100644
+--- a/electron-builder.config.cjs
++++ b/electron-builder.config.cjs
+@@ -146,10 +146,12 @@ module.exports = {
+ 			},
+ 		],
+ 		desktop: {
+-			Name: productName,
+-			Comment: 'Instant messaging and VoIP application',
+-			Categories: 'Network;InstantMessaging;',
+-			StartupWMClass: isCanary ? 'fluxer-canary' : 'fluxer',
++			entry: {
++				Name: productName,
++				Comment: 'Instant messaging and VoIP application',
++				Categories: 'Network;InstantMessaging;',
++				StartupWMClass: isCanary ? 'fluxer-canary' : 'fluxer',
++			},
+ 		},
+ 	},
+ 
\ No newline at end of file
diff --git a/pkgs/by-name/fl/fluxer-desktop/package.nix b/pkgs/by-name/fl/fluxer-desktop/package.nix
new file mode 100644
index 000000000000..d5f852397ca7
--- /dev/null
+++ b/pkgs/by-name/fl/fluxer-desktop/package.nix
@@ -0,0 +1,151 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  nodejs,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_10,
+  electron_40,
+  python3,
+  autoPatchelfHook,
+  cctools,
+  libx11,
+  libxrandr,
+  libxtst,
+  libxt,
+}:
+
+let
+  pnpm = pnpm_10;
+  electron = electron_40;
+  distSuffix = lib.optionalString stdenv.hostPlatform.isAarch64 "-arm64";
+  # must match between Electron metadata name, desktop file and icons
+  appId = "app.fluxer.Fluxer";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fluxer-desktop";
+  version = "0.0.8-unstable-2026-04-09";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fluxerapp";
+    repo = "fluxer";
+    rootDir = "fluxer_desktop";
+    # There are no tagged releases yet, and the version info must be read from the <release> element in
+    # fluxer_desktop/packaging/linux/app.fluxer.Fluxer.metainfo.xml
+    rev = "ee1f27fe1a372b5291aead8042944afd706bf5db";
+    hash = "sha256-Wel9lIlcczQqi0MpxvJO95qowTU7WiiD9gkZwEeM8K0=";
+  };
+
+  patches = [
+    # The config seems to target an older version of electron-builder than
+    # listed in its dependencies.
+    # See this issue for the incompatibility the patch addresses:
+    # https://github.com/electron-userland/electron-builder/issues/9214
+    ./electron-builder-config.patch
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 3;
+    hash = "sha256-Rh84JplYrd9k4fslofQli4fRNKmFhosftUfYXKBKU4g=";
+  };
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    nodejs
+    pnpmConfigHook
+    pnpm
+    python3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    cctools
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    # required by uiohook-napi
+    (lib.getLib stdenv.cc.cc) # libgcc_s.so.1, libstdc++.so.6
+    libx11
+    libxrandr
+    libxtst
+    libxt
+  ];
+
+  env.NODE_ENV = "production";
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+
+    # Needs to be writable
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
+
+    export npm_config_nodedir=${electron.headers}
+    pnpm exec electron-builder \
+      --config electron-builder.config.cjs \
+      --dir \
+      -c.electronDist=electron-dist \
+      -c.electronVersion=${electron.version} \
+      -c.extraMetadata.name=${appId} \
+      -c.extraMetadata.version=${finalAttrs.version} \
+      -c.mac.identity=null
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p $out/share/{applications,metainfo,${appId}}
+    mkdir -p $out/bin
+
+    cp -r ./dist-electron/linux${distSuffix}-unpacked/resources/* $out/share/${appId}
+
+    makeWrapper ${lib.getExe electron} $out/bin/fluxer-desktop \
+      --add-flags "$out/share/${appId}/app.asar"
+
+    substitute {packaging/linux,$out/share/applications}/${appId}.desktop \
+      --replace-fail "Exec=${appId}" "Exec=$out/bin/fluxer-desktop"
+
+    install -Dm444 packaging/linux/${appId}.metainfo.xml $out/share/metainfo/
+
+    mkdir -p $out/share/icons/hicolor/scalable/apps
+    install -Dm444 packaging/linux/${appId}.svg $out/share/icons/hicolor/scalable/apps/
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/{bin,Applications}
+    mv dist-electron/mac${distSuffix}/Fluxer.app $out/Applications/
+
+    # Allow launching the app through a shell (e.g., with `nix run`)
+    cat << EOF > "$out/bin/fluxer-desktop"
+    #!${stdenv.shell}
+    open -na "$out/Applications/Fluxer.app" --args "\$@"
+    EOF
+    chmod +x "$out/bin/fluxer-desktop"
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Free and open source instant messaging and VoIP platform built for friends, groups, and communities";
+    homepage = "https://fluxer.app/";
+    mainProgram = "fluxer-desktop";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [
+      niklaskorz
+    ];
+  };
+})
