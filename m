From: "HomieDerPrakti" <182787927+HomieDerPrakti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] skwd-paper-v2: init at 1.0.0-beta.26
Date: Fri, 23 Oct 2026 10:12:40 +0000
Message-ID: <577745.patch.81aead6bd8c7@nixpkgs.nixlore.dev>
In-Reply-To: <577745@nixpkgs.nixlore.dev>
References: <577745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577745/commits/81aead6bd8c73f23dccc48f555e04c7facd88dd6
X-GitHub-Login: HomieDerPrakti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skwd-paper-v2/package.nix | 157 ++++++++++++++++++++++
 1 file changed, 157 insertions(+)
 create mode 100644 pkgs/by-name/sk/skwd-paper-v2/package.nix

diff --git a/pkgs/by-name/sk/skwd-paper-v2/package.nix b/pkgs/by-name/sk/skwd-paper-v2/package.nix
new file mode 100644
index 000000000000..872c5fad96d3
--- /dev/null
+++ b/pkgs/by-name/sk/skwd-paper-v2/package.nix
@@ -0,0 +1,157 @@
+{
+  libglvnd,
+  libxkbcommon,
+  vulkan-loader,
+  vulkan-headers,
+  wayland,
+  wayland-protocols,
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+  python3,
+  bash,
+  pkg-config,
+  cmake,
+  git,
+  alsa-lib,
+  ffmpeg_9,
+  dav1d,
+  libyuv,
+  shaderc,
+  zlib,
+  libdrm,
+  libva-minimal,
+  libpulseaudio,
+  stdenv,
+  nix-update-script,
+  directx-shader-compiler,
+}:
+let
+  graphicsRuntime = [
+    libglvnd
+    libxkbcommon
+    vulkan-loader
+    wayland
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+  pname = "skwd-paper-v2";
+  version = "1.0.0-beta.26";
+
+  src = fetchFromGitHub {
+    owner = "liixini";
+    repo = "skwd-paper";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-hFNHfsfEREBD2dDTfdnADY93Q0u2DEDoOBtgAz5Ur5o=";
+  };
+  cargoHash = "sha256-pLEYnduGL553nEm1AUOlpqqr2GcwIGOb4ZBCYcON7hg=";
+  env.VULKAN_INCLUDE_DIR = "${vulkan-headers}/include";
+
+  postPatch = ''
+    substituteInPlace crates/paper-cli/src/server_tests.rs \
+      --replace-fail '#!/usr/bin/python3' '#!${python3}/bin/python3'
+    while IFS= read -r -d ""; do
+      substituteInPlace "$REPLY" --replace-quiet '#!/bin/sh' '#!${bash}/bin/sh'
+    done < <(find . -name '*.rs' -print0)
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland
+    wayland-protocols
+    cmake
+    rustPlatform.bindgenHook
+    git
+    python3
+    shaderc
+    zlib
+  ];
+
+  buildInputs = [
+    alsa-lib
+    ffmpeg_9
+    dav1d
+    libyuv
+    libdrm
+    libpulseaudio
+    libva-minimal
+    shaderc
+    stdenv.cc.cc.lib
+    zlib
+  ]
+  ++ graphicsRuntime;
+
+  postFixup = ''
+    for bin in "$out"/bin/skwd-wall-vk "$out"/bin/skwd-paper-v2; do
+      patchelf --add-rpath "${
+        lib.makeLibraryPath (
+          [
+            alsa-lib
+          ]
+          ++ graphicsRuntime
+        )
+      }" $bin
+    done
+  '';
+
+  preCheck = ''
+    export LD_LIBRARY_PATH="${
+      lib.makeLibraryPath ([ directx-shader-compiler ] ++ graphicsRuntime)
+    }''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
+  '';
+
+  cargoBuildFlags = [
+    "--manifest-path"
+    "Cargo.toml"
+    "--package"
+    "skwd-paper"
+    "--package"
+    "paper-tinier"
+    "--package"
+    "skwd-wall-vk"
+    "--package"
+    "skwd-wall-still"
+  ];
+
+  cargoTestFlags = [
+    "--manifest-path"
+    "Cargo.toml"
+    "--package"
+    "skwd-paper"
+    "--package"
+    "paper-tinier"
+    "--package"
+    "skwd-wall-vk"
+    "--package"
+    "skwd-wall-still"
+  ];
+
+  postInstall = ''
+    mv $out/bin/skwd-paper $out/bin/skwd-paper-v2
+    mkdir -p $out/share/licenses/skwd-paper-v2/third-party
+    cp -r $src/LICENSE $out/share/licenses/skwd-paper-v2/
+    cp -r $src/LICENSES/{OpenH264-BSD-2-Clause.txt,dav1d-BSD-2-Clause.txt,libyuv-BSD-3-Clause.txt} $out/share/licenses/skwd-paper-v2/third-party
+  '';
+
+  meta = {
+    description = "Still, video, and Wallpaper Engine renderers for Skwd";
+    homepage = "https://github.com/liixini/skwd-wall";
+    license = with lib.licenses; [
+      mit
+      bsd2
+      bsd3
+    ];
+    maintainers = with lib.maintainers; [
+      futurekismo
+      HomieDerPrakti
+    ];
+    mainProgram = "skwd-paper-v2";
+    platforms = [ "x86_64-linux" ];
+  };
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=unstable" ];
+  };
+})
