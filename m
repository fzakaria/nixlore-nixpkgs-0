From: "Tomasz Feliksik" <tomasz.feliksik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openlogi: add Linux support
Date: Sun, 09 Aug 2026 16:35:41 +0000
Message-ID: <550846.patch.99b62438721e@nixpkgs.nixlore.dev>
In-Reply-To: <550846@nixpkgs.nixlore.dev>
References: <550846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550846/commits/99b62438721eae22ef500d4130fd942d4dd62bb8
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has shipped Linux .deb/.rpm artifacts since 0.6.19, and 0.6.20 fixed
the startup panic that made the GUI unusable there (a RefCell double-borrow
when the theme was applied from inside the XDG portal appearance callback,
AprilNEA/OpenLogi#337). 0.6.21 added a Linux client-side titlebar. The build
needs no patching, only the GPUI runtime dependencies and packaging.

Three binaries on Linux rather than two: openlogi-agent is the daemon the GUI
talks to over agent.sock for device control.

The udev rule, desktop entry and systemd user unit are installed from
packaging/linux/ in the source tree rather than authored here — they are the
same files upstream feeds to nfpm for the .deb. Only the unit is touched, to
rewrite its hardcoded /usr/bin ExecStart to the store path (upstream's
install.sh does the same for a custom PREFIX).

GPUI (Blade) dlopen()s its Vulkan/Wayland/GL backends, so they are invisible
to the linker and the GUI needs a wrapper to find them at runtime.

Darwin is untouched: same two binaries, same cargo-bundle installPhase.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/op/openlogi/package.nix | 80 ++++++++++++++++++++++++++--
 1 file changed, 77 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
index 6b500719483c..1d3d98309e70 100644
--- a/pkgs/by-name/op/openlogi/package.nix
+++ b/pkgs/by-name/op/openlogi/package.nix
@@ -4,8 +4,18 @@
   rustPlatform,
   fetchFromGitHub,
   cargo-bundle,
+  fontconfig,
+  freetype,
+  libGL,
+  libxcb,
+  libxkbcommon,
+  makeBinaryWrapper,
   nix-update-script,
+  openssl,
+  pkg-config,
   versionCheckHook,
+  vulkan-loader,
+  wayland,
 }:
 
 let
@@ -59,13 +69,33 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    cargo-bundle
     rustPlatform.bindgenHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    cargo-bundle
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    makeBinaryWrapper
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    fontconfig
+    freetype
+    libGL
+    libxcb
+    libxkbcommon
+    openssl
+    vulkan-loader
+    wayland
   ];
 
   cargoBuildFlags = [
     "--package=openlogi"
     "--package=openlogi-gui"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "--package=openlogi-agent"
   ];
 
   cargoTestFlags = [ "--workspace" ];
@@ -80,6 +110,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     runHook preInstall
 
     release_target="target/${stdenv.hostPlatform.rust.cargoShortTarget}/release"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     mv "$release_target/openlogi-gui" target/release/openlogi-gui
 
     pushd crates/openlogi-gui
@@ -90,10 +122,49 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mkdir -p "$out/Applications" "$out/bin"
     mv "$app_path" "$out/Applications/"
     install -Dm755 "$release_target/openlogi" "$out/bin/openlogi"
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm755 "$release_target/openlogi" "$out/bin/openlogi"
+    install -Dm755 "$release_target/openlogi-gui" "$out/bin/openlogi-gui"
+    install -Dm755 "$release_target/openlogi-agent" "$out/bin/openlogi-agent"
+
+    # Upstream's own packaging inputs, installed verbatim rather than
+    # re-authored here (they are what the .deb/.rpm ship).
+    install -Dm644 packaging/linux/udev/70-openlogi.rules \
+      "$out/lib/udev/rules.d/70-openlogi.rules"
+    install -Dm644 packaging/linux/desktop/openlogi.desktop \
+      "$out/share/applications/openlogi.desktop"
+    install -Dm644 packaging/linux/systemd/openlogi-agent.service \
+      "$out/share/systemd/user/openlogi-agent.service"
+
+    # The unit hardcodes /usr/bin (upstream's install.sh rewrites it for a
+    # custom PREFIX); point it at the store path instead.
+    substituteInPlace "$out/share/systemd/user/openlogi-agent.service" \
+      --replace-fail "ExecStart=/usr/bin/openlogi-agent" \
+                     "ExecStart=$out/bin/openlogi-agent"
+
+    install -Dm644 design/icon/openlogi.png \
+      "$out/share/icons/hicolor/1024x1024/apps/openlogi.png"
+  ''
+  + ''
     runHook postInstall
   '';
 
+  # GPUI (Blade) dlopen()s its Vulkan/Wayland/GL backends at runtime, so they
+  # are invisible to the linker and must be on the wrapper's search path.
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram "$out/bin/openlogi-gui" \
+      --suffix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libGL
+          libxcb
+          libxkbcommon
+          vulkan-loader
+          wayland
+        ]
+      }"
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
@@ -110,6 +181,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     mainProgram = "openlogi";
     maintainers = with lib.maintainers; [ imcvampire ];
-    platforms = lib.platforms.darwin;
+    platforms = lib.platforms.darwin ++ [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
   };
 })
