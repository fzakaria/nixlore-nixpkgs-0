From: "Sergio Idarraga Aguirre" <sergioidarraga2110@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cosmic-ext-camera: init at 1.12.0
Date: Sun, 06 Dec 2026 03:35:07 +0000
Message-ID: <598187.patch.6f10cb062330@nixpkgs.nixlore.dev>
In-Reply-To: <598187@nixpkgs.nixlore.dev>
References: <598187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598187/commits/6f10cb0623300e5fd2616836df107d4c8e3b017b
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Camera application for the COSMIC desktop environment, packaged with the
libcosmic app hook. It uses the system libcamera and GStreamer, and both
hashes were verified against a local build.

Assisted-by: pi (deepseek-flash)
---
 pkgs/by-name/co/cosmic-ext-camera/package.nix | 90 +++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-camera/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-camera/package.nix b/pkgs/by-name/co/cosmic-ext-camera/package.nix
new file mode 100644
index 000000000000..c6ef054a43dc
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-camera/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  libcosmicAppHook,
+  just,
+  pkg-config,
+  cmake,
+  nasm,
+  python3,
+  libcamera,
+  dav1d,
+  gst_all_1,
+  pipewire,
+  libxkbcommon,
+  wayland,
+  libinput,
+  udev,
+  seatd,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cosmic-ext-camera";
+  version = "1.12.0";
+
+  src = fetchFromGitHub {
+    owner = "cosmic-ext-orbit";
+    repo = "cosmic-ext-camera";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y8ACQDM+8OxJWCnM3eCA1TrQhwFaIIO6GDJA/IyJrvs=";
+  };
+
+  cargoHash = "sha256-0hcl7IvQ9ncidm1+hEt6TZ3mcvqohVR+8+6R0chzNaM=";
+
+  separateDebugInfo = true;
+  __structuredAttrs = true;
+
+  # The test binary needs a renderer it does not have here.
+  doCheck = false;
+
+  nativeBuildInputs = [
+    libcosmicAppHook
+    just
+    pkg-config
+    cmake
+    nasm
+    python3
+    rustPlatform.bindgenHook
+    wayland
+  ];
+
+  buildInputs = [
+    libcamera
+    dav1d
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    pipewire
+    libxkbcommon
+    libinput
+    udev
+    seatd
+  ];
+
+  dontUseJustBuild = true;
+  dontUseJustCheck = true;
+
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+    "--set"
+    "bin-src"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/camera"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Camera application for the COSMIC desktop environment";
+    homepage = "https://github.com/cosmic-ext-orbit/cosmic-ext-camera";
+    changelog = "https://github.com/cosmic-ext-orbit/cosmic-ext-camera/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.sergioia-dev ];
+    mainProgram = "camera";
+    platforms = lib.platforms.linux;
+  };
+})
