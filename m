From: "RXDA" <sxfscool@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bilibili-video-downloader: init at 0.2.1
Date: Tue, 20 Oct 2026 00:55:42 +0000
Message-ID: <576176.patch.4f575beba1f4@nixpkgs.nixlore.dev>
In-Reply-To: <576176@nixpkgs.nixlore.dev>
References: <576176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576176/commits/4f575beba1f4a6266f1d288795be59734a492aec
X-GitHub-Login: rxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bi/bilibili-video-downloader/package.nix  | 93 +++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/bi/bilibili-video-downloader/package.nix

diff --git a/pkgs/by-name/bi/bilibili-video-downloader/package.nix b/pkgs/by-name/bi/bilibili-video-downloader/package.nix
new file mode 100644
index 000000000000..c1150fa9bd90
--- /dev/null
+++ b/pkgs/by-name/bi/bilibili-video-downloader/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  rustPlatform,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  nodejs,
+  pnpm_12,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  wrapGAppsHook4,
+  webkitgtk_4_1,
+  openssl,
+  ffmpeg,
+  cargo-tauri,
+  glib-networking,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bilibili-video-downloader";
+  version = "0.2.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lanyeeee";
+    repo = "bilibili-video-downloader";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VaZQs48K6Oh8mKpDvcbPAy8ud9nl8zytdv6c0OoSQYs=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_12;
+    fetcherVersion = 4;
+    hash = "sha256-U19Fgg009s/4gRmR39MuMGpTZgjzxiCga7khv2ycjlg=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    nodejs
+    pnpm_12
+    pnpmConfigHook
+    cargo-tauri.hook
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    ffmpeg
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    openssl
+    webkitgtk_4_1
+    glib-networking
+  ];
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  preBuild = ''
+    rm -rf src-tauri/ffmpeg
+    mkdir -p src-tauri/ffmpeg
+    ln -s ${ffmpeg}/bin/ffmpeg src-tauri/ffmpeg/com.lanyeeee.bilibili-video-downloader-ffmpeg-${stdenv.hostPlatform.config}
+    pnpm build
+  '';
+
+  cargoHash = "sha256-ICZtSWDWho3UVTMVb4CfAbOSopKXyQEJ/A15BGBLdr0=";
+
+  postInstall = ''
+    install -Dm644 src-tauri/icons/128x128.png $out/share/icons/hicolor/128x128/apps/bilibili-video-downloader.png
+    mkdir -p $out/share/applications
+    cat > $out/share/applications/bilibili-video-downloader.desktop <<EOF
+    [Desktop Entry]
+    Name=Bilibili Video Downloader
+    Exec=bilibili-video-downloader
+    Icon=bilibili-video-downloader
+    Type=Application
+    Terminal=false
+    Categories=Video;
+    EOF
+  '';
+
+  meta = with lib; {
+    description = "Gui tool for downloading Bilibili videos";
+    homepage = "https://github.com/lanyeeee/bilibili-video-downloader";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      rxda
+    ];
+    mainProgram = "bilibili-video-downloader";
+  };
+})
