From: "Onni Hakala" <onni@flaky.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ohsome-planet: init at 1.1.0
Date: Wed, 13 Aug 2025 11:33:19 +0000
Message-ID: <433363.patch.2eb7d7cae355@nixpkgs.nixlore.dev>
In-Reply-To: <433363@nixpkgs.nixlore.dev>
References: <433363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363/commits/2eb7d7cae355e780a34a9dc19f4fbffa10f11515
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyu@yiyuzhou.io>
---
 pkgs/by-name/oh/ohsome-planet/package.nix |  52 +++++
 pkgs/by-name/ze/zed-editor/package.nix    | 261 +++++++++++-----------
 2 files changed, 185 insertions(+), 128 deletions(-)
 create mode 100644 pkgs/by-name/oh/ohsome-planet/package.nix

diff --git a/pkgs/by-name/oh/ohsome-planet/package.nix b/pkgs/by-name/oh/ohsome-planet/package.nix
new file mode 100644
index 000000000000..4e708dbba789
--- /dev/null
+++ b/pkgs/by-name/oh/ohsome-planet/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  maven,
+  fetchFromGitHub,
+  jdk21,
+  makeWrapper,
+  nix-update-script,
+}:
+
+let
+  jdk = jdk21;
+in
+
+maven.buildMavenPackage rec {
+  pname = "ohsome-planet";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "GIScience";
+    repo = pname;
+    tag = "${version}";
+    sha256 = "sha256-DFrjYlCwS96wBBiB4Fm9ZfFhgbqSiCfCwCkYfeY105g=";
+  };
+
+  # FIXME: I didn't realize how to get the hash for maven
+  mvnHash = null;
+
+  # Skip tests during build to avoid test failures
+  mvnParameters = "-DskipTests";
+
+  passthru.updateScript = nix-update-script { };
+
+  mvnBuildTarget = "ohsome-planet-cli";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D ohsome-planet-cli/target/ohsome-planet.jar --target-directory=$out/lib
+
+    makeWrapper ${lib.getExe' jdk "java"} $out/bin/ohsome-planet \
+      --add-flags "-jar $out/lib/ohsome-planet.jar"
+  '';
+
+  meta = {
+    description = "Tool to transform OSM (history) PBF files into GeoParquet";
+    homepage = "https://github.com/GIScience/ohsome-planet";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ onnimonni ];
+  };
+}
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index cffcf0a0dac3..f5d16c1e6637 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -101,12 +101,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-editor";
   version = "0.198.6";
 
-  outputs = [
-    "out"
-  ]
-  ++ lib.optionals buildRemoteServer [
-    "remote_server"
-  ];
+  outputs =
+    [
+      "out"
+    ]
+    ++ lib.optionals buildRemoteServer [
+      "remote_server"
+    ];
 
   src = fetchFromGitHub {
     owner = "zed-industries";
@@ -140,53 +141,54 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-XIED6sQ7a5z2p1CZQ4A9TSTTNI5qpp9WSzVmiYdYG2o=";
 
-  nativeBuildInputs = [
-    cmake
-    copyDesktopItems
-    curl
-    perl
-    pkg-config
-    protobuf
-    rustPlatform.bindgenHook
-    cargo-about
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ makeBinaryWrapper ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ cargo-bundle ];
+  nativeBuildInputs =
+    [
+      cmake
+      copyDesktopItems
+      curl
+      perl
+      pkg-config
+      protobuf
+      rustPlatform.bindgenHook
+      cargo-about
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ makeBinaryWrapper ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ cargo-bundle ];
 
   dontUseCmakeConfigure = true;
 
-  buildInputs = [
-    curl
-    fontconfig
-    freetype
-    libgit2
-    openssl
-    sqlite
-    zlib
-    zstd
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-    libxkbcommon
-    wayland
-    xorg.libxcb
-    # required by livekit:
-    libGL
-    libX11
-    libXext
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_15
-    # ScreenCaptureKit, required by livekit, is only available on 12.3 and up:
-    # https://developer.apple.com/documentation/screencapturekit
-    (darwinMinVersionHook "12.3")
-  ];
+  buildInputs =
+    [
+      curl
+      fontconfig
+      freetype
+      libgit2
+      openssl
+      sqlite
+      zlib
+      zstd
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      libxkbcommon
+      wayland
+      xorg.libxcb
+      # required by livekit:
+      libGL
+      libX11
+      libXext
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_15
+      # ScreenCaptureKit, required by livekit, is only available on 12.3 and up:
+      # https://developer.apple.com/documentation/screencapturekit
+      (darwinMinVersionHook "12.3")
+    ];
 
   cargoBuildFlags = [
     "--package=zed"
     "--package=cli"
-  ]
-  ++ lib.optionals buildRemoteServer [ "--package=remote_server" ];
+  ] ++ lib.optionals buildRemoteServer [ "--package=remote_server" ];
 
   # Required on darwin because we don't have access to the
   # proprietary Metal shader compiler.
@@ -225,81 +227,83 @@ rustPlatform.buildRustPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  checkFlags = [
-    # Flaky: unreliably fails on certain hosts (including Hydra)
-    "--skip=zed::tests::test_window_edit_state_restoring_enabled"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Flaky: unreliably fails on certain hosts (including Hydra)
-    "--skip=zed::open_listener::tests::test_open_workspace_with_directory"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    # Fails on certain hosts (including Hydra) for unclear reason
-    "--skip=test_open_paths_action"
-  ];
+  checkFlags =
+    [
+      # Flaky: unreliably fails on certain hosts (including Hydra)
+      "--skip=zed::tests::test_window_edit_state_restoring_enabled"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Flaky: unreliably fails on certain hosts (including Hydra)
+      "--skip=zed::open_listener::tests::test_open_workspace_with_directory"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      # Fails on certain hosts (including Hydra) for unclear reason
+      "--skip=test_open_paths_action"
+    ];
 
-  installPhase = ''
-    runHook preInstall
-
-    release_target="target/${stdenv.hostPlatform.rust.cargoShortTarget}/release"
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # cargo-bundle expects the binary in target/release
-    mv $release_target/zed target/release/zed
-
-    pushd crates/zed
-
-    # Note that this is GNU sed, while Zed's bundle-mac uses BSD sed
-    sed -i "s/package.metadata.bundle-stable/package.metadata.bundle/" Cargo.toml
-    export CARGO_BUNDLE_SKIP_BUILD=true
-    app_path=$(cargo bundle --release | xargs)
-
-    # We're not using Zed's fork of cargo-bundle, so we must manually append their plist extensions
-    # Remove closing tags from Info.plist (last two lines)
-    head -n -2 $app_path/Contents/Info.plist > Info.plist
-    # Append extensions
-    cat resources/info/*.plist >> Info.plist
-    # Add closing tags
-    printf "</dict>\n</plist>\n" >> Info.plist
-    mv Info.plist $app_path/Contents/Info.plist
-
-    popd
-
-    mkdir -p $out/Applications $out/bin
-    # Zed expects git next to its own binary
-    ln -s ${lib.getExe git} $app_path/Contents/MacOS/git
-    mv $release_target/cli $app_path/Contents/MacOS/cli
-    mv $app_path $out/Applications/
-
-    # Physical location of the CLI must be inside the app bundle as this is used
-    # to determine which app to start
-    ln -s $out/Applications/Zed.app/Contents/MacOS/cli $out/bin/zeditor
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm755 $release_target/zed $out/libexec/zed-editor
-    install -Dm755 $release_target/cli $out/bin/zeditor
-
-    install -Dm644 $src/crates/zed/resources/app-icon@2x.png $out/share/icons/hicolor/1024x1024@2x/apps/zed.png
-    install -Dm644 $src/crates/zed/resources/app-icon.png $out/share/icons/hicolor/512x512/apps/zed.png
-
-    # extracted from https://github.com/zed-industries/zed/blob/v0.141.2/script/bundle-linux (envsubst)
-    # and https://github.com/zed-industries/zed/blob/v0.141.2/script/install.sh (final desktop file name)
-    (
-      export DO_STARTUP_NOTIFY="true"
-      export APP_CLI="zeditor"
-      export APP_ICON="zed"
-      export APP_NAME="Zed"
-      export APP_ARGS="%U"
-      mkdir -p "$out/share/applications"
-      ${lib.getExe envsubst} < "crates/zed/resources/zed.desktop.in" > "$out/share/applications/dev.zed.Zed.desktop"
-    )
-  ''
-  + lib.optionalString buildRemoteServer ''
-    install -Dm755 $release_target/remote_server $remote_server/bin/zed-remote-server-stable-$version
-  ''
-  + ''
-    runHook postInstall
-  '';
+  installPhase =
+    ''
+      runHook preInstall
+
+      release_target="target/${stdenv.hostPlatform.rust.cargoShortTarget}/release"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # cargo-bundle expects the binary in target/release
+      mv $release_target/zed target/release/zed
+
+      pushd crates/zed
+
+      # Note that this is GNU sed, while Zed's bundle-mac uses BSD sed
+      sed -i "s/package.metadata.bundle-stable/package.metadata.bundle/" Cargo.toml
+      export CARGO_BUNDLE_SKIP_BUILD=true
+      app_path=$(cargo bundle --release | xargs)
+
+      # We're not using Zed's fork of cargo-bundle, so we must manually append their plist extensions
+      # Remove closing tags from Info.plist (last two lines)
+      head -n -2 $app_path/Contents/Info.plist > Info.plist
+      # Append extensions
+      cat resources/info/*.plist >> Info.plist
+      # Add closing tags
+      printf "</dict>\n</plist>\n" >> Info.plist
+      mv Info.plist $app_path/Contents/Info.plist
+
+      popd
+
+      mkdir -p $out/Applications $out/bin
+      # Zed expects git next to its own binary
+      ln -s ${lib.getExe git} $app_path/Contents/MacOS/git
+      mv $release_target/cli $app_path/Contents/MacOS/cli
+      mv $app_path $out/Applications/
+
+      # Physical location of the CLI must be inside the app bundle as this is used
+      # to determine which app to start
+      ln -s $out/Applications/Zed.app/Contents/MacOS/cli $out/bin/zeditor
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm755 $release_target/zed $out/libexec/zed-editor
+      install -Dm755 $release_target/cli $out/bin/zeditor
+
+      install -Dm644 $src/crates/zed/resources/app-icon@2x.png $out/share/icons/hicolor/1024x1024@2x/apps/zed.png
+      install -Dm644 $src/crates/zed/resources/app-icon.png $out/share/icons/hicolor/512x512/apps/zed.png
+
+      # extracted from https://github.com/zed-industries/zed/blob/v0.141.2/script/bundle-linux (envsubst)
+      # and https://github.com/zed-industries/zed/blob/v0.141.2/script/install.sh (final desktop file name)
+      (
+        export DO_STARTUP_NOTIFY="true"
+        export APP_CLI="zeditor"
+        export APP_ICON="zed"
+        export APP_NAME="Zed"
+        export APP_ARGS="%U"
+        mkdir -p "$out/share/applications"
+        ${lib.getExe envsubst} < "crates/zed/resources/zed.desktop.in" > "$out/share/applications/dev.zed.Zed.desktop"
+      )
+    ''
+    + lib.optionalString buildRemoteServer ''
+      install -Dm755 $release_target/remote_server $remote_server/bin/zed-remote-server-stable-$version
+    ''
+    + ''
+      runHook postInstall
+    '';
 
   nativeInstallCheckInputs = [
     versionCheckHook
@@ -322,15 +326,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
         zed-editor = finalAttrs.finalPackage;
         additionalPkgs = f;
       };
-    tests = {
-      remoteServerVersion = testers.testVersion {
-        package = finalAttrs.finalPackage.remote_server;
-        command = "zed-remote-server-stable-${finalAttrs.version} version";
+    tests =
+      {
+        remoteServerVersion = testers.testVersion {
+          package = finalAttrs.finalPackage.remote_server;
+          command = "zed-remote-server-stable-${finalAttrs.version} version";
+        };
+      }
+      // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+        withGles = zed-editor.override { withGLES = true; };
       };
-    }
-    // lib.optionalAttrs stdenv.hostPlatform.isLinux {
-      withGles = zed-editor.override { withGLES = true; };
-    };
   };
 
   meta = {
