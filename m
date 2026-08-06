From: "idkdontaskm3" <idkdontaskm3@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mediaharbor: init at 2.1.0
Date: Thu, 06 Aug 2026 23:43:50 +0000
Message-ID: <550041.patch.332fb9faf98e@nixpkgs.nixlore.dev>
In-Reply-To: <550041@nixpkgs.nixlore.dev>
References: <550041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550041/commits/332fb9faf98e143410bf0503233eb77b4f4c544a
X-GitHub-Login: idkdontaskm3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediaharbor/package.nix | 107 ++++++++++++++++++++++++
 1 file changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/me/mediaharbor/package.nix

diff --git a/pkgs/by-name/me/mediaharbor/package.nix b/pkgs/by-name/me/mediaharbor/package.nix
new file mode 100644
index 000000000000..f4fce6ba9be8
--- /dev/null
+++ b/pkgs/by-name/me/mediaharbor/package.nix
@@ -0,0 +1,107 @@
+{
+  atk,
+  cairo,
+  cargo-tauri,
+  dbus,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  ffmpeg,
+  gdk-pixbuf,
+  glib,
+  gst_all_1,
+  gtk3,
+  harfbuzz,
+  lib,
+  libgit2,
+  libsoup_3,
+  nodejs,
+  npmHooks,
+  openssl,
+  pango,
+  pkg-config,
+  rustPlatform,
+  typescript,
+  webkitgtk_4_1,
+  wrapGAppsHook4,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mediaharbor";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "MediaHarbor";
+    repo = "mediaharbor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XGND7sT099xg9lObtYiv4MTLsgZxoiUC1r9V7crxrt8=";
+  };
+
+  __structuredAttrs = true;
+  env.LIBGIT2_NO_VENDOR = true;
+
+  cargoHash = "sha256-GoyY4dSeDO3ue0c/5QdRGFFHegJID4DWGGbcuCAZeOc=";
+
+  cargoBuildFlags = [
+    "-p"
+    "mediaharbor"
+  ];
+
+  npmRebuildFlags = [ "--ignore-scripts" ];
+
+  npmDeps = fetchNpmDeps {
+    src = finalAttrs.src;
+    hash = "sha256-66Z42cZQ/bW5Dn0Wfz6MWbIgrI9NF3XsNj4j5KhIzBY=";
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+    typescript
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    atk
+    cairo
+    dbus
+    ffmpeg
+    gdk-pixbuf
+    glib
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gtk3
+    harfbuzz
+    libgit2
+    libsoup_3
+    nodejs
+    openssl
+    pango
+    webkitgtk_4_1
+    zlib
+  ];
+
+  preBuild = ''
+    npm run build:react
+  '';
+
+  dontUseCargoInstall = true;
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share
+    install -Dm755 target/x86_64-unknown-linux-gnu/release/mediaharbor $out/bin/
+    cp -r target/x86_64-unknown-linux-gnu/release/bundle/deb/MediaHarbor_*/data/usr/share/* $out/share/ || true
+  '';
+
+  meta = {
+    description = "Cross-platform Media Ripping and Browsing GUI";
+    homepage = "https://mediaharbor.org/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ idkdontaskm3 ];
+    mainProgram = "mediaharbor";
+  };
+})
