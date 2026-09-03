From: "Dmitry Skibitsky" <dmitryskibitsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastpotify: init at 0.6.0
Date: Thu, 03 Sep 2026 08:21:37 +0000
Message-ID: <559428.patch.d7d1fbec1447@nixpkgs.nixlore.dev>
In-Reply-To: <559428@nixpkgs.nixlore.dev>
References: <559428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559428/commits/d7d1fbec14470ed9133dcd74d94300ef6ac94b0a
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fast native Spotify client with local playback and Spotify Connect,
built with librespot and egui.
---
 maintainers/maintainer-list.nix        |  6 ++
 pkgs/by-name/fa/fastpotify/package.nix | 95 ++++++++++++++++++++++++++
 2 files changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/fa/fastpotify/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ced3d5f80736..feaa089d7580 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7405,6 +7405,12 @@
     githubId = 93157285;
     name = "Dmitrii Stepanidenko";
   };
+  DmitrySkibitsky = {
+    email = "dmitryskibitsky@gmail.com";
+    github = "DmitrySkibitsky";
+    githubId = 20288556;
+    name = "Dmitry Skibitsky";
+  };
   DmitryTsygankov = {
     email = "dmitry.tsygankov@gmail.com";
     github = "DmitryTsygankov";
diff --git a/pkgs/by-name/fa/fastpotify/package.nix b/pkgs/by-name/fa/fastpotify/package.nix
new file mode 100644
index 000000000000..b80209f27199
--- /dev/null
+++ b/pkgs/by-name/fa/fastpotify/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  makeWrapper,
+  writeShellScript,
+  alsa-lib,
+  libpulseaudio,
+  libGL,
+  libx11,
+  libxkbcommon,
+  wayland,
+  libxcursor,
+  libxi,
+  libxrandr,
+}:
+
+let
+  # projectm-sys expects CMake to install into lib/, while CMake defaults to
+  # lib64/ on NixOS. Wrap cmake to force it, matching upstream's flake.nix.
+  cmakeWithLibdir = writeShellScript "cmake-fastpotify" ''
+    if [[ "$1" == "--build" ]]; then
+      exec ${cmake}/bin/cmake "$@"
+    else
+      exec ${cmake}/bin/cmake "$@" -DCMAKE_INSTALL_LIBDIR=lib
+    fi
+  '';
+in
+rustPlatform.buildRustPackage rec {
+  pname = "fastpotify";
+  version = "0.6.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "crmne";
+    repo = "fastpotify";
+    tag = "v${version}";
+    hash = "sha256-N7SSPALIQJpAL4nTf+H+sTHwXu6jby6DRm4oUXTTq0I=";
+  };
+
+  cargoHash = "sha256-wC3tq8xj9tLYmZkvnsoHgYaTAtnwmktL1lAifeK0ui8=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    rustPlatform.bindgenHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    libpulseaudio
+    libGL
+    libx11
+  ];
+
+  env.CMAKE = "${cmakeWithLibdir}";
+
+  # The GUI dlopens its Wayland, X11 and GL libraries at run time.
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/fastpotify \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libxkbcommon
+          wayland
+          libGL
+          libx11
+          libxcursor
+          libxi
+          libxrandr
+        ]
+      }
+  '';
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 packaging/applications/fastpotify.desktop \
+      $out/share/applications/fastpotify.desktop
+    install -Dm644 packaging/icons/fastpotify.svg \
+      $out/share/icons/hicolor/scalable/apps/fastpotify.svg
+  '';
+
+  meta = {
+    description = "Fast native Spotify client with local playback and Spotify Connect";
+    homepage = "https://fastpotify.rocks";
+    changelog = "https://github.com/crmne/fastpotify/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ DmitrySkibitsky ];
+    mainProgram = "fastpotify";
+    platforms = lib.platforms.linux;
+  };
+}
