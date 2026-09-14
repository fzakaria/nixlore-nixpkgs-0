From: "Vidhan Bhatt" <me@vidhan.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifast: rename from fastpotify; 0.7.1 -> 0.10.1
Date: Mon, 14 Sep 2026 23:45:25 +0000
Message-ID: <563375.patch.2f7be34a2190@nixpkgs.nixlore.dev>
In-Reply-To: <563375@nixpkgs.nixlore.dev>
References: <563375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563375/commits/2f7be34a21903a925166d5f1458b9e9c9e53d927
X-GitHub-Login: vidhanio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastpotify/package.nix |  98 -----------------
 pkgs/by-name/sp/spotifast/package.nix  | 145 +++++++++++++++++++++++++
 pkgs/top-level/aliases.nix             |   1 +
 3 files changed, 146 insertions(+), 98 deletions(-)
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
index 000000000000..54285134156c
--- /dev/null
+++ b/pkgs/by-name/sp/spotifast/package.nix
@@ -0,0 +1,145 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  cacert,
+  makeWrapper,
+  icnsify,
+  nix-update-script,
+  dbus,
+  rcodesign,
+  re-plistbuddy,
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
+  runtimeLibraries = [
+    dbus
+    libxkbcommon
+    wayland
+    libGL
+    libx11
+    libxcursor
+    libxi
+    libxrandr
+  ];
+in
+rustPlatform.buildRustPackage rec {
+  pname = "spotifast";
+  version = "0.10.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "crmne";
+    repo = "spotifast";
+    tag = "v${version}";
+    hash = "sha256-rLyzvv7eJSHbzJdwx0iuwk5MHXWHHneGTOkpUQwIGAg=";
+  };
+
+  cargoHash = "sha256-pwid4r8fy3t4g6CsAepkvT9KbExUxml6jj8c71Pv/wc=";
+
+  # projectm-sys only searches lib, while CMake may otherwise install to lib64.
+  postPatch = ''
+    substituteInPlace "$cargoDepsCopy"/source-git-*/projectm-sys-*/build.rs \
+      --replace-fail \
+      '.define("BUILD_SHARED_LIBS", build_shared_libs)' \
+      '.define("CMAKE_INSTALL_LIBDIR", "lib").define("BUILD_SHARED_LIBS", build_shared_libs)'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/updates/macos.rs \
+      --replace-fail \
+      'Command::new("/usr/libexec/PlistBuddy")' \
+      'Command::new("${lib.getExe' re-plistbuddy "PlistBuddy"}")'
+  '';
+
+  # The proxy test needs a valid CA bundle.
+  preCheck = ''
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    rustPlatform.bindgenHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    rcodesign
+    icnsify
+    re-plistbuddy
+  ];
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
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapProgram $out/bin/fastpotify \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibraries}
+      wrapProgram $out/bin/spotifast \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibraries}
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      rcodesign sign "$out/Applications/Spotifast.app"
+    '';
+
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 packaging/applications/spotifast.desktop \
+        $out/share/applications/spotifast.desktop
+      install -Dm644 packaging/icons/spotifast.svg \
+        $out/share/icons/hicolor/scalable/apps/spotifast.svg
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      app="$out/Applications/Spotifast.app/Contents"
+      mkdir -p "$app/MacOS" "$app/Resources"
+      executable=Spotifast
+      identifier=rocks.spotifast.Spotifast
+      cp "$out/bin/spotifast" "$app/MacOS/$executable"
+      icnsify packaging/macos/icon-1024.png -o "$app/Resources/spotifast.icns"
+      substitute packaging/macos/Info.plist "$app/Info.plist" \
+        --replace-fail __VERSION__ "${version}" \
+        --replace-fail __BUILD__ "${lib.head (lib.splitString "-" version)}" \
+        --replace-fail __EXECUTABLE__ "$executable" \
+        --replace-fail __IDENTIFIER__ "$identifier"
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  __darwinAllowLocalNetworking = true;
+  # CoreText's fallback test reads the system font files.
+  __impureHostDeps = lib.optionals stdenv.hostPlatform.isDarwin [
+    "/System/Library/Fonts"
+  ];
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
index 8e7b10b7a257..c81d17d78ffb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -824,6 +824,7 @@ mapAliases {
   fastfetchMinimal = warnAlias "'fastfetchMinimal' has been renamed to 'fastfetch-unwrapped'" fastfetch-unwrapped; # Added 2026-05-18
   fastJson = warnAlias "'fastJson' has been renamed to 'libfastjson'" libfastjson; # Added 2026-02-08
   fastnlo_toolkit = throw "'fastnlo_toolkit' has been renamed to/replaced by 'fastnlo-toolkit'"; # Converted to throw 2025-10-27
+  fastpotify = warnAlias "'fastpotify' has been renamed to 'spotifast'" spotifast; # Added 2026-09-15
   faust2alsa = throw "'faust2alsa' has been removed as it depends on GTK2, which is deprecated."; # Added 2026-08-08
   faustPhysicalModeling = warnAlias "'faustPhysicalModeling' has been renamed to 'faust-physicalmodeling'" faust-physicalmodeling; # Added 2026-02-08
   faustStk = throw "'faustStk' has been renamed to/replaced by 'faustPhysicalModeling'"; # Converted to throw 2025-10-27
