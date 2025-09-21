From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] ogre-next: init at 3.0.0
Date: Sun, 21 Sep 2025 20:38:48 +0000
Message-ID: <445054.patch.3428238e9f00@nixpkgs.nixlore.dev>
In-Reply-To: <445054@nixpkgs.nixlore.dev>
References: <445054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445054/commits/3428238e9f00b0d8d75383b06a4fa7dfda3c6be8
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/og/ogre-next/package.nix | 86 +++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/og/ogre-next/package.nix

diff --git a/pkgs/by-name/og/ogre-next/package.nix b/pkgs/by-name/og/ogre-next/package.nix
new file mode 100644
index 000000000000..99e21f9fc2ac
--- /dev/null
+++ b/pkgs/by-name/og/ogre-next/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch2,
+
+  cmake,
+  ninja,
+  pkg-config,
+
+  SDL2,
+  xorg,
+  libGL,
+  zlib,
+  freetype,
+  tinyxml,
+  openvr,
+  rapidjson,
+  zziplib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ogre-next";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "OGRECave";
+    repo = "ogre-next";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nJkCGKl9+6gApVtqk5OZjTOJllAJIiBKuquTYvR4NPs=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      # https://github.com/OGRECave/ogre-next/pull/542
+      url = "https://github.com/OGRECave/ogre-next/commit/c1dad50e8510dea9d75d97b0ace33a870993895c.patch?full_index=1";
+      hash = "sha256-JYsksDxcLrkHqlgdP3KdHlFuvYxNazlchPGoTXE9LYQ=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    ninja
+  ];
+
+  buildInputs = [
+    SDL2
+    freetype
+    zziplib
+    zlib
+    tinyxml
+    openvr
+    rapidjson
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libGL
+    xorg.libX11
+    xorg.libXaw
+    xorg.libXrandr
+    xorg.libXt
+    xorg.libxcb
+  ];
+
+  # TODO: Figure out Vulkan plugin deps
+
+  cmakeFlags = [
+    (lib.cmakeBool "OGRE_BUILD_COMPONENT_PLANAR_REFLECTIONS" true)
+
+    # Use STB instead of freeimage since the latter is marked as insecure
+    (lib.cmakeBool "OGRE_CONFIG_ENABLE_FREEIMAGE" false)
+    (lib.cmakeBool "OGRE_CONFIG_ENABLE_STBI" true)
+  ];
+
+  meta = {
+    description = "3D Object-Oriented Graphics Rendering Engine";
+    homepage = "https://www.ogre3d.org/";
+    maintainers = with lib.maintainers; [
+      marcin-serwin
+    ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+
+    # build problems around NEON intrinsics
+    broken = stdenv.hostPlatform.isAarch64;
+  };
+})
