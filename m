From: "Tsiry Sandratraina" <tsiry.sndr@rocksky.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] music-player-desktop: init at 0.4.2
Date: Mon, 14 Sep 2026 20:01:29 +0000
Message-ID: <563316.patch.32f1080b54ca@nixpkgs.nixlore.dev>
In-Reply-To: <563316@nixpkgs.nixlore.dev>
References: <563316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563316/commits/32f1080b54ca5e88c290c8da1ab4ce9580db1276
X-GitHub-Login: tsirysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mu/music-player-desktop/package.nix       | 93 +++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/mu/music-player-desktop/package.nix

diff --git a/pkgs/by-name/mu/music-player-desktop/package.nix b/pkgs/by-name/mu/music-player-desktop/package.nix
new file mode 100644
index 000000000000..9f96f15cc3f4
--- /dev/null
+++ b/pkgs/by-name/mu/music-player-desktop/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  protobuf,
+  makeWrapper,
+  openssl,
+  zstd,
+  alsa-lib,
+  freetype,
+  fontconfig,
+  wayland,
+  libxkbcommon,
+  libGL,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+}:
+
+let
+  runtimeLibs = [
+    wayland
+    libxkbcommon
+    libGL
+    fontconfig
+    libx11
+    libxcursor
+    libxi
+    libxrandr
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "music-player-desktop";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "tsirysndr";
+    repo = "music-player";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZcLDw9+bH3Iu3zdIyFdlIeAQfsnySDnfeJoHr2yViuA=";
+  };
+
+  cargoHash = "sha256-W5VWyXDleZYm+w0yDRTHfRuZjvA2gsXn1eE0UQYg77A=";
+
+  cargoBuildFlags = [
+    "--package"
+    "music-player-desktop"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+    makeWrapper
+  ];
+
+  buildInputs = [
+    openssl
+    zstd
+    alsa-lib
+    freetype
+  ]
+  ++ runtimeLibs;
+
+  env.ZSTD_SYS_USE_PKG_CONFIG = true;
+
+  doCheck = false;
+
+  postInstall = ''
+    install -Dm644 dist/music-player.desktop \
+      $out/share/applications/music-player.desktop
+    install -Dm644 desktop/assets/icon.svg \
+      $out/share/icons/hicolor/scalable/apps/music-player.svg
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/music-player-desktop \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibs}
+  '';
+
+  meta = {
+    description = "Desktop client (Slint) for the music-player daemon";
+    homepage = "https://github.com/tsirysndr/music-player";
+    changelog = "https://github.com/tsirysndr/music-player/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tsirysndr ];
+    mainProgram = "music-player-desktop";
+    platforms = lib.platforms.linux;
+  };
+})
