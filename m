From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/22] mudlet: modernize, move to by-name/
Date: Fri, 24 Oct 2025 23:58:27 +0000
Message-ID: <455402.patch.f25d07b9605d@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/f25d07b9605d0f9ce684d47120b2a9b613507963
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mudlet/package.nix | 179 ++++++++++++++++++++++++++++
 pkgs/games/mudlet/default.nix      | 183 -----------------------------
 pkgs/top-level/all-packages.nix    |   4 -
 3 files changed, 179 insertions(+), 187 deletions(-)
 create mode 100644 pkgs/by-name/mu/mudlet/package.nix
 delete mode 100644 pkgs/games/mudlet/default.nix

diff --git a/pkgs/by-name/mu/mudlet/package.nix b/pkgs/by-name/mu/mudlet/package.nix
new file mode 100644
index 000000000000..90cc8791a155
--- /dev/null
+++ b/pkgs/by-name/mu/mudlet/package.nix
@@ -0,0 +1,179 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  git,
+  pkg-config,
+  which,
+  boost,
+  hunspell,
+  libGLU,
+  libsForQt5,
+  libsecret,
+  libzip,
+  lua5_1,
+  pcre,
+  pugixml,
+  discord-rpc,
+  yajl,
+  withDiscordRpc ? false,
+}:
+
+let
+  overrideLua =
+    let
+      packageOverrides = self: super: {
+        # luasql-sqlite3 master branch broke compatibility with lua 5.1. Pin to
+        # an earlier commit.
+        # https://github.com/lunarmodules/luasql/issues/147
+        luasql-sqlite3 = super.luaLib.overrideLuarocks super.luasql-sqlite3 (drv: {
+          version = "2.6.0-1-custom";
+          src = fetchFromGitHub {
+            owner = "lunarmodules";
+            repo = "luasql";
+            rev = "8c58fd6ee32faf750daf6e99af015a31402578d1";
+            hash = "sha256-XlTB5O81yWCrx56m0cXQp7EFzeOyfNeqGbuiYqMrTUk=";
+          };
+        });
+      };
+    in
+    lua5_1.override { inherit packageOverrides; };
+
+  luaEnv = overrideLua.withPackages (
+    ps: with ps; [
+      luazip
+      luafilesystem
+      lrexlib-pcre
+      luasql-sqlite3
+      lua-yajl
+      luautf8
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mudlet";
+  version = "4.19.1";
+
+  src = fetchFromGitHub {
+    owner = "Mudlet";
+    repo = "Mudlet";
+    rev = "Mudlet-${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-I4RRIfHw9kZwxMlc9pvdtwPpq9EvNJU69WpGgZ+0uiw=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "cmake4-fix.patch";
+      url = "https://github.com/Mudlet/Mudlet/commit/933f2551fe3084f0fad6d8b971c6176fe154d8d7.patch?full_index=1";
+      hash = "sha256-MElSRhTaT1a5r/Pz3e7MTrzq0krjdspgW0woAB2C8jc=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    git
+    luaEnv
+    pkg-config
+    libsForQt5.qttools
+    which
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    boost
+    hunspell
+    libGLU
+    libsForQt5.qtkeychain
+    libsecret
+    libzip
+    luaEnv
+    pcre
+    pugixml
+    libsForQt5.qtbase
+    libsForQt5.qtmultimedia
+    yajl
+  ]
+  ++ lib.optional withDiscordRpc discord-rpc;
+
+  cmakeFlags = [
+    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
+    "-DCMAKE_SKIP_BUILD_RPATH=ON"
+  ];
+
+  WITH_FONTS = "NO";
+  WITH_UPDATER = "NO";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -pv $out/lib
+    cp 3rdparty/edbee-lib/edbee-lib/qslog/lib/libQsLog${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib
+    mkdir -pv $out/share/mudlet
+    cp -r ../src/mudlet-lua/lua $out/share/mudlet/
+
+    mkdir -pv $out/share/pixmaps
+    cp -r ../mudlet.png $out/share/pixmaps/
+
+    cp -r ../translations $out/share/
+
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    cp -r src/mudlet.app/ $out/Applications/mudlet.app
+    mv $out/Applications/mudlet.app/Contents/MacOS/mudlet $out/Applications/mudlet.app/Contents/MacOS/mudlet-unwrapped
+    makeQtWrapper $out/Applications/Mudlet.app/Contents/MacOS/mudlet-unwrapped $out/Applications/Mudlet.app/Contents/MacOS/mudlet \
+      --set LUA_CPATH "${luaEnv}/lib/lua/${lua5_1.luaversion}/?.so" \
+      --prefix LUA_PATH : "$NIX_LUA_PATH" \
+      --prefix DYLD_LIBRARY_PATH : "${
+        lib.makeLibraryPath (
+          [
+            libsForQt5.qtkeychain
+          ]
+          ++ lib.optional withDiscordRpc discord-rpc
+        )
+      }:$out/lib" \
+      --chdir "$out";
+
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    mkdir -pv $out/bin
+    cp src/mudlet $out/bin/mudlet-unwrapped
+    makeQtWrapper $out/bin/mudlet-unwrapped $out/bin/mudlet \
+      --set LUA_CPATH "${luaEnv}/lib/lua/${lua5_1.luaversion}/?.so" \
+      --prefix LUA_PATH : "$NIX_LUA_PATH" \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath (
+          [
+            libsForQt5.qtkeychain
+          ]
+          ++ lib.optional withDiscordRpc discord-rpc
+        )
+      }" \
+      --chdir "$out";
+
+    mkdir -pv $out/share/applications
+    cp ../mudlet.desktop $out/share/applications/
+
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Crossplatform mud client";
+    homepage = "https://www.mudlet.org/";
+    maintainers = with lib.maintainers; [
+      wyvie
+      pstn
+      cpu
+      felixalbrigtsen
+    ];
+    platforms = with lib.platforms; linux ++ darwin;
+    broken = stdenv.hostPlatform.isDarwin;
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "mudlet";
+  };
+})
diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
deleted file mode 100644
index f8638aaff306..000000000000
--- a/pkgs/games/mudlet/default.nix
+++ /dev/null
@@ -1,183 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  git,
-  pkg-config,
-  qttools,
-  which,
-  wrapQtAppsHook,
-  boost,
-  hunspell,
-  libGLU,
-  libsForQt5,
-  libsecret,
-  libzip,
-  lua,
-  pcre,
-  pugixml,
-  qtbase,
-  qtmultimedia,
-  discord-rpc,
-  yajl,
-  withDiscordRpc ? false,
-}:
-
-let
-  overrideLua =
-    let
-      packageOverrides = self: super: {
-        # luasql-sqlite3 master branch broke compatibility with lua 5.1. Pin to
-        # an earlier commit.
-        # https://github.com/lunarmodules/luasql/issues/147
-        luasql-sqlite3 = super.luaLib.overrideLuarocks super.luasql-sqlite3 (drv: {
-          version = "2.6.0-1-custom";
-          src = fetchFromGitHub {
-            owner = "lunarmodules";
-            repo = "luasql";
-            rev = "8c58fd6ee32faf750daf6e99af015a31402578d1";
-            hash = "sha256-XlTB5O81yWCrx56m0cXQp7EFzeOyfNeqGbuiYqMrTUk=";
-          };
-        });
-      };
-    in
-    lua.override { inherit packageOverrides; };
-
-  luaEnv = overrideLua.withPackages (
-    ps: with ps; [
-      luazip
-      luafilesystem
-      lrexlib-pcre
-      luasql-sqlite3
-      lua-yajl
-      luautf8
-    ]
-  );
-in
-stdenv.mkDerivation rec {
-  pname = "mudlet";
-  version = "4.19.1";
-
-  src = fetchFromGitHub {
-    owner = "Mudlet";
-    repo = "Mudlet";
-    rev = "Mudlet-${version}";
-    fetchSubmodules = true;
-    hash = "sha256-I4RRIfHw9kZwxMlc9pvdtwPpq9EvNJU69WpGgZ+0uiw=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "cmake4-fix.patch";
-      url = "https://github.com/Mudlet/Mudlet/commit/933f2551fe3084f0fad6d8b971c6176fe154d8d7.patch?full_index=1";
-      hash = "sha256-MElSRhTaT1a5r/Pz3e7MTrzq0krjdspgW0woAB2C8jc=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    git
-    luaEnv
-    pkg-config
-    qttools
-    which
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    boost
-    hunspell
-    libGLU
-    libsForQt5.qtkeychain
-    libsecret
-    libzip
-    luaEnv
-    pcre
-    pugixml
-    qtbase
-    qtmultimedia
-    yajl
-  ]
-  ++ lib.optional withDiscordRpc discord-rpc;
-
-  cmakeFlags = [
-    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
-    "-DCMAKE_SKIP_BUILD_RPATH=ON"
-  ];
-
-  WITH_FONTS = "NO";
-  WITH_UPDATER = "NO";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -pv $out/lib
-    cp 3rdparty/edbee-lib/edbee-lib/qslog/lib/libQsLog${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib
-    mkdir -pv $out/share/mudlet
-    cp -r ../src/mudlet-lua/lua $out/share/mudlet/
-
-    mkdir -pv $out/share/pixmaps
-    cp -r ../mudlet.png $out/share/pixmaps/
-
-    cp -r ../translations $out/share/
-
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    cp -r src/mudlet.app/ $out/Applications/mudlet.app
-    mv $out/Applications/mudlet.app/Contents/MacOS/mudlet $out/Applications/mudlet.app/Contents/MacOS/mudlet-unwrapped
-    makeQtWrapper $out/Applications/Mudlet.app/Contents/MacOS/mudlet-unwrapped $out/Applications/Mudlet.app/Contents/MacOS/mudlet \
-      --set LUA_CPATH "${luaEnv}/lib/lua/${lua.luaversion}/?.so" \
-      --prefix LUA_PATH : "$NIX_LUA_PATH" \
-      --prefix DYLD_LIBRARY_PATH : "${
-        lib.makeLibraryPath (
-          [
-            libsForQt5.qtkeychain
-          ]
-          ++ lib.optional withDiscordRpc discord-rpc
-        )
-      }:$out/lib" \
-      --chdir "$out";
-
-  ''
-  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    mkdir -pv $out/bin
-    cp src/mudlet $out/bin/mudlet-unwrapped
-    makeQtWrapper $out/bin/mudlet-unwrapped $out/bin/mudlet \
-      --set LUA_CPATH "${luaEnv}/lib/lua/${lua.luaversion}/?.so" \
-      --prefix LUA_PATH : "$NIX_LUA_PATH" \
-      --prefix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath (
-          [
-            libsForQt5.qtkeychain
-          ]
-          ++ lib.optional withDiscordRpc discord-rpc
-        )
-      }" \
-      --chdir "$out";
-
-    mkdir -pv $out/share/applications
-    cp ../mudlet.desktop $out/share/applications/
-
-  ''
-  + ''
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Crossplatform mud client";
-    homepage = "https://www.mudlet.org/";
-    maintainers = with maintainers; [
-      wyvie
-      pstn
-      cpu
-      felixalbrigtsen
-    ];
-    platforms = platforms.linux ++ platforms.darwin;
-    broken = stdenv.hostPlatform.isDarwin;
-    license = licenses.gpl2Plus;
-    mainProgram = "mudlet";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9aa120f61dbf..4009daf8a6dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13237,10 +13237,6 @@ with pkgs;
   luanti-client = luanti.override { buildServer = false; };
   luanti-server = luanti.override { buildClient = false; };
 
-  mudlet = libsForQt5.callPackage ../games/mudlet {
-    lua = lua5_1;
-  };
-
   blightmud-tts = callPackage ../by-name/bl/blightmud/package.nix { withTTS = true; };
 
   run-npush = callPackage ../by-name/np/npush/run.nix { };
