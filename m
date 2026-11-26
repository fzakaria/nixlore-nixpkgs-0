From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission_4: build web UI from source
Date: Thu, 26 Nov 2026 07:09:12 +0000
Message-ID: <593467.patch.9a71fe5dfb58@nixpkgs.nixlore.dev>
In-Reply-To: <593467@nixpkgs.nixlore.dev>
References: <593467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593467/commits/9a71fe5dfb5887be503bb623447a6b0697196774
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 4.1.4 tag includes a fix for "Unknown" torrent names, but its
generated web bundle still lacks it. Rebuild the assets to pick up
upstream webui fixes.

(cherry picked from commit 18aa57eac521b3b9dd6a071a597530c2dc5ee4ac)
---
 .../networking/p2p/transmission/4.nix         | 349 ++++++++++--------
 1 file changed, 193 insertions(+), 156 deletions(-)

diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index 3de1fb7dff9f..ddd13929b4ef 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  buildNpmPackage,
   cmake,
   pkg-config,
   python3,
@@ -40,6 +41,7 @@
   enableCli ? true,
   installLib ? false,
   apparmorRulesFromClosure,
+  nix-update-script,
 }:
 
 let
@@ -62,162 +64,197 @@ let
   );
 
 in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "transmission";
-  version = "4.1.4";
-
-  src = fetchFromGitHub {
-    owner = "transmission";
-    repo = "transmission";
-    tag = finalAttrs.version;
-    hash = "sha256-gkb0Hl+ZVBhQCQSMapllRhoz4uK/lSv6o+Abpvxpyrs=";
-    fetchSubmodules = true;
-  };
-
-  outputs = [
-    "out"
-    "apparmor"
-  ];
-
-  cmakeFlags = [
-    (cmakeBool "ENABLE_CLI" enableCli)
-    (cmakeBool "ENABLE_DAEMON" enableDaemon)
-    (cmakeBool "ENABLE_GTK" enableGTK3)
-    (cmakeBool "ENABLE_MAC" false) # requires xcodebuild
-    (cmakeBool "ENABLE_QT" (enableQt5 || enableQt6))
-    (cmakeBool "INSTALL_LIB" installLib)
-    (cmakeBool "RUN_CLANG_TIDY" false)
-  ]
-  ++ optionals stdenv.hostPlatform.isDarwin [
-    # Transmission sets this to 10.13 if not explicitly specified, see https://github.com/transmission/transmission/blob/0be7091eb12f4eb55f6690f313ef70a66795ee72/CMakeLists.txt#L7-L16.
-    "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
-  ];
-
-  postPatch = ''
-    # Clean third-party libraries to ensure system ones are used.
-    # Excluding gtest since it is hardcoded to vendored version. The rest of the listed libraries are not packaged.
-    pushd third-party
-    for f in *; do
-        if [[ ! $f =~ googletest|wildmat|wide-integer|jsonsl|madler-crcany ]]; then
-            rm -r "$f"
-        fi
-    done
-    popd
-    rm \
-      cmake/FindFastFloat.cmake \
-      cmake/FindFmt.cmake \
-      cmake/FindRapidJSON.cmake \
-      cmake/FindSmall.cmake \
-      cmake/FindUtfCpp.cmake
-    # Upstream uses different config file name.
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'find_package(UtfCpp)' 'find_package(utf8cpp)'
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    python3
-  ]
-  ++ optionals enableGTK3 [ wrapGAppsHook3 ]
-  ++ optionals enableQt5 [ qt5.wrapQtAppsHook ]
-  ++ optionals enableQt6 [ qt6Packages.wrapQtAppsHook ];
-
-  buildInputs = [
-    curl
-    dht
-    fast-float
-    fmt
-    libb64
-    libdeflate
-    libevent
-    libnatpmp
-    libpsl
-    libutp
-    miniupnpc
-    openssl
-    pcre
-    rapidjson
-    small
-    utf8cpp
-    zlib
-  ]
-  ++ optionals enableQt5 (
-    with qt5;
-    [
-      qttools
-      qtbase
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    # Release tags can contain stale generated assets, so rebuild from source.
+    # https://github.com/transmission/transmission/issues/9245
+    web = buildNpmPackage {
+      pname = "transmission-web";
+      inherit (finalAttrs) src version;
+      sourceRoot = "${finalAttrs.src.name}/web";
+      npmDepsHash = "sha256-1VhDmwFu/FR7ZW2h1gw5tAxRGk5iWZZ1/MOZF801wI4=";
+
+      installPhase = ''
+        runHook preInstall
+
+        cp -r public_html "$out"
+
+        runHook postInstall
+      '';
+    };
+  in
+  {
+    pname = "transmission";
+    version = "4.1.4";
+
+    src = fetchFromGitHub {
+      owner = "transmission";
+      repo = "transmission";
+      tag = finalAttrs.version;
+      hash = "sha256-gkb0Hl+ZVBhQCQSMapllRhoz4uK/lSv6o+Abpvxpyrs=";
+      fetchSubmodules = true;
+    };
+
+    outputs = [
+      "out"
+      "apparmor"
+    ];
+
+    cmakeFlags = [
+      (cmakeBool "ENABLE_CLI" enableCli)
+      (cmakeBool "ENABLE_DAEMON" enableDaemon)
+      (cmakeBool "ENABLE_GTK" enableGTK3)
+      (cmakeBool "ENABLE_MAC" false) # requires xcodebuild
+      (cmakeBool "ENABLE_QT" (enableQt5 || enableQt6))
+      (cmakeBool "INSTALL_LIB" installLib)
+      (cmakeBool "RUN_CLANG_TIDY" false)
     ]
-  )
-  ++ optionals enableQt6 (
-    with qt6Packages;
-    [
-      qttools
-      qtbase
-      qtsvg
+    ++ optionals stdenv.hostPlatform.isDarwin [
+      # Transmission sets this to 10.13 if not explicitly specified, see https://github.com/transmission/transmission/blob/0be7091eb12f4eb55f6690f313ef70a66795ee72/CMakeLists.txt#L7-L16.
+      "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
+    ];
+
+    postPatch = ''
+      rm -r web/public_html
+      cp -r ${web} web/public_html
+
+      # Clean third-party libraries to ensure system ones are used.
+      # Excluding gtest since it is hardcoded to vendored version. The rest of the listed libraries are not packaged.
+      pushd third-party
+      for f in *; do
+          if [[ ! $f =~ googletest|wildmat|wide-integer|jsonsl|madler-crcany ]]; then
+              rm -r "$f"
+          fi
+      done
+      popd
+      rm \
+        cmake/FindFastFloat.cmake \
+        cmake/FindFmt.cmake \
+        cmake/FindRapidJSON.cmake \
+        cmake/FindSmall.cmake \
+        cmake/FindUtfCpp.cmake
+      # Upstream uses different config file name.
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'find_package(UtfCpp)' 'find_package(utf8cpp)'
+    '';
+
+    nativeBuildInputs = [
+      pkg-config
+      cmake
+      python3
     ]
-  )
-  ++ optionals enableGTK3 [
-    gtkmm3
-    libpthread-stubs
-  ]
-  ++ optionals enableSystemd [ systemd ]
-  ++ optionals stdenv.hostPlatform.isLinux [ inotify-tools ];
-
-  postInstall = ''
-    mkdir $apparmor
-    cat >$apparmor/bin.transmission-daemon <<EOF
-    abi <abi/4.0>,
-    include <tunables/global>
-    profile $out/bin/transmission-daemon {
-      include <abstractions/base>
-      include <abstractions/nameservice>
-      include <abstractions/ssl_certs>
-      include "${apparmorRules}"
-      @{PROC}/sys/kernel/random/uuid r,
-      @{PROC}/sys/vm/overcommit_memory r,
-      @{PROC}/@{pid}/environ r,
-      @{PROC}/@{pid}/mounts r,
-      /tmp/tr_session_id_* rwk,
-
-      $out/share/transmission/public_html/** r,
-
-      include if exists <local/bin.transmission-daemon>
-    }
-    EOF
-    install -Dm0444 -t $out/share/icons ../icons/hicolor_apps_scalable_transmission.svg
-  '';
-
-  passthru.tests = {
-    apparmor = nixosTests.transmission_4; # starts the service with apparmor enabled
-    smoke-test = nixosTests.bittorrent;
-  };
-
-  meta = {
-    description = "Fast, easy and free BitTorrent client";
-    mainProgram =
-      if (enableQt5 || enableQt6) then
-        "transmission-qt"
-      else if enableGTK3 then
-        "transmission-gtk"
-      else
-        "transmission-cli";
-    longDescription = ''
-      Transmission is a BitTorrent client which features a simple interface
-      on top of a cross-platform back-end.
-      Feature spotlight:
-        * Uses fewer resources than other clients
-        * Native Mac, GTK and Qt GUI clients
-        * Daemon ideal for servers, embedded systems, and headless use
-        * All these can be remote controlled by Web and Terminal clients
-        * Bluetack (PeerGuardian) blocklists with automatic updates
-        * Full encryption, DHT, and PEX support
+    ++ optionals enableGTK3 [ wrapGAppsHook3 ]
+    ++ optionals enableQt5 [ qt5.wrapQtAppsHook ]
+    ++ optionals enableQt6 [ qt6Packages.wrapQtAppsHook ];
+
+    buildInputs = [
+      curl
+      dht
+      fast-float
+      fmt
+      libb64
+      libdeflate
+      libevent
+      libnatpmp
+      libpsl
+      libutp
+      miniupnpc
+      openssl
+      pcre
+      rapidjson
+      small
+      utf8cpp
+      zlib
+    ]
+    ++ optionals enableQt5 (
+      with qt5;
+      [
+        qttools
+        qtbase
+      ]
+    )
+    ++ optionals enableQt6 (
+      with qt6Packages;
+      [
+        qttools
+        qtbase
+        qtsvg
+      ]
+    )
+    ++ optionals enableGTK3 [
+      gtkmm3
+      libpthread-stubs
+    ]
+    ++ optionals enableSystemd [ systemd ]
+    ++ optionals stdenv.hostPlatform.isLinux [ inotify-tools ];
+
+    postInstall = ''
+      mkdir $apparmor
+      cat >$apparmor/bin.transmission-daemon <<EOF
+      abi <abi/4.0>,
+      include <tunables/global>
+      profile $out/bin/transmission-daemon {
+        include <abstractions/base>
+        include <abstractions/nameservice>
+        include <abstractions/ssl_certs>
+        include "${apparmorRules}"
+        @{PROC}/sys/kernel/random/uuid r,
+        @{PROC}/sys/vm/overcommit_memory r,
+        @{PROC}/@{pid}/environ r,
+        @{PROC}/@{pid}/mounts r,
+        /tmp/tr_session_id_* rwk,
+
+        $out/share/transmission/public_html/** r,
+
+        include if exists <local/bin.transmission-daemon>
+      }
+      EOF
+      install -Dm0444 -t $out/share/icons ../icons/hicolor_apps_scalable_transmission.svg
     '';
-    homepage = "https://www.transmissionbt.com/";
-    license = with lib.licenses; [
-      gpl2Plus
-      mit
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
+
+    passthru = {
+      inherit web;
+
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--subpackage"
+          "web"
+        ];
+      };
+
+      tests = {
+        apparmor = nixosTests.transmission_4; # starts the service with apparmor enabled
+        smoke-test = nixosTests.bittorrent;
+      };
+    };
+
+    meta = {
+      description = "Fast, easy and free BitTorrent client";
+      mainProgram =
+        if (enableQt5 || enableQt6) then
+          "transmission-qt"
+        else if enableGTK3 then
+          "transmission-gtk"
+        else
+          "transmission-cli";
+      longDescription = ''
+        Transmission is a BitTorrent client which features a simple interface
+        on top of a cross-platform back-end.
+        Feature spotlight:
+          * Uses fewer resources than other clients
+          * Native Mac, GTK and Qt GUI clients
+          * Daemon ideal for servers, embedded systems, and headless use
+          * All these can be remote controlled by Web and Terminal clients
+          * Bluetack (PeerGuardian) blocklists with automatic updates
+          * Full encryption, DHT, and PEX support
+      '';
+      homepage = "https://www.transmissionbt.com/";
+      license = with lib.licenses; [
+        gpl2Plus
+        mit
+      ];
+      platforms = lib.platforms.unix;
+    };
+  }
+)
