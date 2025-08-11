From: "miyu" <miyu@allthingslinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulse-visualizer: init at 1.0.1
Date: Mon, 11 Aug 2025 06:54:42 +0000
Message-ID: <432723.patch.b7b779cba5f9@nixpkgs.nixlore.dev>
In-Reply-To: <432723@nixpkgs.nixlore.dev>
References: <432723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432723/commits/b7b779cba5f976d6c344ea3029fbe5560e192ae5
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Append to maintainers list

Append to maintainers list V2

Append new line to package

Rebase

Apply suggested changes

Update platforms

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>

Update platforms V2

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>

pulse-visualizer: init at 1.2.2

Fix minor issue with version number, extra v
---
 pkgs/by-name/pu/pulse-visualizer/package.nix | 77 ++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/pu/pulse-visualizer/package.nix

diff --git a/pkgs/by-name/pu/pulse-visualizer/package.nix b/pkgs/by-name/pu/pulse-visualizer/package.nix
new file mode 100644
index 000000000000..d6daa5daff67
--- /dev/null
+++ b/pkgs/by-name/pu/pulse-visualizer/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  sdl3,
+  libpulseaudio,
+  pipewire,
+  fftwFloat,
+  freetype,
+  glew,
+  libGL,
+  yaml-cpp,
+  libebur128,
+  clang,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pulse-visualizer";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "Audio-Solutions";
+    repo = "pulse-visualizer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OnZDNNDmN+OgsfzyPOtlpy8alt62WA6BNhNPJTtrHsU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    clang
+  ];
+
+  buildInputs = [
+    sdl3
+    libpulseaudio
+    pipewire
+    fftwFloat
+    freetype
+    glew
+    libGL
+    yaml-cpp
+    libebur128
+  ];
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail " -march=native" "" \
+      --replace-fail " -mtune=native" "" \
+      --replace-fail "-Wl,-s" "" \
+      --replace-fail " -s" "" \
+      --replace-fail 'set(CMAKE_INSTALL_PREFIX "/usr" CACHE PATH "Installation prefix" FORCE)' ""
+  '';
+
+  cmakeFlags = [
+    "-G Ninja"
+    "-DCMAKE_CXX_COMPILER=clang++"
+    "-DCMAKE_C_COMPILER=clang"
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
+  meta = {
+    description = "Real-time audio visualizer inspired by MiniMeters";
+    homepage = "https://github.com/Audio-Solutions/pulse-visualizer";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ miyu ];
+    platforms = lib.platforms.x86_64;
+    badPlatforms = lib.platforms.darwin;
+  };
+})
