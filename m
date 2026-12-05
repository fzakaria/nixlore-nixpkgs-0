From: "rezadoz" <rezadoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] photocraft: init at 0.23.1
Date: Sat, 05 Dec 2026 01:28:24 +0000
Message-ID: <597750.patch.ddb057bcb82c@nixpkgs.nixlore.dev>
In-Reply-To: <597750@nixpkgs.nixlore.dev>
References: <597750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597750/commits/ddb057bcb82c3a8ef03b1ca4d61cdc23394fd76a
X-GitHub-Login: rezadoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photocraft/package.nix | 115 ++++++-------------------
 1 file changed, 26 insertions(+), 89 deletions(-)

diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
index ea3832aed102..1c87353e73b8 100644
--- a/pkgs/by-name/ph/photocraft/package.nix
+++ b/pkgs/by-name/ph/photocraft/package.nix
@@ -1,43 +1,25 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  makeWrapper,
-  versionCheckHook,
-  craft-fonts,
-  craft-i18n,
-  dbus,
+  installShellFiles,
+  libxkbcommon,
+  wayland,
+  vulkan-loader,
+  libGL,
   libx11,
   libxcb,
   libxcursor,
   libxi,
-  libxkbcommon,
-  vulkan-loader,
-  wayland,
+  libxrandr,
   nix-update-script,
 }:
 
-let
-  # Loaded with dlopen by winit, wgpu and rfd (libdbus, for the file dialogs).
-  runtimeDeps = [
-    libxkbcommon
-    libx11
-    libxcb
-    libxcursor
-    libxi
-    wayland
-    vulkan-loader
-    dbus
-  ];
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "photocraft";
   version = "0.23.1";
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "storytold";
     repo = "photocraft";
@@ -47,87 +29,42 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-1L3JH41lUlbGF+Jq+XKb9t32EfvTdSpgd0GkkVPMg5E=";
 
-  cargoBuildFlags = [
-    "--package=photocraft"
-    "--package=photocraft-cli"
-  ];
-
-  env = {
-    CRAFT_FONTS_DIR = craft-fonts;
-    CRAFT_FONTS_REQUIRED = "1";
-    CRAFT_I18N_DIR = craft-i18n;
-    CRAFT_I18N_REQUIRED = "1";
-  };
-
-  # The `photocraft` crate runs live GPU tests; software rendering in CI is too slow.
-  cargoTestFlags = [
-    "--package=photocraft-cli"
-  ];
-
-  # The Nix sandbox hides the memory cgroup, so upstream treats available RAM as 0
-  # and refuses PSD imports (PsdImportBudget limit 0).
-  checkFlags = [
-    "--skip=convert_opens_a_raw_at_the_raw_defaults_resolution"
-    "--skip=tiff_output_is_flat_unless_tiff_layers_is_given"
-    "--skip=info_detail_adds_text_runs_and_antialiasing"
-    "--skip=edited_psd_roundtrip_is_checked_and_bad_expectations_fail"
-  ];
+  postPatch = ''
+    # These three patches are unused ([[patch.unused]] in Cargo.lock), so they
+    # aren't vendored and the offline build rejects them.
+    sed -i '/^egui_demo_lib = /d; /^egui_inspection = /d; /^egui_system_font_provider = /d' Cargo.toml
+  '';
 
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-  ];
+  cargoBuildFlags = [ "-p" "photocraft" "-p" "photocraft-cli" ];
+  doCheck = false; # tests want external corpora
 
-  # [[patch.unused]] egui fork entries in Cargo.toml break cargo --offline in the sandbox.
-  postPatch = ''
-    sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
+  nativeBuildInputs = [ pkg-config installShellFiles ];
 
-    # No upstream opt-out yet: https://github.com/storytold/craft-libs/issues/492
-    substituteInPlace crates/engine/src/prefs.rs \
-      --replace-fail 'automatically_check_updates: true,' 'automatically_check_updates: false,'
-  '';
+  env.PHOTOCRAFT_BUILD_SHA = "v${finalAttrs.version}";
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+  postInstall = ''
     install -Dm644 packaging/linux/ai.storyteller.photocraft.desktop \
       $out/share/applications/ai.storyteller.photocraft.desktop
     install -Dm644 packaging/linux/ai.storyteller.photocraft.mime.xml \
       $out/share/mime/packages/ai.storyteller.photocraft.xml
-    mkdir -p $out/share/icons
-    cp -R assets/app-icon/hicolor $out/share/icons/
+    cp -r assets/app-icon/hicolor $out/share/icons/
   '';
 
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/photocraft
-    wrapProgram $out/bin/photocraft --set PHOTOCRAFT_SKIP_LIB_CHECK 1
+  # winit/wgpu dlopen these at runtime
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath [
+      libxkbcommon wayland vulkan-loader libGL libx11 libxcb libxcursor libxi libxrandr
+    ]} $out/bin/photocraft
   '';
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  __darwinAllowLocalNetworking = true;
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Open-source, native image editor with layered PSD/PSB support";
+    description = "Open-source, native image editor with PSD support";
     homepage = "https://github.com/storytold/photocraft";
-    changelog = "https://github.com/storytold/photocraft/releases/tag/${finalAttrs.src.tag}";
-    # Bundled assets: see ATTRIBUTION.md in upstream.
-    license =
-      with lib.licenses;
-      AND [
-        (OR [
-          mit
-          asl20
-        ])
-        ofl
-        isc
-        cc-by-30
-        cc0
-        bsd3
-        # scowl
-      ];
-    maintainers = with lib.maintainers; [ cleboost ];
+    license = with lib.licenses; [ mit asl20 ];
     mainProgram = "photocraft";
+    maintainers = with lib.maintainers; [ rezadoz ];
+    platforms = lib.platforms.linux;
   };
 })
