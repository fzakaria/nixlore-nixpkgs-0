From: "Dmitry Skibitsky" <dmitryskibitsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifast: rename from fastpotify, 0.7.1 -> 0.8.0
Date: Tue, 15 Sep 2026 07:58:17 +0000
Message-ID: <563503.patch.66be58ec31c4@nixpkgs.nixlore.dev>
In-Reply-To: <563503@nixpkgs.nixlore.dev>
References: <563503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563503/commits/66be58ec31c4a545dee4dc25fa1312551a19e565
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream renamed the project (and its GitHub repository) from
fastpotify to Spotifast as of the v0.8.0 release, with a new homepage
at https://spotifast.rocks.

https://github.com/crmne/spotifast/releases/tag/v0.8.0

The 0.8.0 build ships two binaries: `spotifast` (the new main
entrypoint) and `fastpotify` (kept for script/updater compatibility),
so both are wrapped and installed. Also add `dbus` as a
nativeCheckInput, since the 0.8.0 test suite needs `dbus-run-session`.

Add a fastpotify -> spotifast alias for users of the old attribute
name.

Assisted-by: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/fa/fastpotify/package.nix |  98 -----------------------
 pkgs/by-name/sp/spotifast/package.nix  | 104 +++++++++++++++++++++++++
 pkgs/top-level/aliases.nix             |   1 +
 3 files changed, 105 insertions(+), 98 deletions(-)
 delete mode 100644 pkgs/by-name/fa/fastpotify/package.nix
 create mode 100644 pkgs/by-name/sp/spotifast/package.nix

diff --git a/pkgs/by-name/fa/fastpotify/package.nix b/pkgs/by-name/fa/fastpotify/package.nix
deleted file mode 100644
index 1e3335029fb6..000000000000
--- a/pkgs/by-name/fa/fastpotify/package.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  makeWrapper,
-  writeShellScript,
-  alsa-lib,
-  libpulseaudio,
-  libGL,
-  libx11,
-  libxkbcommon,
-  wayland,
-  libxcursor,
-  libxi,
-  libxrandr,
-  apple-sdk_15,
-}:
-
-let
-  # projectm-sys expects CMake to install into lib/, while CMake defaults to
-  # lib64/ on NixOS. Wrap cmake to force it, matching upstream's flake.nix.
-  cmakeWithLibdir = writeShellScript "cmake-fastpotify" ''
-    if [[ "$1" == "--build" ]]; then
-      exec ${cmake}/bin/cmake "$@"
-    else
-      exec ${cmake}/bin/cmake "$@" -DCMAKE_INSTALL_LIBDIR=lib
-    fi
-  '';
-in
-rustPlatform.buildRustPackage rec {
-  pname = "fastpotify";
-  version = "0.7.1";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "crmne";
-    repo = "fastpotify";
-    tag = "v${version}";
-    hash = "sha256-RZEM1b7oj0dAIXKf+B4z5g8RaO9lArMk04/h++roGME=";
-  };
-
-  cargoHash = "sha256-DrwPRPGr2QBXpTKJmCSHLnOJAymwuN7SKKqEYlNTQHc=";
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    rustPlatform.bindgenHook
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ];
-
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-      libpulseaudio
-      libGL
-      libx11
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
-
-  env.CMAKE = "${cmakeWithLibdir}";
-
-  # The GUI dlopens its Wayland, X11 and GL libraries at run time.
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    wrapProgram $out/bin/fastpotify \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          libxkbcommon
-          wayland
-          libGL
-          libx11
-          libxcursor
-          libxi
-          libxrandr
-        ]
-      }
-  '';
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm644 packaging/applications/fastpotify.desktop \
-      $out/share/applications/fastpotify.desktop
-    install -Dm644 packaging/icons/fastpotify.svg \
-      $out/share/icons/hicolor/scalable/apps/fastpotify.svg
-  '';
-
-  meta = {
-    description = "Fast native Spotify client with local playback and Spotify Connect";
-    homepage = "https://fastpotify.rocks";
-    changelog = "https://github.com/crmne/fastpotify/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ DmitrySkibitsky ];
-    mainProgram = "fastpotify";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-}
diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
new file mode 100644
index 000000000000..f959dc1ff009
--- /dev/null
+++ b/pkgs/by-name/sp/spotifast/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  makeWrapper,
+  writeShellScript,
+  dbus,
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
+  cmakeWithLibdir = writeShellScript "cmake-spotifast" ''
+    if [[ "$1" == "--build" ]]; then
+      exec ${cmake}/bin/cmake "$@"
+    else
+      exec ${cmake}/bin/cmake "$@" -DCMAKE_INSTALL_LIBDIR=lib
+    fi
+  '';
+in
+rustPlatform.buildRustPackage rec {
+  pname = "spotifast";
+  version = "0.8.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "crmne";
+    repo = "spotifast";
+    tag = "v${version}";
+    hash = "sha256-cX9DXG4u7mBSl6sO768A1vJ9kHZZc12+STzRU0KuWh0=";
+  };
+
+  cargoHash = "sha256-A17V9f8cueyYaX/aIPMTTYERGSxNbSJrd0bpwDZXUyI=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    rustPlatform.bindgenHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ];
+
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [ dbus ];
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
+  # Both the spotifast binary and the fastpotify compatibility binary need it.
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    for bin in spotifast fastpotify; do
+      wrapProgram $out/bin/$bin \
+        --prefix LD_LIBRARY_PATH : ${
+          lib.makeLibraryPath [
+            libxkbcommon
+            wayland
+            libGL
+            libx11
+            libxcursor
+            libxi
+            libxrandr
+          ]
+        }
+    done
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
+    homepage = "https://spotifast.rocks";
+    changelog = "https://github.com/crmne/spotifast/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ DmitrySkibitsky ];
+    mainProgram = "spotifast";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c39b4686070a..5bfb2491fa25 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -817,6 +817,7 @@ mapAliases {
   fastfetchMinimal = warnAlias "'fastfetchMinimal' has been renamed to 'fastfetch-unwrapped'" fastfetch-unwrapped; # Added 2026-05-18
   fastJson = warnAlias "'fastJson' has been renamed to 'libfastjson'" libfastjson; # Added 2026-02-08
   fastnlo_toolkit = throw "'fastnlo_toolkit' has been renamed to/replaced by 'fastnlo-toolkit'"; # Converted to throw 2025-10-27
+  fastpotify = warnAlias "'fastpotify' has been renamed to 'spotifast'" spotifast; # Added 2026-09-15
   faust2alsa = throw "'faust2alsa' has been removed as it depends on GTK2, which is deprecated."; # Added 2026-08-08
   faustPhysicalModeling = warnAlias "'faustPhysicalModeling' has been renamed to 'faust-physicalmodeling'" faust-physicalmodeling; # Added 2026-02-08
   faustStk = throw "'faustStk' has been renamed to/replaced by 'faustPhysicalModeling'"; # Converted to throw 2025-10-27
