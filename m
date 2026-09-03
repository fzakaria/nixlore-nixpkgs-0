From: "Dmitry Skibitsky" <dmitryskibitsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fastpotify: init at 0.7.1
Date: Thu, 03 Sep 2026 20:50:08 +0000
Message-ID: <559639.patch.584080e2305a@nixpkgs.nixlore.dev>
In-Reply-To: <559639@nixpkgs.nixlore.dev>
References: <559639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559639/commits/584080e2305af8ae8d3e93d65b6ea93289ae30c9
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastpotify/package.nix | 98 ++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/fa/fastpotify/package.nix

diff --git a/pkgs/by-name/fa/fastpotify/package.nix b/pkgs/by-name/fa/fastpotify/package.nix
new file mode 100644
index 000000000000..1e3335029fb6
--- /dev/null
+++ b/pkgs/by-name/fa/fastpotify/package.nix
@@ -0,0 +1,98 @@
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
+  apple-sdk_15,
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
+  version = "0.7.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "crmne";
+    repo = "fastpotify";
+    tag = "v${version}";
+    hash = "sha256-RZEM1b7oj0dAIXKf+B4z5g8RaO9lArMk04/h++roGME=";
+  };
+
+  cargoHash = "sha256-DrwPRPGr2QBXpTKJmCSHLnOJAymwuN7SKKqEYlNTQHc=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    rustPlatform.bindgenHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ];
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      libpulseaudio
+      libGL
+      libx11
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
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
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
