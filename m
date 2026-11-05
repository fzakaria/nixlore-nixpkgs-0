From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openlogi: 0.6.25 -> 0.9.0
Date: Thu, 05 Nov 2026 05:11:43 +0000
Message-ID: <583471.patch.7b315b85d620@nixpkgs.nixlore.dev>
In-Reply-To: <583471@nixpkgs.nixlore.dev>
References: <583471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583471/commits/7b315b85d6206d6487eb0e54d6d5e50f378432af
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: oh-my-pi:claude-sonnet-5-5
---
 pkgs/by-name/op/openlogi/package.nix | 146 +++++++++++++++++----------
 1 file changed, 91 insertions(+), 55 deletions(-)

diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
index 41143a9c5186..b4d94d81eacd 100644
--- a/pkgs/by-name/op/openlogi/package.nix
+++ b/pkgs/by-name/op/openlogi/package.nix
@@ -13,28 +13,29 @@
   nix-update-script,
   openssl,
   pkg-config,
+  ps,
   versionCheckHook,
   vulkan-loader,
   wayland,
 }:
 
 let
-  # crates/openlogi-gui/build.rs embeds gpui-component's themes, which live at
+  # crates/openlogi-desktop/build.rs embeds gpui-kit's themes, which live at
   # that repo's root rather than inside the crate, so cargo vendoring drops them.
   # Fetch the rev Cargo.lock pins and point build.rs's OPENLOGI_THEMES_DIR
   # escape hatch at it. This pin follows Cargo.lock rather than openlogi's
   # version, and nix-update does not maintain it.
-  gpuiComponentThemes = fetchFromGitHub {
-    owner = "longbridge";
-    repo = "gpui-component";
-    rev = "031555662e99a1b5a549990b47f246d475b8288a";
-    hash = "sha256-yOXdgxQgfvGN2/+OdDnl1pYti0DoGFvS3Tyqvj3Bkng=";
+  gpuiKitThemes = fetchFromGitHub {
+    owner = "AprilNEA";
+    repo = "gpui-kit";
+    rev = "1ac69bd51f744f3664361d9abd609bfc16de489f";
+    hash = "sha256-up6s9rM5brgtiBQq9CSQRf8vJ4vE2ZhY4d8wRE1nfDk=";
   };
 in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openlogi";
-  version = "0.6.25";
+  version = "0.9.0";
 
   __structuredAttrs = true;
 
@@ -42,29 +43,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "AprilNEA";
     repo = "OpenLogi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JziSstP3TdPVuqpZHtStT5fEy431tdFW7nB6bZvMyVA=";
+    hash = "sha256-lJVX6pUFgv6bWDczIkLGkrx8iYIHuqu4a2Neu5rVVFI=";
   };
 
-  cargoHash = "sha256-MVmPZ2IDss6+HmHKGdg4Q3g4W/fJgaQRGKoeUKDiEFU=";
+  cargoHash = "sha256-0fiv2CvzwjT1Wtia69RFm30Rdxl+CQV/0l4SnnoDBY4=";
 
   postPatch = ''
-    grep -q 'gpui-component?rev=${gpuiComponentThemes.rev}' Cargo.lock || {
-      echo "ERROR: gpui-component revision needs update (must match Cargo.lock)"
+    grep -q 'gpui-kit?rev=${gpuiKitThemes.rev}' Cargo.lock || {
+      echo "ERROR: gpui-kit revision needs update (must match Cargo.lock)"
       exit 1
     }
 
-    # gpui-component generates its IconName enum from a sibling assets directory,
-    # but cargo vendoring stores gpui-component-assets as a separate package.
-    for component in "$cargoDepsCopy"/source-git-*/gpui-component-[0-9]*; do
-      component_parent=$(dirname "$component")
-      ln -s "$component_parent"/gpui-component-assets-* "$component_parent/assets"
-    done
-
     # Dev-only cargo runner wraps test binaries in a throwaway .app bundle;
     # the Nix darwin sandbox refuses to exec it, so cargo test aborts with
     # EPERM before the binary runs. Strip it — tests don't need the bundle.
     substituteInPlace .cargo/config.toml \
-      --replace-fail 'runner = "scripts/cargo-run-macos.sh"' ""
+      --replace-fail 'runner = ".cargo/run-macos.sh"' ""
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # The test hardcodes /bin/ps, which the sandbox does not expose.
+    substituteInPlace crates/openlogi-agent/src/binary_watch/relaunch.rs \
+      --replace-fail '"/bin/ps"' '"${lib.getExe' ps "ps"}"'
   '';
 
   nativeBuildInputs = [
@@ -91,17 +90,42 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [
     "--package=openlogi"
-    "--package=openlogi-gui"
+    "--package=openlogi-desktop"
     "--package=openlogi-agent"
+    "--package=openlogi-overlay"
   ];
 
-  cargoTestFlags = [ "--workspace" ];
+  # xtask is upstream's release tooling; its tests shell out to git.
+  cargoTestFlags = [
+    "--workspace"
+    "--exclude=xtask"
+  ];
+
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [ ps ];
+
+  # Flow tests exchange QUIC packets over loopback.
+  __darwinAllowLocalNetworking = true;
+
+  sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    ; Hook tests create CoreGraphics events; activity tests subscribe to powerd.
+    (allow mach-lookup
+      (global-name "com.apple.windowserver.active")
+      (global-name "com.apple.PowerManagement.control"))
+
+    ; Keyboard-layout tests read the layouts shipped with macOS.
+    (allow file-read* (subpath "/System/Library/Keyboard Layouts"))
+  '';
+
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Dual-stack QUIC handshakes time out on Darwin CI.
+    "--skip=an_ipv6_wildcard_endpoint_takes_ipv4_and_ipv6_peers"
+  ];
 
   buildFeatures = lib.optionals stdenv.hostPlatform.isDarwin [
     "gpui_platform/runtime_shaders"
   ];
 
-  env.OPENLOGI_THEMES_DIR = "${gpuiComponentThemes}/themes";
+  env.OPENLOGI_THEMES_DIR = "${gpuiKitThemes}/themes";
 
   installPhase = ''
     runHook preInstall
@@ -109,42 +133,50 @@ rustPlatform.buildRustPackage (finalAttrs: {
     release_target="target/${stdenv.hostPlatform.rust.cargoShortTarget}/release"
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mv "$release_target/openlogi-gui" target/release/openlogi-gui
+    mv "$release_target/openlogi-desktop" target/release/openlogi-desktop
 
-    pushd crates/openlogi-gui
+    pushd crates/openlogi-desktop
     export CARGO_BUNDLE_SKIP_BUILD=true
-    app_path=$(cargo bundle --release | xargs)
+    app_path=$(cargo bundle --release --format osx | xargs)
     popd
 
     mkdir -p "$out/Applications" "$out/bin"
     mv "$app_path" "$out/Applications/"
 
-    # The GUI can only auto-start the agent from a login-item helper nested in
-    # its own bundle, resolved relative to its own executable (the layout
-    # upstream's `xtask macos bundle` assembles for the DMG).
-    helper="$out/Applications/OpenLogi.app/Contents/Library/LoginItems/OpenLogiAgent.app"
-
     install -Dm755 "$release_target/openlogi" "$out/bin/openlogi"
-    install -Dm755 "$release_target/openlogi-agent" "$helper/Contents/MacOS/openlogi-agent"
-    ln -s "$helper/Contents/MacOS/openlogi-agent" "$out/bin/openlogi-agent"
 
-    # Upstream's own packaging inputs, installed verbatim rather than
-    # re-authored here (they are what `xtask macos bundle` puts in the DMG).
-    install -Dm644 crates/openlogi-gui/bundle/agent-release/Info.plist \
-      "$helper/Contents/Info.plist"
+    # The GUI can only auto-start the agent and the Actions Ring overlay from
+    # login-item helpers nested in its own bundle, resolved relative to its own
+    # executable (the layout upstream's `xtask macos bundle` assembles for the
+    # DMG). Info.plist and icon are upstream's own packaging inputs, installed
+    # verbatim rather than re-authored here.
+    installHelper() {
+      local name="$1" binary="$2" plist="$3"
+      local helper="$out/Applications/OpenLogi.app/Contents/Library/LoginItems/$name.app"
+
+      install -Dm755 "$release_target/$binary" "$helper/Contents/MacOS/$binary"
+      ln -s "$helper/Contents/MacOS/$binary" "$out/bin/$binary"
 
-    # The plist ships a 0.0.0 version sentinel (xtask stamps it at bundle
-    # time); stamp the package version instead.
-    substituteInPlace "$helper/Contents/Info.plist" \
-      --replace-fail "<string>0.0.0</string>" "<string>${finalAttrs.version}</string>"
+      install -Dm644 "crates/openlogi-desktop/bundle/$plist/Info.plist" \
+        "$helper/Contents/Info.plist"
 
-    install -Dm644 crates/openlogi-gui/icon/AppIcon.icns \
-      "$helper/Contents/Resources/AppIcon.icns"
+      # The plist ships a 0.0.0 version sentinel (xtask stamps it at bundle
+      # time); stamp the package version instead.
+      substituteInPlace "$helper/Contents/Info.plist" \
+        --replace-fail "<string>0.0.0</string>" "<string>${finalAttrs.version}</string>"
+
+      install -Dm644 crates/openlogi-desktop/icon/AppIcon.icns \
+        "$helper/Contents/Resources/AppIcon.icns"
+    }
+
+    installHelper "OpenLogi Agent" openlogi-agent agent-release
+    installHelper "OpenLogi Overlay" openlogi-overlay overlay-release
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm755 "$release_target/openlogi" "$out/bin/openlogi"
-    install -Dm755 "$release_target/openlogi-gui" "$out/bin/openlogi-gui"
+    install -Dm755 "$release_target/openlogi-desktop" "$out/bin/openlogi-desktop"
     install -Dm755 "$release_target/openlogi-agent" "$out/bin/openlogi-agent"
+    install -Dm755 "$release_target/openlogi-overlay" "$out/bin/openlogi-overlay"
 
     # Upstream's own packaging inputs, installed verbatim rather than
     # re-authored here (they are what the .deb/.rpm ship).
@@ -161,8 +193,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "ExecStart=/usr/bin/openlogi-agent" \
                      "ExecStart=$out/bin/openlogi-agent"
 
-    install -Dm644 design/icon/openlogi.png \
-      "$out/share/icons/hicolor/1024x1024/apps/openlogi.png"
+    for size in 16 32 48 64 128 256 512; do
+      install -Dm644 "design/icon/openlogi-$size.png" \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/openlogi.png"
+    done
   ''
   + ''
     runHook postInstall
@@ -171,16 +205,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # GPUI (Blade) dlopen()s its Vulkan/Wayland/GL backends at runtime, so they
   # are invisible to the linker and must be on the wrapper's search path.
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    wrapProgram "$out/bin/openlogi-gui" \
-      --suffix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath [
-          libGL
-          libxcb
-          libxkbcommon
-          vulkan-loader
-          wayland
-        ]
-      }"
+    for program in openlogi-desktop openlogi-overlay; do
+      wrapProgram "$out/bin/$program" \
+        --suffix LD_LIBRARY_PATH : "${
+          lib.makeLibraryPath [
+            libGL
+            libxcb
+            libxkbcommon
+            vulkan-loader
+            wayland
+          ]
+        }"
+    done
   '';
 
   doInstallCheck = true;
