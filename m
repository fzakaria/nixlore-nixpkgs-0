From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhythia: init at 0-oct31-2024
Date: Tue, 28 Oct 2025 19:03:58 +0000
Message-ID: <456538.patch.d2a3d81592b9@nixpkgs.nixlore.dev>
In-Reply-To: <456538@nixpkgs.nixlore.dev>
References: <456538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456538/commits/d2a3d81592b98b0a7d4c1b502efc58bc8e3d79e8
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/rh/rhythia/export_presets.cfg |  24 ++++
 pkgs/by-name/rh/rhythia/package.nix        | 127 +++++++++++++++++++++
 2 files changed, 151 insertions(+)
 create mode 100644 pkgs/by-name/rh/rhythia/export_presets.cfg
 create mode 100644 pkgs/by-name/rh/rhythia/package.nix

diff --git a/pkgs/by-name/rh/rhythia/export_presets.cfg b/pkgs/by-name/rh/rhythia/export_presets.cfg
new file mode 100644
index 000000000000..71e2689864e4
--- /dev/null
+++ b/pkgs/by-name/rh/rhythia/export_presets.cfg
@@ -0,0 +1,24 @@
+[preset.0]
+
+name="Linux/X11"
+platform="Linux/X11"
+runnable=true
+custom_features=""
+export_filter="all_resources"
+include_filter=""
+exclude_filter=""
+export_path="export/Rhythia.x86_64"
+script_export_mode=1
+script_encryption_key=""
+
+[preset.0.options]
+
+custom_template/debug=""
+custom_template/release=""
+binary_format/64_bits=true
+binary_format/embed_pck=false
+texture_format/bptc=false
+texture_format/s3tc=true
+texture_format/etc=false
+texture_format/etc2=false
+texture_format/no_bptc_fallbacks=true
diff --git a/pkgs/by-name/rh/rhythia/package.nix b/pkgs/by-name/rh/rhythia/package.nix
new file mode 100644
index 000000000000..90b19b185788
--- /dev/null
+++ b/pkgs/by-name/rh/rhythia/package.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  copyDesktopItems,
+  makeDesktopItem,
+  nix-update-script,
+  alsa-lib,
+  godot3-export-templates,
+  godot3-headless,
+  libGL,
+  libX11,
+  libXcursor,
+  libXext,
+  libXi,
+  libXinerama,
+  libXrandr,
+  libXrender,
+  SDL2,
+  udev,
+}:
+let
+  tag = "oct31-2024";
+  version = "0-${tag}";
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit version;
+  pname = "rhythia";
+
+  src = fetchFromGitHub {
+    inherit tag;
+    owner = "David20122";
+    repo = "sound-space-plus";
+    hash = "sha256-HI4WWJbNY0RyG3ORP/jY3YaXTBSODHq1ZijxYmeoNkY=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    godot3-headless
+  ];
+
+  buildInputs = [
+    SDL2
+    libGL
+    libX11
+    libXcursor
+    libXext
+    libXi
+    libXinerama
+    libXrandr
+    libXrender
+  ];
+
+  runtimeDependencies = [
+    alsa-lib
+    udev
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "rhythia";
+      desktopName = "Rhythia";
+      genericName = finalAttrs.meta.description;
+      comment = finalAttrs.meta.description;
+      icon = "rhythia";
+      exec = "rhythia";
+      categories = [ "Game" ];
+      keywords = [
+        "sound"
+        "space"
+        "plus"
+        "rhythm"
+      ];
+      singleMainWindow = true;
+      terminal = false;
+      prefersNonDefaultGPU = true;
+    })
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    export HOME=$TMPDIR
+
+    mkdir -p $HOME/.local/share/godot
+    ln -s ${godot3-export-templates}/share/godot/templates $HOME/.local/share/godot
+
+    cp ${./export_presets.cfg} ./export_presets.cfg
+
+    mkdir -p addons/discord_game_sdk/bin/x86_64/
+    cp addons/discord_game_sdk/*.so addons/discord_game_sdk/bin/x86_64/
+
+    mkdir -p $out/share/rhythia
+    godot3-headless --export "Linux/X11" $out/share/rhythia/rhythia
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    ln -s $out/share/rhythia/rhythia $out/bin/
+
+    install -Dm644 assets/images/branding/icon.png $out/share/pixmaps/rhythia.png
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rhythm-based aim game";
+    homepage = "https://www.rhythia/";
+    license = with lib.licenses; [
+      mit # The game itself
+      unfree # Discord Game SDK
+    ];
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "rhythia";
+  };
+})
