From: "SHADOW-x78" <107577376+shadow-x78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orbiscreen: init at 0.46.0
Date: Mon, 30 Nov 2026 02:27:00 +0000
Message-ID: <595330.patch.e8816100ec35@nixpkgs.nixlore.dev>
In-Reply-To: <595330@nixpkgs.nixlore.dev>
References: <595330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595330/commits/e8816100ec355b92f6de1d7e39a9381adabf9be6
X-GitHub-Login: shadow-x78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |   6 ++
 pkgs/by-name/or/orbiscreen/package.nix | 124 +++++++++++++++++++++++++
 2 files changed, 130 insertions(+)
 create mode 100644 pkgs/by-name/or/orbiscreen/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c76f61c3114f..76a3c0a21fc2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27348,6 +27348,12 @@
     githubId = 18403034;
     name = "Shaddy";
   };
+  shadow-x78 = {
+    email = "shadow.xox78@gmail.com";
+    github = "shadow-x78";
+    githubId = 107577376;
+    name = "shadow-x78";
+  };
   shadowapex = {
     email = "shadowapex@gmail.com";
     github = "ShadowApex";
diff --git a/pkgs/by-name/or/orbiscreen/package.nix b/pkgs/by-name/or/orbiscreen/package.nix
new file mode 100644
index 000000000000..3e06b177ef98
--- /dev/null
+++ b/pkgs/by-name/or/orbiscreen/package.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  qt6,
+  gst_all_1,
+  libxkbcommon,
+  wayland,
+  wayland-protocols,
+  libGL,
+  libxcb,
+  libdrm,
+  pipewire,
+  makeWrapper,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "orbiscreen";
+  version = "0.46.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "shadow-x78";
+    repo = "orbiscreen";
+    tag = "v0.46.0";
+    hash = "sha256-82Y32ZsmV48uED7oliKYAiYxuSCct8jKJXJvWRWsRC0=";
+  };
+
+  cargoHash = "sha256-DZU0TlNLNBVW4Tm7lvi8LXdNlI6C5ChkGdHbT/yDkH4=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    makeWrapper
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    gst_all_1.gst-libav
+    libxkbcommon
+    wayland
+    wayland-protocols
+    libGL
+    libxcb
+    libdrm
+    pipewire
+    qt6.qtbase
+    qt6.qtwayland
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    cargo build --release --workspace --locked
+    cmake -S gui -B build-gui -DCMAKE_BUILD_TYPE=Release
+    cmake --build build-gui -j"$NIX_BUILD_CORES"
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 target/release/orbiscreen "$out/bin/orbiscreen"
+    install -Dm755 build-gui/orbiscreen-gui "$out/bin/orbiscreen-gui"
+
+    install -d "$out/share/orbiscreen/client/fonts"
+    for file in index.html style.css app.js protocol.js annexb.js stats.js favicon.svg favicon.png apple-touch-icon.png; do
+      install -m644 "clients/web/$file" "$out/share/orbiscreen/client/$file"
+    done
+    install -m644 clients/web/fonts/*.ttf "$out/share/orbiscreen/client/fonts/"
+
+    install -Dm644 data/com.orbiscreen.host.desktop "$out/share/applications/com.orbiscreen.host.desktop"
+    install -Dm644 data/com.orbiscreen.host.metainfo.xml \
+      "$out/share/metainfo/com.orbiscreen.host.metainfo.xml"
+    install -Dm644 data/orbiscreen.svg "$out/share/icons/hicolor/scalable/apps/orbiscreen.svg"
+    for size in 16 22 24 32 48 64 128 256 512; do
+      install -Dm644 "gui/icons/''${size}x''${size}.png" \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/orbiscreen.png"
+      ln -sf orbiscreen.png "$out/share/icons/hicolor/''${size}x''${size}/apps/orbiscreen-gui.png"
+    done
+    ln -sf orbiscreen.svg "$out/share/icons/hicolor/scalable/apps/orbiscreen-gui.svg"
+    install -Dm644 data/99-orbiscreen-usb.rules "$out/lib/udev/rules.d/99-orbiscreen-usb.rules"
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/orbiscreen" \
+      --set ORBISCREEN_CLIENT_DIR "$out/share/orbiscreen/client" \
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${
+        lib.makeSearchPath "lib/gstreamer-1.0" [
+          gst_all_1.gstreamer
+          gst_all_1.gst-plugins-base
+          gst_all_1.gst-plugins-good
+          gst_all_1.gst-plugins-bad
+          gst_all_1.gst-plugins-ugly
+          gst_all_1.gst-libav
+        ]
+      }"
+  '';
+
+  qtWrapperArgs = [
+    "--set"
+    "ORBISCREEN_CLIENT_DIR"
+    "$out/share/orbiscreen/client"
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Turn Android devices into high-performance secondary monitors for Linux";
+    homepage = "https://orbiscreen.com";
+    changelog = "https://github.com/shadow-x78/orbiscreen/releases";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.shadow-x78 ];
+    platforms = platforms.linux;
+    mainProgram = "orbiscreen-gui";
+  };
+}
