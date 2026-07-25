From: =?utf-8?q?S=C3=A9bastien_Pos=C3=A9?= <sebastien.pose@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mindwtr: init at 1.1.0
Date: Sat, 25 Jul 2026 07:47:29 +0000
Message-ID: <545524.patch.22b4b655a929@nixpkgs.nixlore.dev>
In-Reply-To: <545524@nixpkgs.nixlore.dev>
References: <545524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545524/commits/22b4b655a92927193127c54c52f4c8f8ef242545
X-GitHub-Login: pseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (Anthropic), claude-opus-4.8
---
 pkgs/by-name/mi/mindwtr/package.nix | 141 ++++++++++++++++++++++++++++
 1 file changed, 141 insertions(+)
 create mode 100644 pkgs/by-name/mi/mindwtr/package.nix

diff --git a/pkgs/by-name/mi/mindwtr/package.nix b/pkgs/by-name/mi/mindwtr/package.nix
new file mode 100644
index 000000000000..ed1da7439783
--- /dev/null
+++ b/pkgs/by-name/mi/mindwtr/package.nix
@@ -0,0 +1,141 @@
+{
+  lib,
+  stdenvNoCC,
+  rustPlatform,
+  fetchFromGitHub,
+  cargo-tauri,
+  bun,
+  writableTmpDirAsHomeHook,
+  nodejs,
+  cmake,
+  pkg-config,
+  wrapGAppsHook3,
+  webkitgtk_4_1,
+  gtk3,
+  libsoup_3,
+  glib-networking,
+  librsvg,
+  gdk-pixbuf,
+  libayatana-appindicator,
+  alsa-lib,
+  openssl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (
+  finalAttrs:
+  let
+    # No first-class bun dependency fetcher exists in nixpkgs yet, so use the
+    # established fixed-output derivation pattern: run `bun install` and pin the
+    # resulting node_modules by outputHash. impureEnvVars lets proxy settings
+    # through, like the standard fetchers do.
+    bunDeps = stdenvNoCC.mkDerivation {
+      pname = "${finalAttrs.pname}-bun-deps";
+      inherit (finalAttrs) version src;
+
+      nativeBuildInputs = [
+        bun
+        writableTmpDirAsHomeHook
+      ];
+      dontConfigure = true;
+
+      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+        "GIT_PROXY_COMMAND"
+        "SOCKS_SERVER"
+      ];
+
+      buildPhase = ''
+        runHook preBuild
+
+        export BUN_INSTALL_CACHE_DIR=$TMPDIR/bun-cache
+        bun install --frozen-lockfile --no-progress --ignore-scripts --cpu="*" --os="*"
+
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out
+        cp -r node_modules $out/node_modules
+
+        runHook postInstall
+      '';
+
+      dontFixup = true;
+      outputHashMode = "recursive";
+      outputHash = "sha256-whpXtZC2pIgJzly0txTjtg0QNabgRr+1qEzWZkKv3+U=";
+    };
+  in
+  {
+    pname = "mindwtr";
+    version = "1.1.0";
+
+    src = fetchFromGitHub {
+      owner = "dongdongbh";
+      repo = "Mindwtr";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-nIMMzvjW0+jcw9/VtASxniAJPDF59Cl03XPUEEqWFf8=";
+    };
+
+    __structuredAttrs = true;
+
+    cargoRoot = "apps/desktop/src-tauri";
+    buildAndTestSubdir = "apps/desktop/src-tauri";
+    cargoHash = "sha256-o1VqnlJcSRw8Zp+v45eEx/UlLtxt1treoqUVCwFqVe4=";
+
+    # A transitive crate (tauri-plugin-http -> reqwest) pulls openssl-sys with the
+    # vendored feature; link the store OpenSSL instead of building it from source.
+    env.OPENSSL_NO_VENDOR = "1";
+
+    # cmake is needed by whisper-rs-sys but there is no root CMakeLists.txt.
+    dontUseCmakeConfigure = true;
+
+    nativeBuildInputs = [
+      cargo-tauri.hook
+      bun # beforeBuildCommand runs `bun run build:vite`
+      nodejs # provides `node` for patchShebangs
+      rustPlatform.bindgenHook # libclang for bindgen (whisper-rs-sys)
+      cmake
+      pkg-config
+      wrapGAppsHook3
+    ];
+
+    buildInputs = [
+      webkitgtk_4_1
+      gtk3
+      libsoup_3
+      glib-networking
+      librsvg
+      gdk-pixbuf
+      libayatana-appindicator
+      alsa-lib
+      openssl
+    ];
+
+    preConfigure = ''
+      cp -r ${bunDeps}/node_modules ./node_modules
+      chmod -R u+w ./node_modules
+      patchShebangs node_modules
+    '';
+
+    # libappindicator is dlopen'd at runtime; inject it into the wrapper's path.
+    preFixup = ''
+      gappsWrapperArgs+=(
+        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libayatana-appindicator ]}"
+      )
+    '';
+
+    passthru.updateScript = nix-update-script { };
+
+    meta = {
+      description = "Local-first, privacy-first GTD task manager";
+      homepage = "https://mindwtr.app";
+      changelog = "https://github.com/dongdongbh/Mindwtr/releases/tag/v${finalAttrs.version}";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ pseb ];
+      mainProgram = "mindwtr";
+      platforms = lib.platforms.linux;
+    };
+  }
+)
