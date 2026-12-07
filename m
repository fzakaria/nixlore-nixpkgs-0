From: "FireBall82" <romennegrik82@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ytm-rs: init at 0-unstable-2026-12-07
Date: Mon, 07 Dec 2026 17:05:10 +0000
Message-ID: <598827.patch.e9821170348a@nixpkgs.nixlore.dev>
In-Reply-To: <598827@nixpkgs.nixlore.dev>
References: <598827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598827/commits/e9821170348a3d71260a236b8b76898965ccf719
X-GitHub-Login: FireBall82
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytm-rs/package.nix | 74 ++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/yt/ytm-rs/package.nix

diff --git a/pkgs/by-name/yt/ytm-rs/package.nix b/pkgs/by-name/yt/ytm-rs/package.nix
new file mode 100644
index 000000000000..1c3d5411a5d5
--- /dev/null
+++ b/pkgs/by-name/yt/ytm-rs/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  wrapGAppsHook3,
+  openssl,
+  alsa-lib,
+  glib,
+  gtk3,
+  webkitgtk_4_1,
+  libsoup_3,
+  dbus,
+  yt-dlp,
+  ffmpeg,
+  glib-networking,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ytm-rs";
+  version = "0.1.0-unstable";
+
+  src = fetchFromGitHub {
+    owner = "grapedjuice";
+    repo = "ytm-rs";
+    rev = "f47e4a1d5ee70cdfa5e91bb404c1620e144046ff";
+    hash = "sha256-xjryWr6I3Gxy7ysEt5n7zUMVSsnVoOHP8L9WMhLnyBo=";
+  };
+
+  cargoHash = "sha256-gMI5DzBuePhrn2qId4BjTP6ZszMNn4XvFGHnTfrWm2I=";
+
+  __structuredAttrs = true;
+  OPENSSL_NO_VENDOR = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    openssl
+    glib-networking
+    glib
+    gtk3
+    webkitgtk_4_1
+    libsoup_3
+    dbus
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/ytm-rs \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          yt-dlp
+          ffmpeg
+        ]
+      }
+  '';
+
+  meta = {
+    description = "YouTube Music client written in Rust";
+    homepage = "https://github.com/grapedjuice/ytm-rs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ FireBall82 ];
+    mainProgram = "ytm-rs";
+    platforms = lib.platforms.linux;
+  };
+})
