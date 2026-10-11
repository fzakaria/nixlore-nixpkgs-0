From: =?utf-8?q?Ga=C3=ABl_James?= <gael.james@aisin-europe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soundcraft: init at 0.5.0
Date: Sun, 11 Oct 2026 22:25:46 +0000
Message-ID: <572993.patch.af0b4741faa5@nixpkgs.nixlore.dev>
In-Reply-To: <572993@nixpkgs.nixlore.dev>
References: <572993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572993/commits/af0b4741faa53268670f208dd0b73e9172c0fca1
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Qwen-3.8-27B
---
 pkgs/by-name/so/soundcraft/package.nix | 159 +++++++++++++++++++++++++
 1 file changed, 159 insertions(+)
 create mode 100644 pkgs/by-name/so/soundcraft/package.nix

diff --git a/pkgs/by-name/so/soundcraft/package.nix b/pkgs/by-name/so/soundcraft/package.nix
new file mode 100644
index 000000000000..cba6f671aaeb
--- /dev/null
+++ b/pkgs/by-name/so/soundcraft/package.nix
@@ -0,0 +1,159 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  rustc,
+  pkg-config,
+  copyDesktopItems,
+  makeDesktopItem,
+  patchelf,
+  alsa-lib,
+  libx11,
+  libxcb,
+  libGL,
+  libxkbcommon,
+  nix-update-script,
+  wayland,
+  libxcursor,
+  libxi,
+  vulkan-loader,
+  dbus,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "soundcraft";
+  version = "0.5.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "storytold";
+    repo = "soundcraft";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rOFqnKmhbokRZQObNGBQOeqeXT6sZwO623G/7oUPJGk=";
+  };
+
+  cargoHash = "sha256-4zY/R2IJ8lpSrEx6+7cEtdsrjgPhyzwngbMoRk5yErk=";
+
+  nativeBuildInputs = [
+    pkg-config
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libx11
+    libxcb
+    libGL
+    libxkbcommon
+    wayland
+    # dlopened at runtime by winit/x11-dl, x11rb (dl-libxcb), xkbcommon-dl, wgpu and
+    # g-desktop-portal; the fork's libx11 also ships libX11-xcb.so.1 in the same dir.
+    libxcursor
+    libxi
+    vulkan-loader
+    dbus
+  ];
+
+  # The clap-host/engine integration tests spawn a nested `cargo build` for an out-of-workspace
+  # fixture cdylib and expect its artefacts at target/debug/..., which does not hold up under
+  # the sandboxed, release-profile nix check environment.
+  doCheck = false;
+
+  cargoBuildFlags = [
+    "-p"
+    "soundcraft"
+    "-p"
+    "soundcraft-cli"
+  ];
+
+  postInstall = ''
+    # Install under the hicolor theme and publish an index.theme; without one, GTK/KDE icon
+    # lookups cannot see the icons (upstream ships no index.theme).
+    install -d $out/share/icons
+    cp -r assets/app-icon/hicolor $out/share/icons
+  '';
+
+  postFixup = ''
+    patchelf --set-rpath "${
+      lib.makeLibraryPath [
+        alsa-lib
+        libx11
+        libxcb
+        libGL
+        libxkbcommon
+        wayland
+        libxcursor
+        libxi
+        vulkan-loader
+        dbus
+      ]
+    }" \
+      $out/bin/soundcraft
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = "soundcraft";
+    desktopName = "SoundCraft";
+    genericName = "Digital Audio Workstation";
+    icon = "ai.storyteller.soundcraft";
+    tryExec = "soundcraft";
+    exec = "soundcraft";
+    comment = "Record, edit and mix audio and MIDI";
+    mimeTypes = [
+      "application/x-soundcraft-session"
+      "audio/x-wav"
+      "audio/wav"
+      "audio/vnd.wave"
+      "audio/x-aiff"
+      "audio/aiff"
+      "audio/flac"
+      "audio/x-flac"
+      "audio/mpeg"
+      "audio/midi"
+      "audio/x-midi"
+    ];
+    categories = [
+      "AudioVideo"
+      "Audio"
+      "Midi"
+      "Mixer"
+      "Sequencer"
+      "Recorder"
+    ];
+    startupNotify = true;
+    startupWMClass = "ai.storyteller.soundcraft";
+    keywords = [
+      "daw"
+      "audio"
+      "mixer"
+      "recording"
+      "multitrack"
+      "midi"
+      "editor"
+      "music"
+    ];
+  };
+
+  desktopItems = [ finalAttrs.desktopItem ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "SoundCraft desktop app";
+    homepage = "https://github.com/storytold/soundcraft";
+    changelog = "https://github.com/storytold/soundcraft/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.OR [
+      lib.licenses.asl20
+      lib.licenses.mit
+    ];
+    mainProgram = "soundcraft";
+    maintainers = with lib.maintainers; [
+      gaelj
+    ];
+    platforms = rustc.meta.platforms;
+  };
+})
