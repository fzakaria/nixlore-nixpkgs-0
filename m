From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waveterm: init at 0.14.5
Date: Tue, 27 Oct 2026 13:42:55 +0000
Message-ID: <579656.patch.fc9d4a297ef9@nixpkgs.nixlore.dev>
In-Reply-To: <579656@nixpkgs.nixlore.dev>
References: <579656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579656/commits/fc9d4a297ef915327b6cbc0ac0c283aabee26b46
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waveterm/package.nix | 166 +++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix           |   1 -
 2 files changed, 166 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/wa/waveterm/package.nix

diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
new file mode 100644
index 000000000000..4ec8c4383064
--- /dev/null
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -0,0 +1,166 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildGoModule,
+  buildNpmPackage,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  electron,
+  pkg-config,
+  nix-update-script,
+}:
+
+let
+  pname = "waveterm";
+  version = "0.14.5";
+
+  src = fetchFromGitHub {
+    owner = "wavetermdev";
+    repo = "waveterm";
+    rev = "v${version}";
+    hash = "sha256-SUcvIpM+++qfyAlwUPSGVz2OUJXPe0bsefcjUKYUF/g=";
+  };
+
+  archSuffix =
+    {
+      x86_64 = "x64";
+      aarch64 = "arm64";
+    }
+    .${stdenv.hostPlatform.parsed.cpu.name};
+
+  wavesrv = buildGoModule {
+    pname = "${pname}-srv";
+    inherit version src;
+
+    vendorHash = "sha256-EyDS/AB56+yE54XhwnQhalNPZwMM/Hp2kWQN824yq0k=";
+
+    subPackages = [
+      "cmd/server"
+      "cmd/wsh"
+    ];
+
+    tags = [
+      "osusergo"
+      "sqlite_omit_load_extension"
+    ];
+
+    ldflags = [
+      "-s"
+      "-w"
+      "-X main.WaveVersion=${version}"
+      "-X main.BuildTime=197001010000"
+    ];
+
+    postInstall = ''
+      mv $out/bin/server $out/bin/wavesrv.${archSuffix}
+      ln -s $out/bin/wavesrv.${archSuffix} $out/bin/wavesrv
+
+      mv $out/bin/wsh $out/bin/wsh-${version}-linux.${archSuffix}
+      ln -s $out/bin/wsh-${version}-linux.${archSuffix} $out/bin/wsh
+    '';
+
+    nativeBuildInputs = [ pkg-config ];
+  };
+
+in
+buildNpmPackage {
+  inherit pname version src;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  npmDepsHash = "sha256-YkRfTZwjIet6CWTtqG8X9LjoCOjHO+L2uHHtBlr7tao=";
+
+  npmFlags = [ "--ignore-scripts" ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  postPatch = ''
+    substituteInPlace emain/emain-platform.ts \
+      --replace-fail 'const isDev = !app.isPackaged;' 'const isDev = false;' \
+      --replace-fail 'return process.resourcesPath;' 'return getElectronAppBasePath();'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    if [ -d schema ]; then
+      mkdir -p dist/schema
+      cp -r schema/* dist/schema/
+    fi
+
+    npm run build:prod
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/waveterm $out/bin
+
+    # Copy frontend build output and metadata
+    cp -r dist $out/share/waveterm/dist
+    cp package.json $out/share/waveterm/package.json
+
+    # Link Go backend binaries into dist/bin
+    mkdir -p $out/share/waveterm/dist/bin
+    cp -rs ${wavesrv}/bin/* $out/share/waveterm/dist/bin/
+
+    # Expose wsh CLI tool in PATH
+    ln -s ${wavesrv}/bin/wsh $out/bin/wsh
+
+    # Wrap system electron
+    makeWrapper ${electron}/bin/electron $out/bin/waveterm \
+      --add-flags "$out/share/waveterm" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+
+    # Icons
+    for size in 16 32 48 64 128 256 512; do
+      install -Dm644 build/icons/''${size}x''${size}.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/waveterm.png
+    done
+    install -Dm644 build/icons/512x512.png $out/share/pixmaps/waveterm.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "waveterm";
+      exec = "waveterm %U";
+      icon = "waveterm";
+      desktopName = "Wave";
+      genericName = "Terminal Emulator";
+      comment = "Open-Source AI-Native Terminal Built for Seamless Workflows";
+      startupWMClass = "Wave";
+      categories = [
+        "Development"
+        "System"
+        "TerminalEmulator"
+      ];
+    })
+  ];
+
+  passthru = {
+    inherit wavesrv;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Open-Source AI-Native Terminal Built for Seamless Workflows";
+    homepage = "https://www.waveterm.dev";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aliheidary1381 ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "waveterm";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1622fb6863a6..3f83a9168b72 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2846,7 +2846,6 @@ mapAliases {
   wasm-strip = throw "'wasm-strip' has been removed due to upstream deprecation. Use 'wabt' instead."; # Added 2025-11-06
   wasynth = throw "'wasynth' has been removed as it was discontinued upstream."; # Added 2026-09-04
   wavebox = throw "'wavebox' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-06-24
-  waveterm = throw "'waveterm' has been removed due to EOL Electron and lack of maintainers in nixpkgs"; # Added 2026-09-17
   wavm = throw "wavm has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   wayv = throw "'wayv' has been removed as it is broken and unmaintained upstream"; # Added 2026-05-05
   wayvr-dashboard = throw "'wayvr-dashboard' and 'wlx-overlay-s' have been merged into a single application. Please switch to 'wayvr'"; # Added 2026-01-09
