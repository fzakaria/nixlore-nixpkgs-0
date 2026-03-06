From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librespot: migrate to by-name
Date: Fri, 06 Mar 2026 16:47:20 +0000
Message-ID: <497265.patch.525d9c75f694@nixpkgs.nixlore.dev>
In-Reply-To: <497265@nixpkgs.nixlore.dev>
References: <497265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497265/commits/525d9c75f6949e6c574dee411d3e1f73466e116b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/librespot/default.nix | 78 ------------------
 pkgs/by-name/li/librespot/package.nix         | 79 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 --
 3 files changed, 79 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/applications/audio/librespot/default.nix
 create mode 100644 pkgs/by-name/li/librespot/package.nix

diff --git a/pkgs/applications/audio/librespot/default.nix b/pkgs/applications/audio/librespot/default.nix
deleted file mode 100644
index 94c51b22b5eb..000000000000
--- a/pkgs/applications/audio/librespot/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  makeWrapper,
-  pkg-config,
-  stdenv,
-  openssl,
-  withALSA ? stdenv.hostPlatform.isLinux,
-  alsa-lib,
-  alsa-plugins,
-  withPortAudio ? false,
-  portaudio,
-  withPulseAudio ? false,
-  libpulseaudio,
-  withRodio ? true,
-  withAvahi ? false,
-  withMDNS ? true,
-  withDNS-SD ? false,
-  avahi-compat,
-  tlsBackend ? "native-tls", # "native-tls" "rustls-tls-native-roots" "rustls-tls-webpki-roots"
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "librespot";
-  version = "0.8.0";
-
-  src = fetchFromGitHub {
-    owner = "librespot-org";
-    repo = "librespot";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-twWndV6z5Cdivz7pfAJzdlIjddEiZPEFnTzipMczmJo=";
-  };
-
-  cargoHash = "sha256-Kf3w6tD/MQaXXegtiCkFbUcYwr4OMw6ipLxNLxJ2NTQ=";
-
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    rustPlatform.bindgenHook
-  ];
-
-  buildInputs = [
-    openssl
-  ]
-  ++ lib.optional withALSA alsa-lib
-  ++ lib.optional withDNS-SD avahi-compat
-  ++ lib.optional withPortAudio portaudio
-  ++ lib.optional withPulseAudio libpulseaudio;
-
-  buildNoDefaultFeatures = true;
-  buildFeatures = [
-    tlsBackend
-  ]
-  ++ lib.optional withRodio "rodio-backend"
-  ++ lib.optional withMDNS "with-libmdns"
-  ++ lib.optional withDNS-SD "with-dns-sd"
-  ++ lib.optional withALSA "alsa-backend"
-  ++ lib.optional withAvahi "with-avahi"
-  ++ lib.optional withPortAudio "portaudio-backend"
-  ++ lib.optional withPulseAudio "pulseaudio-backend";
-
-  postFixup = lib.optionalString withALSA ''
-    wrapProgram "$out/bin/librespot" \
-      --set ALSA_PLUGIN_DIR '${alsa-plugins}/lib/alsa-lib'
-  '';
-
-  meta = {
-    description = "Open Source Spotify client library and playback daemon";
-    mainProgram = "librespot";
-    homepage = "https://github.com/librespot-org/librespot";
-    changelog = "https://github.com/librespot-org/librespot/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ bennofs ];
-  };
-})
diff --git a/pkgs/by-name/li/librespot/package.nix b/pkgs/by-name/li/librespot/package.nix
new file mode 100644
index 000000000000..24dd76fd0f1d
--- /dev/null
+++ b/pkgs/by-name/li/librespot/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  pkg-config,
+  stdenv,
+  openssl,
+  withALSA ? stdenv.hostPlatform.isLinux,
+  alsa-lib,
+  alsa-plugins,
+  withPortAudio ? stdenv.hostPlatform.isDarwin,
+  portaudio,
+  withPulseAudio ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  libpulseaudio,
+  config,
+  withRodio ? true,
+  withAvahi ? false,
+  withMDNS ? true,
+  withDNS-SD ? false,
+  avahi-compat,
+  tlsBackend ? "native-tls", # "native-tls" "rustls-tls-native-roots" "rustls-tls-webpki-roots"
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "librespot";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "librespot-org";
+    repo = "librespot";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-twWndV6z5Cdivz7pfAJzdlIjddEiZPEFnTzipMczmJo=";
+  };
+
+  cargoHash = "sha256-Kf3w6tD/MQaXXegtiCkFbUcYwr4OMw6ipLxNLxJ2NTQ=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optional withALSA alsa-lib
+  ++ lib.optional withDNS-SD avahi-compat
+  ++ lib.optional withPortAudio portaudio
+  ++ lib.optional withPulseAudio libpulseaudio;
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    tlsBackend
+  ]
+  ++ lib.optional withRodio "rodio-backend"
+  ++ lib.optional withMDNS "with-libmdns"
+  ++ lib.optional withDNS-SD "with-dns-sd"
+  ++ lib.optional withALSA "alsa-backend"
+  ++ lib.optional withAvahi "with-avahi"
+  ++ lib.optional withPortAudio "portaudio-backend"
+  ++ lib.optional withPulseAudio "pulseaudio-backend";
+
+  postFixup = lib.optionalString withALSA ''
+    wrapProgram "$out/bin/librespot" \
+      --set ALSA_PLUGIN_DIR '${alsa-plugins}/lib/alsa-lib'
+  '';
+
+  meta = {
+    description = "Open Source Spotify client library and playback daemon";
+    mainProgram = "librespot";
+    homepage = "https://github.com/librespot-org/librespot";
+    changelog = "https://github.com/librespot-org/librespot/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ bennofs ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb5759dcc792..91b3d8ac762a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9676,12 +9676,6 @@ with pkgs;
     }
   );
 
-  librespot = callPackage ../applications/audio/librespot {
-    withALSA = stdenv.hostPlatform.isLinux;
-    withPulseAudio = config.pulseaudio or stdenv.hostPlatform.isLinux;
-    withPortAudio = stdenv.hostPlatform.isDarwin;
-  };
-
   linssid = libsForQt5.callPackage ../applications/networking/linssid { };
 
   deadd-notification-center = haskell.lib.compose.justStaticExecutables (
