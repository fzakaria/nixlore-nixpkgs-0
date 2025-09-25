From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sonic-pi: move to by-name
Date: Thu, 25 Sep 2025 22:02:36 +0000
Message-ID: <446171.patch.35d262562e39@nixpkgs.nixlore.dev>
In-Reply-To: <446171@nixpkgs.nixlore.dev>
References: <446171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446171/commits/35d262562e391bd33eeaec68ad129374e8a5136f
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sonic-pi/default.nix | 272 -------------------
 pkgs/applications/audio/sonic-pi/update.sh   |  50 ----
 pkgs/by-name/so/sonic-pi/package.nix         | 272 +++++++++++++++++++
 pkgs/by-name/so/sonic-pi/update.sh           |  50 ++++
 pkgs/top-level/all-packages.nix              |   2 -
 5 files changed, 322 insertions(+), 324 deletions(-)
 delete mode 100644 pkgs/applications/audio/sonic-pi/default.nix
 delete mode 100755 pkgs/applications/audio/sonic-pi/update.sh
 create mode 100644 pkgs/by-name/so/sonic-pi/package.nix
 create mode 100755 pkgs/by-name/so/sonic-pi/update.sh

diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
deleted file mode 100644
index ecaf08b0c11e..000000000000
--- a/pkgs/applications/audio/sonic-pi/default.nix
+++ /dev/null
@@ -1,272 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoPatchelfHook,
-  makeDesktopItem,
-  copyDesktopItems,
-  cmake,
-  pkg-config,
-  catch2_3,
-  kdePackages,
-  kissfftFloat,
-  crossguid,
-  reproc,
-  platform-folders,
-  ruby_3_2,
-  beamPackages,
-  alsa-lib,
-  rtmidi,
-  boost,
-  aubio,
-  jack2,
-  jack-example-tools,
-  pipewire,
-  supercollider-with-sc3-plugins,
-  parallel,
-
-  withTauWidget ? false,
-
-  withImGui ? false,
-  gl3w,
-  SDL2,
-  fmt,
-}:
-
-# Sonic Pi fails to build with Ruby 3.3.
-let
-  ruby = ruby_3_2;
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sonic-pi";
-  version = "4.6.0";
-
-  src = fetchFromGitHub {
-    owner = "sonic-pi-net";
-    repo = "sonic-pi";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-sF/ksVhUzSV5P3Oe/T8hAiFMFiuOMEPmuBlUZtPSvtk=";
-  };
-
-  mixFodDeps = beamPackages.fetchMixDeps {
-    inherit (finalAttrs) version;
-    pname = "mix-deps-sonic-pi";
-    mixEnv = "test";
-    src = "${finalAttrs.src}/app/server/beam/tau";
-    hash = "sha256-UoETv6X/Q/RmKb0uCsu59DH7OF0H+A9e7+4uRM/B1Wk=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    kdePackages.wrapQtAppsHook
-    copyDesktopItems
-    cmake
-    pkg-config
-    ruby
-    beamPackages.erlang
-    beamPackages.elixir
-    beamPackages.hex
-  ];
-
-  buildInputs = [
-    kdePackages.qtbase
-    kdePackages.qtsvg
-    kdePackages.qttools
-    kdePackages.qtwayland
-    kdePackages.qwt
-    kdePackages.qscintilla
-    kissfftFloat
-    catch2_3
-    crossguid
-    reproc
-    platform-folders
-    ruby
-    alsa-lib
-    rtmidi
-    boost
-    aubio
-  ]
-  ++ lib.optionals withTauWidget [
-    kdePackages.qtwebengine
-  ]
-  ++ lib.optionals withImGui [
-    gl3w
-    SDL2
-    fmt
-  ];
-
-  nativeCheckInputs = [
-    parallel
-    supercollider-with-sc3-plugins
-    jack2
-  ];
-
-  cmakeFlags = [
-    "-DUSE_SYSTEM_LIBS=ON"
-    "-DBUILD_IMGUI_INTERFACE=${if withImGui then "ON" else "OFF"}"
-    "-DWITH_QT_GUI_WEBENGINE=${if withTauWidget then "ON" else "OFF"}"
-    "-DAPP_INSTALL_ROOT=${placeholder "out"}/app"
-  ];
-
-  doCheck = true;
-
-  # Fix shebangs on files in app and bin scripts
-  postPatch = ''
-    patchShebangs app bin
-  '';
-
-  preConfigure =
-    # Set build environment
-    ''
-      export SONIC_PI_HOME="$TMPDIR/spi"
-
-      export HEX_HOME="$TEMPDIR/hex"
-      export HEX_OFFLINE=1
-      export MIX_REBAR3='${beamPackages.rebar3}/bin/rebar3'
-      export REBAR_GLOBAL_CONFIG_DIR="$TEMPDIR/rebar3"
-      export REBAR_CACHE_DIR="$TEMPDIR/rebar3.cache"
-      export MIX_HOME="$TEMPDIR/mix"
-      export MIX_DEPS_PATH="$TEMPDIR/deps"
-      export MIX_ENV=prod
-    ''
-    # Copy Mix dependency sources
-    + ''
-      echo 'Copying ${finalAttrs.mixFodDeps} to Mix deps'
-      cp --no-preserve=mode -R '${finalAttrs.mixFodDeps}' "$MIX_DEPS_PATH"
-    ''
-    # Change to project base directory
-    + ''
-      cd app
-    ''
-    # Prebuild Ruby vendored dependencies and Qt docs
-    + ''
-      ./linux-prebuild.sh -o
-    '';
-
-  # Build BEAM server
-  postBuild = ''
-    ../linux-post-tau-prod-release.sh -o
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-  ''
-  # BEAM tests
-  + ''
-    pushd ../server/beam/tau
-    MIX_ENV=test TAU_ENV=test mix test
-    popd
-  ''
-  # Ruby tests
-  + ''
-    pushd ../server/ruby
-    rake test
-    popd
-  ''
-  # API tests, run JACK parallel to tests and quit both when one exits
-  + ''
-    pushd api-tests
-    SONIC_PI_ENV=test parallel --no-notice -j2 --halt now,done=1 ::: 'jackd -rd dummy' 'ctest --verbose'
-    popd
-
-    runHook postCheck
-  '';
-
-  installPhase = ''
-    runHook preInstall
-  ''
-  # Run Linux release script
-  + ''
-    ../linux-release.sh
-  ''
-  # Copy dist directory to output
-  + ''
-    mkdir $out
-    cp -r linux_dist/* $out/
-  ''
-  # Copy icon
-  + ''
-    install -D --mode=0644 ../gui/images/icon-smaller.png $out/share/icons/hicolor/256x256/apps/sonic-pi.png
-
-    runHook postInstall
-  '';
-
-  # $out/bin/sonic-pi is a shell script, and wrapQtAppsHook doesn't wrap them.
-  dontWrapQtApps = true;
-  preFixup = ''
-    patchelf --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" $out/app/build/gui/sonic-pi
-  ''
-  # Wrap Qt GUI (distributed binary)
-  + ''
-    wrapQtApp $out/bin/sonic-pi \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          ruby
-          supercollider-with-sc3-plugins
-          jack2
-          jack-example-tools
-          pipewire.jack
-        ]
-      }
-  ''
-  # If ImGui was built, Wrap ImGui into bin
-  + ''
-    if [ -e $out/app/build/gui/imgui/sonic-pi-imgui ]; then
-      makeWrapper $out/app/build/gui/imgui/sonic-pi-imgui $out/bin/sonic-pi-imgui \
-        --inherit-argv0 \
-        --prefix PATH : ${
-          lib.makeBinPath [
-            ruby
-            supercollider-with-sc3-plugins
-            jack2
-            jack-example-tools
-            pipewire.jack
-          ]
-        }
-    fi
-  ''
-  # Remove runtime Erlang references
-  + ''
-    for file in $(grep -FrIl '${beamPackages.erlang}/lib/erlang' $out/app/server/beam/tau); do
-      substituteInPlace "$file" --replace-fail '${beamPackages.erlang}/lib/erlang' $out/app/server/beam/tau/_build/prod/rel/tau
-    done
-  '';
-
-  stripDebugList = [
-    "app"
-    "bin"
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "sonic-pi";
-      exec = "sonic-pi";
-      icon = "sonic-pi";
-      desktopName = "Sonic Pi";
-      comment = finalAttrs.meta.description;
-      categories = [
-        "Audio"
-        "AudioVideo"
-        "Education"
-      ];
-    })
-  ];
-
-  passthru.updateScript = ./update.sh;
-
-  meta = {
-    homepage = "https://sonic-pi.net/";
-    description = "Free live coding synth for everyone originally designed to support computing and music lessons within schools";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      Phlogistique
-      kamilchm
-      c0deaddict
-      sohalt
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/audio/sonic-pi/update.sh b/pkgs/applications/audio/sonic-pi/update.sh
deleted file mode 100755
index 1d1cdbc0ff5b..000000000000
--- a/pkgs/applications/audio/sonic-pi/update.sh
+++ /dev/null
@@ -1,50 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix jq common-updater-scripts
-
-set -euo pipefail
-
-nixpkgs="$(git rev-parse --show-toplevel || (printf 'Could not find root of nixpkgs repo\nAre we running from within the nixpkgs git repo?\n' >&2; exit 1))"
-
-stripwhitespace() {
-    sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//'
-}
-
-nixeval() {
-    nix --extra-experimental-features nix-command eval --json --impure -f "$nixpkgs" "$1" | jq -r .
-}
-
-vendorhash() {
-    (nix --extra-experimental-features nix-command build --impure --argstr nixpkgs "$nixpkgs" --argstr attr "$1" --expr '{ nixpkgs, attr }: let pkgs = import nixpkgs {}; in with pkgs.lib; (getAttrFromPath (splitString "." attr) pkgs).overrideAttrs (attrs: { outputHash = fakeHash; })' --no-link 2>&1 >/dev/null | tail -n3 | grep -F got: | cut -d: -f2- | stripwhitespace) 2>/dev/null || true
-}
-
-findpath() {
-    path="$(nix --extra-experimental-features nix-command eval --json --impure -f "$nixpkgs" "$1.meta.position" | jq -r . | cut -d: -f1)"
-    outpath="$(nix --extra-experimental-features nix-command eval --json --impure --expr "fetchGit \"$nixpkgs\"")"
-
-    if [ -n "$outpath" ]; then
-        path="${path/$(echo "$outpath" | jq -r .)/$nixpkgs}"
-    fi
-
-    echo "$path"
-}
-
-attr="${UPDATE_NIX_ATTR_PATH:-sonic-pi}"
-version="$(cd "$nixpkgs" && list-git-tags --pname="$(nixeval "$attr".pname)" --attr-path="$attr" | grep '^v' | sed -e 's|^v||' | sort -V | tail -n1)"
-
-pkgpath="$(findpath "$attr")"
-
-updated="$(cd "$nixpkgs" && update-source-version "$attr" "$version" --file="$pkgpath" --print-changes | jq -r length)"
-
-if [ "$updated" -eq 0 ]; then
-    echo 'update.sh: Package version not updated, nothing to do.'
-    exit 0
-fi
-
-curhash="$(nixeval "$attr.mixFodDeps.outputHash")"
-newhash="$(vendorhash "$attr.mixFodDeps")"
-
-if [ -n "$newhash" ] && [ "$curhash" != "$newhash" ]; then
-    sed -i -e "s|\"$curhash\"|\"$newhash\"|" "$pkgpath"
-else
-    echo 'update.sh: New vendorHash same as old vendorHash, nothing to do.'
-fi
diff --git a/pkgs/by-name/so/sonic-pi/package.nix b/pkgs/by-name/so/sonic-pi/package.nix
new file mode 100644
index 000000000000..ecaf08b0c11e
--- /dev/null
+++ b/pkgs/by-name/so/sonic-pi/package.nix
@@ -0,0 +1,272 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  makeDesktopItem,
+  copyDesktopItems,
+  cmake,
+  pkg-config,
+  catch2_3,
+  kdePackages,
+  kissfftFloat,
+  crossguid,
+  reproc,
+  platform-folders,
+  ruby_3_2,
+  beamPackages,
+  alsa-lib,
+  rtmidi,
+  boost,
+  aubio,
+  jack2,
+  jack-example-tools,
+  pipewire,
+  supercollider-with-sc3-plugins,
+  parallel,
+
+  withTauWidget ? false,
+
+  withImGui ? false,
+  gl3w,
+  SDL2,
+  fmt,
+}:
+
+# Sonic Pi fails to build with Ruby 3.3.
+let
+  ruby = ruby_3_2;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sonic-pi";
+  version = "4.6.0";
+
+  src = fetchFromGitHub {
+    owner = "sonic-pi-net";
+    repo = "sonic-pi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sF/ksVhUzSV5P3Oe/T8hAiFMFiuOMEPmuBlUZtPSvtk=";
+  };
+
+  mixFodDeps = beamPackages.fetchMixDeps {
+    inherit (finalAttrs) version;
+    pname = "mix-deps-sonic-pi";
+    mixEnv = "test";
+    src = "${finalAttrs.src}/app/server/beam/tau";
+    hash = "sha256-UoETv6X/Q/RmKb0uCsu59DH7OF0H+A9e7+4uRM/B1Wk=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    kdePackages.wrapQtAppsHook
+    copyDesktopItems
+    cmake
+    pkg-config
+    ruby
+    beamPackages.erlang
+    beamPackages.elixir
+    beamPackages.hex
+  ];
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qtsvg
+    kdePackages.qttools
+    kdePackages.qtwayland
+    kdePackages.qwt
+    kdePackages.qscintilla
+    kissfftFloat
+    catch2_3
+    crossguid
+    reproc
+    platform-folders
+    ruby
+    alsa-lib
+    rtmidi
+    boost
+    aubio
+  ]
+  ++ lib.optionals withTauWidget [
+    kdePackages.qtwebengine
+  ]
+  ++ lib.optionals withImGui [
+    gl3w
+    SDL2
+    fmt
+  ];
+
+  nativeCheckInputs = [
+    parallel
+    supercollider-with-sc3-plugins
+    jack2
+  ];
+
+  cmakeFlags = [
+    "-DUSE_SYSTEM_LIBS=ON"
+    "-DBUILD_IMGUI_INTERFACE=${if withImGui then "ON" else "OFF"}"
+    "-DWITH_QT_GUI_WEBENGINE=${if withTauWidget then "ON" else "OFF"}"
+    "-DAPP_INSTALL_ROOT=${placeholder "out"}/app"
+  ];
+
+  doCheck = true;
+
+  # Fix shebangs on files in app and bin scripts
+  postPatch = ''
+    patchShebangs app bin
+  '';
+
+  preConfigure =
+    # Set build environment
+    ''
+      export SONIC_PI_HOME="$TMPDIR/spi"
+
+      export HEX_HOME="$TEMPDIR/hex"
+      export HEX_OFFLINE=1
+      export MIX_REBAR3='${beamPackages.rebar3}/bin/rebar3'
+      export REBAR_GLOBAL_CONFIG_DIR="$TEMPDIR/rebar3"
+      export REBAR_CACHE_DIR="$TEMPDIR/rebar3.cache"
+      export MIX_HOME="$TEMPDIR/mix"
+      export MIX_DEPS_PATH="$TEMPDIR/deps"
+      export MIX_ENV=prod
+    ''
+    # Copy Mix dependency sources
+    + ''
+      echo 'Copying ${finalAttrs.mixFodDeps} to Mix deps'
+      cp --no-preserve=mode -R '${finalAttrs.mixFodDeps}' "$MIX_DEPS_PATH"
+    ''
+    # Change to project base directory
+    + ''
+      cd app
+    ''
+    # Prebuild Ruby vendored dependencies and Qt docs
+    + ''
+      ./linux-prebuild.sh -o
+    '';
+
+  # Build BEAM server
+  postBuild = ''
+    ../linux-post-tau-prod-release.sh -o
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+  ''
+  # BEAM tests
+  + ''
+    pushd ../server/beam/tau
+    MIX_ENV=test TAU_ENV=test mix test
+    popd
+  ''
+  # Ruby tests
+  + ''
+    pushd ../server/ruby
+    rake test
+    popd
+  ''
+  # API tests, run JACK parallel to tests and quit both when one exits
+  + ''
+    pushd api-tests
+    SONIC_PI_ENV=test parallel --no-notice -j2 --halt now,done=1 ::: 'jackd -rd dummy' 'ctest --verbose'
+    popd
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  # Run Linux release script
+  + ''
+    ../linux-release.sh
+  ''
+  # Copy dist directory to output
+  + ''
+    mkdir $out
+    cp -r linux_dist/* $out/
+  ''
+  # Copy icon
+  + ''
+    install -D --mode=0644 ../gui/images/icon-smaller.png $out/share/icons/hicolor/256x256/apps/sonic-pi.png
+
+    runHook postInstall
+  '';
+
+  # $out/bin/sonic-pi is a shell script, and wrapQtAppsHook doesn't wrap them.
+  dontWrapQtApps = true;
+  preFixup = ''
+    patchelf --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" $out/app/build/gui/sonic-pi
+  ''
+  # Wrap Qt GUI (distributed binary)
+  + ''
+    wrapQtApp $out/bin/sonic-pi \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          ruby
+          supercollider-with-sc3-plugins
+          jack2
+          jack-example-tools
+          pipewire.jack
+        ]
+      }
+  ''
+  # If ImGui was built, Wrap ImGui into bin
+  + ''
+    if [ -e $out/app/build/gui/imgui/sonic-pi-imgui ]; then
+      makeWrapper $out/app/build/gui/imgui/sonic-pi-imgui $out/bin/sonic-pi-imgui \
+        --inherit-argv0 \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            ruby
+            supercollider-with-sc3-plugins
+            jack2
+            jack-example-tools
+            pipewire.jack
+          ]
+        }
+    fi
+  ''
+  # Remove runtime Erlang references
+  + ''
+    for file in $(grep -FrIl '${beamPackages.erlang}/lib/erlang' $out/app/server/beam/tau); do
+      substituteInPlace "$file" --replace-fail '${beamPackages.erlang}/lib/erlang' $out/app/server/beam/tau/_build/prod/rel/tau
+    done
+  '';
+
+  stripDebugList = [
+    "app"
+    "bin"
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "sonic-pi";
+      exec = "sonic-pi";
+      icon = "sonic-pi";
+      desktopName = "Sonic Pi";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Audio"
+        "AudioVideo"
+        "Education"
+      ];
+    })
+  ];
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    homepage = "https://sonic-pi.net/";
+    description = "Free live coding synth for everyone originally designed to support computing and music lessons within schools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      Phlogistique
+      kamilchm
+      c0deaddict
+      sohalt
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/so/sonic-pi/update.sh b/pkgs/by-name/so/sonic-pi/update.sh
new file mode 100755
index 000000000000..1d1cdbc0ff5b
--- /dev/null
+++ b/pkgs/by-name/so/sonic-pi/update.sh
@@ -0,0 +1,50 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix jq common-updater-scripts
+
+set -euo pipefail
+
+nixpkgs="$(git rev-parse --show-toplevel || (printf 'Could not find root of nixpkgs repo\nAre we running from within the nixpkgs git repo?\n' >&2; exit 1))"
+
+stripwhitespace() {
+    sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//'
+}
+
+nixeval() {
+    nix --extra-experimental-features nix-command eval --json --impure -f "$nixpkgs" "$1" | jq -r .
+}
+
+vendorhash() {
+    (nix --extra-experimental-features nix-command build --impure --argstr nixpkgs "$nixpkgs" --argstr attr "$1" --expr '{ nixpkgs, attr }: let pkgs = import nixpkgs {}; in with pkgs.lib; (getAttrFromPath (splitString "." attr) pkgs).overrideAttrs (attrs: { outputHash = fakeHash; })' --no-link 2>&1 >/dev/null | tail -n3 | grep -F got: | cut -d: -f2- | stripwhitespace) 2>/dev/null || true
+}
+
+findpath() {
+    path="$(nix --extra-experimental-features nix-command eval --json --impure -f "$nixpkgs" "$1.meta.position" | jq -r . | cut -d: -f1)"
+    outpath="$(nix --extra-experimental-features nix-command eval --json --impure --expr "fetchGit \"$nixpkgs\"")"
+
+    if [ -n "$outpath" ]; then
+        path="${path/$(echo "$outpath" | jq -r .)/$nixpkgs}"
+    fi
+
+    echo "$path"
+}
+
+attr="${UPDATE_NIX_ATTR_PATH:-sonic-pi}"
+version="$(cd "$nixpkgs" && list-git-tags --pname="$(nixeval "$attr".pname)" --attr-path="$attr" | grep '^v' | sed -e 's|^v||' | sort -V | tail -n1)"
+
+pkgpath="$(findpath "$attr")"
+
+updated="$(cd "$nixpkgs" && update-source-version "$attr" "$version" --file="$pkgpath" --print-changes | jq -r length)"
+
+if [ "$updated" -eq 0 ]; then
+    echo 'update.sh: Package version not updated, nothing to do.'
+    exit 0
+fi
+
+curhash="$(nixeval "$attr.mixFodDeps.outputHash")"
+newhash="$(vendorhash "$attr.mixFodDeps")"
+
+if [ -n "$newhash" ] && [ "$curhash" != "$newhash" ]; then
+    sed -i -e "s|\"$curhash\"|\"$newhash\"|" "$pkgpath"
+else
+    echo 'update.sh: New vendorHash same as old vendorHash, nothing to do.'
+fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf4b5e58cd34..355f574df1e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12460,8 +12460,6 @@ with pkgs;
 
   spotify-qt = qt6Packages.callPackage ../applications/audio/spotify-qt { };
 
-  sonic-pi = callPackage ../applications/audio/sonic-pi { };
-
   stag = callPackage ../applications/misc/stag {
     curses = ncurses;
   };
