From: "nikolaizombie1" <fabio.matos999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gslapper: init at 1.4.0
Date: Sat, 24 Jan 2026 12:55:04 +0000
Message-ID: <483358.patch.63e4ae8b5476@nixpkgs.nixlore.dev>
In-Reply-To: <483358@nixpkgs.nixlore.dev>
References: <483358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483358/commits/63e4ae8b5476b24c40401c5da878639a5f6bdd9b
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gslapper/package.nix | 82 ++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/gs/gslapper/package.nix

diff --git a/pkgs/by-name/gs/gslapper/package.nix b/pkgs/by-name/gs/gslapper/package.nix
new file mode 100644
index 000000000000..66613e66bc5e
--- /dev/null
+++ b/pkgs/by-name/gs/gslapper/package.nix
@@ -0,0 +1,82 @@
+{
+  meson,
+  pkg-config,
+  wayland-protocols,
+  wayland,
+  egl-wayland,
+  libglvnd,
+  gst_all_1,
+  systemd,
+  wayland-scanner,
+  ninja,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  lib,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gslapper";
+  version = "v1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "Nomadcxx";
+    repo = "gSlapper";
+    tag = finalAttrs.version;
+    hash = "sha256-+FcKKp73Ooq+IB6wpLOoVSkS52AmNox9KbKtexH9PIo=";
+  };
+
+  nativeBuildInputs = [
+    wayland-protocols
+    egl-wayland
+    libglvnd
+    systemd
+    wayland-scanner
+    wayland
+    wrapGAppsHook4
+  ]
+  ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+  ]);
+
+  buildInputs = [
+    meson
+    pkg-config
+    wayland-protocols
+    wayland
+    egl-wayland
+    libglvnd
+    systemd
+    wayland-scanner
+    ninja
+  ]
+  ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+  ]);
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A wallpaper utility that handles static images and a huge number of video types via gstreamer.";
+    longDescription = ''
+      gSlapper is a wallpaper utility for Wayland that combines the best of
+      swww and mpvpaper by allowing both static and video wallpapers. It uses
+      GStreamer instead of libmpv making it more efficient and NVIDIA
+      friendly for Wayland.
+    '';
+    homepage = "https://github.com/Nomadcxx/gSlapper";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      nikolaizombie1
+    ];
+    mainProgram = "gslapper";
+    platforms = [ "x86_64-linux" ];
+  };
+})
