From: "Cosipa" <cosipa@posteo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Mon, 09 Nov 2026 22:38:31 +0000
Message-ID: <585745.patch.0fb742ee1647@nixpkgs.nixlore.dev>
In-Reply-To: <585745@nixpkgs.nixlore.dev>
References: <585745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585745/commits/0fb742ee16474154a834336d9d35bd36ed454993
X-GitHub-Login: Cosipa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |   5 +
 pkgs/by-name/fi/fido2-manage/libfido2.nix     |  90 +++++++
 pkgs/by-name/fi/fido2-manage/package.nix      | 235 +++++++++---------
 .../fi/fido2-manage/token2-piv-tool.nix       |  53 ++++
 4 files changed, 267 insertions(+), 116 deletions(-)
 create mode 100644 pkgs/by-name/fi/fido2-manage/libfido2.nix
 create mode 100644 pkgs/by-name/fi/fido2-manage/token2-piv-tool.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 125dfd690f99..af69df56b5e2 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -32,6 +32,11 @@
 - `ccl` has been updated from 1.13 to [1.14](https://github.com/Clozure/ccl/releases/tag/v1.14), adding native support for `aarch64-linux` and `aarch64-darwin`.
   The heap image and FASL formats have changed on all platforms; existing FASL files must be recompiled.
 
+- `fido2-manage` has been updated to 0.2.3, replacing the shell/Python implementation with a Rust/Tauri application.
+  The GUI executable is now `token2-key-manager`, replacing `fido2-manage-gui`.
+  The package also provides `token2-piv-tool` for PIV management.
+  See the [upstream release](https://github.com/token2/fido2-manage/releases/tag/0.2.3).
+
 - `pmd` has been updated from 6 to 7. Its command-line interface now uses subcommands: use `pmd check`, `pmd cpd`, `pmd cpd-gui`, `pmd designer`, and `pmd ast-dump` in place of the former standalone commands. The `bgastviewer` and `designerold` tools have been removed. See the [PMD 7 migration guide](https://docs.pmd-code.org/latest/pmd_userdocs_migrating_to_pmd7.html) for other breaking changes.
 
 - `roadrunner` has been updated from 2025.1.15 to 3.0.0, which contains several breaking changes:
diff --git a/pkgs/by-name/fi/fido2-manage/libfido2.nix b/pkgs/by-name/fi/fido2-manage/libfido2.nix
new file mode 100644
index 000000000000..a944791e14f0
--- /dev/null
+++ b/pkgs/by-name/fi/fido2-manage/libfido2.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  pkg-config,
+  hidapi,
+  libcbor,
+  openssl,
+  udev,
+  udevCheckHook,
+  zlib,
+  pcsclite,
+  src,
+}:
+
+# Upstream's CCID transport and JSON extensions target libfido2 1.15.0.
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libfido2-token2";
+  version = "1.15.0";
+
+  # releases on https://developers.yubico.com/libfido2/Releases/ are signed
+  src = fetchurl {
+    url = "https://developers.yubico.com/libfido2/Releases/libfido2-${finalAttrs.version}.tar.gz";
+    hash = "sha256-q6qxMY0h0mLs5Bb7inEy+pN0vaifb6UrhqmKL1cSth4=";
+  };
+
+  patches = [
+    "${src}/libfido2-token2.patch"
+    "${src}/libfido2-json.patch"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    udevCheckHook
+  ];
+
+  buildInputs = [
+    libcbor
+    zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ hidapi ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    udev
+    pcsclite
+  ];
+
+  propagatedBuildInputs = [ openssl ];
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
+  doInstallCheck = true;
+
+  # Required for FreeBSD
+  # https://github.com/freebsd/freebsd-ports/blob/21a6f0f5829384117dfc1ed11ad67954562ef7d6/security/libfido2/Makefile#L37C27-L37C77
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail "-D_POSIX_C_SOURCE=200809L" "-D_POSIX_C_SOURCE=202405L"
+  '';
+
+  cmakeFlags = [
+    "-DUDEV_RULES_DIR=${placeholder "out"}/etc/udev/rules.d"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DUSE_HIDAPI=1"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "-DNFC_LINUX=1"
+    "-DUSE_PCSC=1"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin "-DUSE_PCSC=ON";
+
+  # causes possible redefinition of _FORTIFY_SOURCE?
+  hardeningDisable = [ "fortify3" ];
+
+  meta = {
+    description = ''
+      Provides library functionality for FIDO 2.0, including communication with a device over USB.
+    '';
+    homepage = "https://github.com/Yubico/libfido2";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ prusnak ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
index 8da3bb92d37e..67849ce5b057 100644
--- a/pkgs/by-name/fi/fido2-manage/package.nix
+++ b/pkgs/by-name/fi/fido2-manage/package.nix
@@ -1,138 +1,141 @@
 {
   lib,
   stdenv,
+  rustPlatform,
+  callPackage,
   fetchFromGitHub,
-  unstableGitUpdater,
-  fetchurl,
   pkg-config,
-  cmake,
-  libcbor,
+  wrapGAppsHook3,
+  makeDesktopItem,
+  copyDesktopItems,
   openssl,
-  zlib,
-  gnugrep,
-  gawk,
-  # Linux only
   pcsclite,
   udev,
-  imagemagick,
-  # GUI
-  python3,
-  xterm,
-  makeDesktopItem,
-  copyDesktopItems,
-  # Darwin only
-  libuv,
-  libsolv,
-  libcouchbase,
+  webkitgtk_4_1,
+  nix-update-script,
+  runCommand,
+  jq,
 }:
-let
-  pythonEnv = python3.withPackages (ps: [ ps.tkinter ]);
-in
-stdenv.mkDerivation rec {
-  pname = "fido2-manage";
-  version = "0-unstable-2025-06-06";
+rustPlatform.buildRustPackage (
+  finalAttrs:
+  let
+    libfido2-token2 = callPackage ./libfido2.nix {
+      inherit (finalAttrs) src;
+    };
+    token2-piv-tool = callPackage ./token2-piv-tool.nix {
+      inherit (finalAttrs) src version;
+    };
+  in
+  {
+    pname = "fido2-manage";
+    version = "0.2.3";
 
-  src = fetchFromGitHub {
-    owner = "token2";
-    repo = "fido2-manage";
-    rev = "4fc6a4e0d905dcc2a7bfee70232a0398e9e4b45d";
-    hash = "sha256-olkEUHJ350FIMUlWG37wqSfO2wyYni4CYspwa4lAO5w=";
-  };
+    src = fetchFromGitHub {
+      owner = "token2";
+      repo = "fido2-manage";
+      tag = finalAttrs.version;
+      hash = "sha256-WZM4i5+kVi7INAeXbt3uHhsjVi0Kxqxdy1al1kemM8w=";
+    };
 
-  passthru.updateScript = unstableGitUpdater { };
+    cargoRoot = "token2-piv-gui/src-tauri";
+    buildAndTestSubdir = finalAttrs.cargoRoot;
+    cargoHash = "sha256-JXPtHKzZZhG8hIaP4Nt5JGcQ9GMb2p2x7yw4WcjwGFc=";
 
-  icon = fetchurl {
-    url = "https://token2.net/img/icon/logo-white.png";
-    hash = "sha256-UpxRzn24v1vigMFlofVU+YOzKrkxCu2Pk5iktqFgNO8=";
-  };
+    nativeBuildInputs = [
+      pkg-config
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      wrapGAppsHook3
+      copyDesktopItems
+    ];
 
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    copyDesktopItems
-    imagemagick
-  ];
+    buildInputs = [
+      libfido2-token2
+      token2-piv-tool
+      openssl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      pcsclite
+      udev
+      webkitgtk_4_1
+    ];
 
-  buildInputs = [
-    libcbor
-    openssl
-    zlib
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    xterm
-    udev
-    pcsclite
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libuv
-    libsolv
-    libcouchbase
-  ];
+    env = {
+      FIDO2_LIB_DIR = "${lib.getLib libfido2-token2}/lib";
+      T2PIV_LIB_DIR = "${lib.getLib token2-piv-tool}/lib";
+    };
 
-  postPatch = ''
-    substituteInPlace ./src/libfido2.pc.in \
-      --replace-fail "\''${prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@"
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace ./CMakeLists.txt \
-      --replace-fail "/\''${CMAKE_INSTALL_LIBDIR}" "/lib"
-  '';
+    # select Tauri's production mode for the checked-in frontend
+    buildFeatures = [ "tauri/custom-protocol" ];
 
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      install $src/fido2-manage.sh $out/bin/fido2-manage
-      magick ${icon} -background none -gravity center -extent 512x512 token2.png
-      install -Dm444 token2.png $out/share/icons/hicolor/512x512/apps/token2.png
-      install $src/gui.py $out/bin/fido2-manage-gui
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      install $src/fido2-manage-mac.sh $out/bin/fido2-manage
+    postPatch = ''
+      # Shared libraries are supplied by Nix, not Tauri bundle resources.
+      substituteInPlace token2-piv-gui/src-tauri/tauri.conf.json \
+        --replace-fail '"libs/*"' ""
     '';
 
-  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
-    (makeDesktopItem {
-      desktopName = "Fido2 Manager";
-      name = "fido2-manage";
-      exec = "fido2-manage-gui";
-      icon = "token2";
-      comment = meta.description;
-      categories = [
-        "Utility"
-      ];
-    })
-  ];
+    postInstall = ''
+      for tool in token cred assert; do
+        ln -s ${libfido2-token2}/bin/fido2-$tool $out/bin/token2-fido2-$tool
+      done
+      ln -s ${token2-piv-tool}/bin/token2-piv-tool $out/bin/token2-piv-tool
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 token2-piv-gui/src-tauri/icons/icon.png \
+        $out/share/icons/hicolor/256x256/apps/token2-key-manager.png
+    '';
 
-  postFixup = ''
-    substituteInPlace $out/bin/fido2-manage \
-      --replace-fail "/usr/local/bin/" "$out/bin/" \
-      --replace-fail "./fido2-manage.sh" "fido2-manage" \
-      --replace-fail "awk" "${gawk}/bin/awk"
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace $out/bin/fido2-manage-gui \
-      --replace-fail "./fido2-manage.sh" "$out/bin/fido2-manage" \
-      --replace-fail "x-terminal-emulator" "${xterm}/bin/xterm" \
-      --replace-fail "tk.Tk()" "tk.Tk(className='fido2-manage')" \
-      --replace-fail 'root.title("FIDO2.1 Manager - Python version 0.1 - (c) Token2")' "root.title('Fido2 Manager')"
+    # Only the GUI needs the GTK environment, not the CLI tools
+    dontWrapGApps = true;
+    postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapProgram $out/bin/token2-key-manager "''${gappsWrapperArgs[@]}"
+    '';
 
-    substituteInPlace $out/bin/fido2-manage \
-      --replace-fail "grep" "${gnugrep}/bin/grep"
+    desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
+      (makeDesktopItem {
+        name = "token2-key-manager";
+        desktopName = "Token2 Key Manager";
+        comment = finalAttrs.meta.description;
+        exec = "token2-key-manager";
+        icon = "token2-key-manager";
+        categories = [
+          "Utility"
+          "Security"
+        ];
+      })
+    ];
 
-    sed -i '1i #!${pythonEnv.interpreter}' $out/bin/fido2-manage-gui
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace $out/bin/fido2-manage \
-      --replace-fail "ggrep" "${gnugrep}/bin/grep"
-  '';
+    passthru = {
+      updateScript = nix-update-script { };
+      tests.cli =
+        runCommand "fido2-manage-cli-test"
+          {
+            nativeBuildInputs = [
+              finalAttrs.finalPackage
+              jq
+            ];
+          }
+          ''
+            # The build sandbox has no security keys or PC/SC daemon
+            # The only response we can get is "no devices connected"
+            fido2-manage -list -json | jq -e '. == []'
+            token2-fido2-token -L
+            token2-piv-tool --version
+            touch $out
+          '';
+    };
 
-  meta = {
-    description = "Manage FIDO2.1 devices over USB or NFC, including Passkeys";
-    homepage = "https://github.com/token2/fido2-manage";
-    platforms = lib.platforms.all;
-    license = lib.licenses.bsd2;
-    mainProgram = "fido2-manage";
-    maintainers = with lib.maintainers; [ Srylax ];
-  };
-}
+    meta = {
+      description = "Manage FIDO2 security keys, PIV certificates and OTP accounts";
+      homepage = "https://github.com/token2/fido2-manage";
+      changelog = "https://github.com/token2/fido2-manage/releases/tag/${finalAttrs.version}";
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+      license = lib.licenses.bsd2;
+      mainProgram = "fido2-manage";
+      maintainers = with lib.maintainers; [
+        Srylax
+        Cosipa
+      ];
+    };
+  }
+)
diff --git a/pkgs/by-name/fi/fido2-manage/token2-piv-tool.nix b/pkgs/by-name/fi/fido2-manage/token2-piv-tool.nix
new file mode 100644
index 000000000000..ce37b76209b3
--- /dev/null
+++ b/pkgs/by-name/fi/fido2-manage/token2-piv-tool.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  pkg-config,
+  gengetopt,
+  help2man,
+  openssl,
+  pcsclite,
+  zlib,
+  check,
+  src,
+  version,
+}:
+stdenv.mkDerivation {
+  pname = "token2-piv-tool";
+  inherit src version;
+
+  sourceRoot = "source/token2-piv-tool";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    gengetopt
+    help2man
+  ];
+  buildInputs = [
+    openssl
+    zlib
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux pcsclite;
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail "-Werror" ""
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_STATIC_LIB" false)
+    (lib.cmakeBool "ENABLE_HARDWARE_TESTS" false)
+    (lib.cmakeBool "GENERATE_MAN_PAGES" true)
+    (lib.cmakeFeature "BACKEND" (if stdenv.hostPlatform.isDarwin then "macscard" else "pcsc"))
+  ];
+
+  doCheck = true;
+  nativeCheckInputs = [ check ];
+
+  meta = {
+    description = "PIV tools and libraries for Token2 security keys";
+    homepage = "https://github.com/token2/fido2-manage";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
