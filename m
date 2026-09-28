From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voyager: init at 2.49.1
Date: Mon, 28 Sep 2026 08:43:48 +0000
Message-ID: <567780.patch.ea482a22a5a4@nixpkgs.nixlore.dev>
In-Reply-To: <567780@nixpkgs.nixlore.dev>
References: <567780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567780/commits/ea482a22a5a44b3a32b8a7e5d459aa419d555235
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5.5
---
 pkgs/by-name/vo/voyager/package.nix | 97 +++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/vo/voyager/package.nix

diff --git a/pkgs/by-name/vo/voyager/package.nix b/pkgs/by-name/vo/voyager/package.nix
new file mode 100644
index 000000000000..2aabe280d2ab
--- /dev/null
+++ b/pkgs/by-name/vo/voyager/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_11,
+  nodejs,
+  cargo-tauri,
+  pkg-config,
+  wrapGAppsHook3,
+  glib-networking,
+  gst_all_1,
+  libsoup_3,
+  openssl,
+  webkitgtk_4_1,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "voyager";
+  version = "2.49.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "aeharding";
+    repo = "voyager";
+    tag = finalAttrs.version;
+    hash = "sha256-rQ21TknLAyv/v20908Y0SfD2bndM4AcOGh6hUvhWr18=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_11;
+    fetcherVersion = 4;
+    hash = "sha256-taiuCg8CWJT8/9ZI+1BQUdwXZWo54mJb/fIEMqdkF+I=";
+  };
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+  cargoHash = "sha256-MbCYMU2XyzCKSBXjGUZ3Qnp+nH/7hKDFA4GUO05xzLM=";
+
+  # What scripts/disable_in_app_purchases.sh does, minus the `pnpm uninstall`
+  # that needs network. With the stub gone, the script skips itself.
+  postPatch = ''
+    rm -r src/features/tips/inAppPurchase
+    mv src/features/tips/inAppPurchase__stub src/features/tips/inAppPurchase
+  '';
+
+  env = {
+    BUILD_FOSS_ONLY = "true";
+    APP_VERSION = finalAttrs.version;
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm_11
+    cargo-tauri.hook
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  # webkitgtk's media player aborts the web process without appsink
+  # (plugins-base) and autoaudiosink (plugins-good).
+  buildInputs = [
+    glib-networking
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    libsoup_3
+    openssl
+    webkitgtk_4_1
+  ];
+
+  # The flatpak's desktop file and icons, so they match the metainfo's app id
+  postInstall = ''
+    rm -r $out/share/applications $out/share/icons
+    install -Dm644 -t $out/share/applications flatpak/app.vger.voyager.desktop
+    install -Dm644 -t $out/share/metainfo flatpak/app.vger.voyager.metainfo.xml
+    for size in 32 64 128; do
+      install -Dm644 src-tauri/icons/''${size}x''${size}.png $out/share/icons/hicolor/''${size}x''${size}/apps/app.vger.voyager.png
+    done
+    install -Dm644 src-tauri/icons/128x128@2x.png $out/share/icons/hicolor/256x256/apps/app.vger.voyager.png
+    install -Dm644 src-tauri/icons/icon.png $out/share/icons/hicolor/512x512/apps/app.vger.voyager.png
+  '';
+
+  meta = {
+    description = "Mobile-first Lemmy and PieFed client";
+    homepage = "https://github.com/aeharding/voyager";
+    changelog = "https://github.com/aeharding/voyager/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "voyager";
+    maintainers = with lib.maintainers; [ marcusramberg ];
+    platforms = lib.platforms.linux;
+  };
+})
