From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] snapcast: migrate to by-name
Date: Sun, 31 May 2026 13:58:53 +0000
Message-ID: <526371.patch.500de9e89c4f@nixpkgs.nixlore.dev>
In-Reply-To: <526371@nixpkgs.nixlore.dev>
References: <526371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526371/commits/500de9e89c4fa9ed2bbebef76afc0635cd90d553
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit dc3e5a21f8123be69be5ce8cee480abbfd0906fa)
---
 pkgs/applications/audio/snapcast/default.nix | 87 -------------------
 pkgs/by-name/sn/snapcast/package.nix         | 88 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 -
 3 files changed, 88 insertions(+), 91 deletions(-)
 delete mode 100644 pkgs/applications/audio/snapcast/default.nix
 create mode 100644 pkgs/by-name/sn/snapcast/package.nix

diff --git a/pkgs/applications/audio/snapcast/default.nix b/pkgs/applications/audio/snapcast/default.nix
deleted file mode 100644
index 2f13d996edb1..000000000000
--- a/pkgs/applications/audio/snapcast/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  alsa-lib,
-  asio,
-  avahi,
-  boost,
-  expat,
-  flac,
-  libogg,
-  libvorbis,
-  libopus,
-  soxr,
-  aixlog,
-  popl,
-  pulseaudioSupport ? false,
-  pipewireSupport ? stdenv.hostPlatform.isLinux,
-  libpulseaudio,
-  pipewire,
-  nixosTests,
-  openssl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "snapcast";
-  version = "0.35.0";
-
-  src = fetchFromGitHub {
-    owner = "badaix";
-    repo = "snapcast";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-kUw4yQpCxgjP4hH2Lpxc7l+ufhYSKs7xL80aJuPrqOo=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  # snapcast also supports building against tremor but as we have libogg, that's
-  # not needed
-  buildInputs = [
-    boost
-    asio
-    avahi
-    expat
-    flac
-    libogg
-    libvorbis
-    libopus
-    aixlog
-    popl
-    soxr
-    openssl
-  ]
-  ++ lib.optional pulseaudioSupport libpulseaudio
-  ++ lib.optional pipewireSupport pipewire
-  ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib;
-
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    TARGET = "MACOS";
-  };
-
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_WITH_PULSE" pulseaudioSupport)
-    (lib.cmakeBool "BUILD_WITH_PIPEWIRE" pipewireSupport)
-  ];
-
-  # Upstream systemd unit files are pretty awful, so we provide our own in a
-  # NixOS module. It might make sense to get that upstreamed...
-  postInstall = ''
-    install -d $out/share/doc/snapcast
-    cp -r ../doc/* ../*.md $out/share/doc/snapcast
-  '';
-
-  passthru.tests.snapcast = nixosTests.snapcast;
-
-  meta = {
-    description = "Synchronous multi-room audio player";
-    homepage = "https://github.com/badaix/snapcast";
-    maintainers = with lib.maintainers; [ fpletz ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    license = lib.licenses.gpl3Plus;
-  };
-})
diff --git a/pkgs/by-name/sn/snapcast/package.nix b/pkgs/by-name/sn/snapcast/package.nix
new file mode 100644
index 000000000000..e9316533edd8
--- /dev/null
+++ b/pkgs/by-name/sn/snapcast/package.nix
@@ -0,0 +1,88 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  alsa-lib,
+  asio,
+  avahi,
+  boost,
+  expat,
+  flac,
+  libogg,
+  libvorbis,
+  libopus,
+  soxr,
+  aixlog,
+  popl,
+  config,
+  pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  pipewireSupport ? stdenv.hostPlatform.isLinux,
+  libpulseaudio,
+  pipewire,
+  nixosTests,
+  openssl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "snapcast";
+  version = "0.35.0";
+
+  src = fetchFromGitHub {
+    owner = "badaix";
+    repo = "snapcast";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-kUw4yQpCxgjP4hH2Lpxc7l+ufhYSKs7xL80aJuPrqOo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  # snapcast also supports building against tremor but as we have libogg, that's
+  # not needed
+  buildInputs = [
+    boost
+    asio
+    avahi
+    expat
+    flac
+    libogg
+    libvorbis
+    libopus
+    aixlog
+    popl
+    soxr
+    openssl
+  ]
+  ++ lib.optional pulseaudioSupport libpulseaudio
+  ++ lib.optional pipewireSupport pipewire
+  ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib;
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    TARGET = "MACOS";
+  };
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_WITH_PULSE" pulseaudioSupport)
+    (lib.cmakeBool "BUILD_WITH_PIPEWIRE" pipewireSupport)
+  ];
+
+  # Upstream systemd unit files are pretty awful, so we provide our own in a
+  # NixOS module. It might make sense to get that upstreamed...
+  postInstall = ''
+    install -d $out/share/doc/snapcast
+    cp -r ../doc/* ../*.md $out/share/doc/snapcast
+  '';
+
+  passthru.tests.snapcast = nixosTests.snapcast;
+
+  meta = {
+    description = "Synchronous multi-room audio player";
+    homepage = "https://github.com/badaix/snapcast";
+    maintainers = with lib.maintainers; [ fpletz ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    license = lib.licenses.gpl3Plus;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ef6a63dac23..09c85aeb5a19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3149,10 +3149,6 @@ with pkgs;
 
   # aka., pgp-tools
 
-  snapcast = callPackage ../applications/audio/snapcast {
-    pulseaudioSupport = config.pulseaudio or stdenv.hostPlatform.isLinux;
-  };
-
   specup = haskellPackages.specup.bin;
 
   spglib = callPackage ../development/libraries/spglib {
