From: "Aram Panasenco" <panasenco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] picasim: init at 1.4.0 R/C flight simulator by Rowlhouse. The upstream license is PolyForm
Date: Sun, 05 Jul 2026 04:43:02 +0000
Message-ID: <538579.patch.f87824b975ed@nixpkgs.nixlore.dev>
In-Reply-To: <538579@nixpkgs.nixlore.dev>
References: <538579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538579/commits/f87824b975edc15742d0c6c47dd7802da4c5fbe5
X-GitHub-Login: panasenco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noncommercial 1.0.0, which has no entry in lib.licenses, so lib.licenses.unfree is used instead.

Pinned to the Linux-platform merge commit 5b2c5871 rather than the v1.4.0 git tag (a1561069): the tag sits on a diverged line that lacks source/PicaSim/Platform/PlatformSDL.cpp and the Linux packaging script, so the Linux build assumptions don't apply there. Upstream self-IDs as Version 1.4.0 (VERSIONS.txt) at this commit too.

Vendored submodules (SDL2, SDL2_net, openal-soft, imgui, stb, glm) are kept via fetchSubmodules=true — upstream builds them in-tree and has no find_package(SDL2) path. VR is forced off (find_package(OpenXR) would fail without an OpenXR input). The runtime wrapper chdir's into $out so the app resolves its SystemData/... relative paths. A freedesktop launcher and 512x512 hicolor icon ship via makeDesktopItem + copyDesktopItems.

Assisted-by: pi-coding-agent with GLM 5.2
---
 pkgs/by-name/pi/picasim/package.nix | 147 ++++++++++++++++++++++++++++
 1 file changed, 147 insertions(+)
 create mode 100644 pkgs/by-name/pi/picasim/package.nix

diff --git a/pkgs/by-name/pi/picasim/package.nix b/pkgs/by-name/pi/picasim/package.nix
new file mode 100644
index 000000000000..fd78aa412bc5
--- /dev/null
+++ b/pkgs/by-name/pi/picasim/package.nix
@@ -0,0 +1,147 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  ninja,
+  pkg-config,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  libGL,
+  mesa,
+  libglvnd,
+  libx11,
+  libxext,
+  libxrandr,
+  libxcursor,
+  libxi,
+  libxfixes,
+  alsa-lib,
+  pulseaudio,
+  wayland,
+  libxkbcommon,
+  dbus,
+  udev,
+  libdecor,
+  wayland-scanner,
+}:
+
+stdenv.mkDerivation {
+  pname = "picasim";
+  version = "1.4.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  enableParallelBuilding = true;
+
+  # The Linux platform support lives on a branch that was never re-tagged.
+  # Upstream's `v1.4.0` git tag (a1561069, 2026-02-18) is on a diverged line
+  # that lacks `source/PicaSim/Platform/PlatformSDL.cpp` and
+  # `linux_create_appimage.sh`, so the entire Linux build below would not even
+  # apply. The Linux-capable tree is the "add-linux-platform" PR #8 merge at
+  # 5b2c5871 (2026-05-16); upstream self-IDs as "Version 1.4.0" (VERSIONS.txt)
+  # at this commit too, hence `version = "1.4.0"`.
+  src = fetchFromGitHub {
+    owner = "Rowlhouse";
+    repo = "PicaSim";
+    rev = "5b2c5871b82aecae4ae6293b862f31600a6a949c";
+    fetchSubmodules = true;
+    hash = "sha256-e9pTRStP1wvhwthwnYdAcvgb565D6VWKfNDZnuXadE0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    makeBinaryWrapper
+    copyDesktopItems
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    libGL
+    mesa
+    libglvnd
+    libx11
+    libxext
+    libxrandr
+    libxcursor
+    libxi
+    libxfixes
+    alsa-lib
+    pulseaudio
+    wayland
+    libxkbcommon
+    dbus
+    udev
+    libdecor
+  ];
+
+  cmakeFlags = [
+    # Upstream's Linux-desktop default builds VR support, which then calls
+    # find_package(OpenXR CONFIG REQUIRED) — no OpenXR input → build fails.
+    "-DPICASIM_ENABLE_VR=OFF"
+    # Vendored SDL2 Vulkan backend pulls khronos/vulkan.h which needs xcb/xcb.h;
+    # PicaSim is OpenGL-only.
+    "-DSDL_VULKAN=OFF"
+    # Vendored SDL2: skip the pipewire backend (no input).
+    "-DSDL_PIPEWIRE=OFF"
+    # Vendored openal-soft: ship no examples/tests.
+    "-DALSOFT_EXAMPLES=OFF"
+    "-DALSOFT_TESTS=OFF"
+
+    # For wayland support
+    "-DSDL_WAYLAND=ON"
+    "-DSDL_WAYLAND_SHARED=OFF"
+    "-DSDL_WAYLAND_LIBDECOR=ON"
+  ];
+
+  postPatch = ''
+    sed -i '/add_custom_command(TARGET PicaSim POST_BUILD/,/^    )/d' CMakeLists.txt
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cmake --install . --prefix "$out/opt/PicaSim"
+
+    makeBinaryWrapper "$out/opt/PicaSim/PicaSim" "$out/bin/picasim" \
+      --chdir "$out/opt/PicaSim"
+
+    install -Dm0644 $src/resources/IconFull.png $out/share/icons/hicolor/512x512/apps/picasim.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "picasim";
+      desktopName = "PicaSim";
+      comment = "R/C Flight Simulator";
+      exec = "picasim";
+      icon = "picasim";
+      categories = [
+        "Game"
+        "Simulation"
+      ];
+      terminal = false;
+    })
+  ];
+
+  meta = {
+    homepage = "https://rowlhouse.co.uk/PicaSim/";
+    description = "Flight simulator for radio-controlled planes";
+    longDescription = ''
+      PicaSim is a flight simulator for radio controlled aircraft.
+      At the moment it concentrates mainly on gliders, but it has a few other aircraft too.
+      The upstream license is PolyForm Noncommercial 1.0.0.
+    '';
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    mainProgram = "picasim";
+    maintainers = with lib.maintainers; [ panasenco ];
+  };
+}
