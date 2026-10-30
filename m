From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] horizon-launcher: init at 0.2.67
Date: Fri, 30 Oct 2026 14:44:41 +0000
Message-ID: <580999.patch.2ed20f230d72@nixpkgs.nixlore.dev>
In-Reply-To: <580999@nixpkgs.nixlore.dev>
References: <580999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580999/commits/2ed20f230d72a3d723965610e2c9608bb81fc46e
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/horizon-launcher/package.nix | 177 +++++++++++++++++++
 1 file changed, 177 insertions(+)
 create mode 100644 pkgs/by-name/ho/horizon-launcher/package.nix

diff --git a/pkgs/by-name/ho/horizon-launcher/package.nix b/pkgs/by-name/ho/horizon-launcher/package.nix
new file mode 100644
index 000000000000..e28cc18c7356
--- /dev/null
+++ b/pkgs/by-name/ho/horizon-launcher/package.nix
@@ -0,0 +1,177 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitLab,
+  pkg-config,
+  makeWrapper,
+  buildFHSEnv,
+  jdk25,
+  openssl,
+  alsa-lib,
+  udev,
+  fontconfig,
+  freetype,
+  libGL,
+  libxcb,
+  libxkbcommon,
+  vulkan-loader,
+  wayland,
+}:
+
+let
+  unwrapped = rustPlatform.buildRustPackage (finalAttrs: {
+    pname = "horizon-launcher-unwrapped";
+    version = "0.2.87";
+
+    __structuredAttrs = true;
+
+    env = {
+      # launcher/Cargo.toml is not bumped every release; CI sets these at compile time (launcher.yml).
+      HORIZON_LAUNCHER_VERSION = finalAttrs.version;
+      HORIZON_LAUNCHER_TAG = "launcher@${finalAttrs.version}";
+      # Public Azure app id (docs/microsoft-account.md); empty build cannot sign in to Microsoft.
+      HORIZON_MSA_CLIENT_ID = "331e08f8-172d-43b9-835a-3108c2fcdbf3";
+    };
+
+    src = fetchFromGitLab {
+      owner = "horizon-rust";
+      repo = "horizon";
+      tag = "launcher@${finalAttrs.version}";
+      hash = "sha256-vOUyT+ujaEpHPUK7t8xICuXsIEoQv3ENxIp14m1tmaw=";
+    };
+
+    cargoRoot = "launcher";
+    buildAndTestSubdir = "launcher";
+
+    cargoHash = "sha256-/G8XR0GHfeIeD0liU6XqfmimWF9gwJG6ftliyVu+6sY=";
+
+    nativeBuildInputs = [
+      pkg-config
+      makeWrapper
+    ];
+
+    buildInputs = [
+      alsa-lib
+      udev
+      fontconfig
+      freetype
+      libGL
+      libxcb
+      libxkbcommon
+      openssl
+      vulkan-loader
+      wayland
+    ];
+
+    doCheck = false;
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm755 target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/horizon-launcher $out/bin/horizon-launcher
+
+      mkdir -p $out/share/icons
+      cp -r packaging/icons/hicolor $out/share/icons/
+      install -Dm644 -t $out/share/applications packaging/linux/horizon-launcher.desktop packaging/linux/horizon.desktop
+
+      wrapProgram $out/bin/horizon-launcher \
+        --set-default HORIZON_TELEMETRY_URL off \
+        --set-default HORIZON_LAUNCHER_NO_SELF_UPDATE 1 \
+        --prefix PATH : ${lib.makeBinPath [ jdk25 ]} \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
+
+      runHook postInstall
+    '';
+
+    doInstallCheck = true;
+    installCheckPhase = ''
+      runHook preInstallCheck
+      $out/bin/horizon-launcher --version
+      runHook postInstallCheck
+    '';
+
+    passthru.upstreamTag = finalAttrs.src.tag;
+
+    meta = {
+      description = "Launcher for Horizon, an unofficial native Minecraft: Java Edition 26.3 client";
+      longDescription = ''
+        Horizon is Minecraft: Java Edition 26.3 rewritten in Rust. This launcher
+        downloads Horizon nightlies, prepares game resources from your own legally
+        obtained copy of Minecraft, and starts the client.
+
+        Not an official Minecraft product. Not approved by or associated with
+        Mojang or Microsoft. Horizon contains no Minecraft code, assets or data.
+      '';
+      homepage = "https://playhorizon.dev";
+      changelog = "https://github.com/horizon-rust/horizon/releases/tag/${finalAttrs.src.tag}";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ cleboost ];
+      mainProgram = "horizon-launcher";
+      platforms = lib.platforms.linux;
+    };
+  });
+in
+buildFHSEnv {
+  pname = "horizon-launcher";
+  inherit (unwrapped) version meta;
+
+  targetPkgs =
+    pkgs:
+    [
+      unwrapped
+      jdk25
+    ]
+    ++ (with pkgs; [
+      alsa-lib
+      alsa-plugins
+      pipewire
+      libpulseaudio
+      udev
+      libGL
+      vulkan-loader
+      wayland
+      libxkbcommon
+      libx11
+      libxcb
+      libxcursor
+      libxi
+      libxrandr
+      fontconfig
+      freetype
+      openssl
+      zlib
+      xdg-utils
+      stdenv.cc.cc.lib
+      # native mod toolchain
+      stdenv.cc
+      pkg-config
+      alsa-lib.dev
+      udev.dev
+      openssl.dev
+      gnumake
+      git
+    ]);
+
+  extraOutputsToInstall = [ "dev" ];
+
+  profile = ''
+    export HORIZON_LAUNCHER_NO_SELF_UPDATE=1
+    export HORIZON_LAUNCHER_DESKTOP_EXEC=''${HORIZON_LAUNCHER_DESKTOP_EXEC:-horizon-launcher}
+    export JAVA_HOME=${jdk25.home}
+    export ALSA_PLUGIN_DIR=/usr/lib/alsa-lib
+    export PKG_CONFIG_PATH=/usr/lib/pkgconfig:/usr/share/pkgconfig
+  '';
+
+  runScript = "horizon-launcher";
+
+  extraInstallCommands = ''
+    mkdir -p $out/share
+    ln -s ${unwrapped}/share/applications $out/share/applications
+    ln -s ${unwrapped}/share/icons $out/share/icons
+  '';
+
+  passthru = unwrapped.passthru // {
+    inherit unwrapped;
+  };
+}
