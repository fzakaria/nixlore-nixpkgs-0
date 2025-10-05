From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ete-unwrapped: init at 0-unstable-2025-08-17
Date: Sun, 05 Oct 2025 20:35:16 +0000
Message-ID: <448949.patch.32277fd18674@nixpkgs.nixlore.dev>
In-Reply-To: <448949@nixpkgs.nixlore.dev>
References: <448949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448949/commits/32277fd18674bd9b9abd7add10ba3c19ad9548a5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ete-unwrapped/package.nix | 86 +++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/et/ete-unwrapped/package.nix

diff --git a/pkgs/by-name/et/ete-unwrapped/package.nix b/pkgs/by-name/et/ete-unwrapped/package.nix
new file mode 100644
index 000000000000..eaa19f97dabd
--- /dev/null
+++ b/pkgs/by-name/et/ete-unwrapped/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cjson,
+  cmake,
+  curl,
+  freetype,
+  glew,
+  libjpeg,
+  libogg,
+  libpng,
+  libtheora,
+  libX11,
+  lua5_4,
+  minizip,
+  openal,
+  SDL2,
+  sqlite,
+  zlib,
+}:
+let
+  arch = if stdenv.hostPlatform.isi686 then "x86" else "x86_64";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ete-unwrapped";
+  version = "0-unstable-2025-08-17";
+
+  src = fetchFromGitHub {
+    owner = "etfdevs";
+    repo = "ETe";
+    rev = "f6a9fda3b82c1ca8fd4536ae928571e93ff91fcc";
+    hash = "sha256-oTFtUAgkDYtbcw66EFBBFMMUEYWSHYpTAFAv1izqsuo=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    cjson
+    curl
+    freetype
+    glew
+    libjpeg
+    libogg
+    libpng
+    libtheora
+    libX11
+    lua5_4
+    minizip
+    openal
+    SDL2
+    sqlite
+    zlib
+  ];
+
+  cmakeDir = "../src";
+  cmakeFlags = [
+    (lib.cmakeBool "CROSS_COMPILE32" false)
+    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
+    (lib.cmakeBool "BUILD_DEDSERVER" true)
+    (lib.cmakeBool "BUILD_CLIENT" true)
+    (lib.cmakeBool "BUILD_ETMAIN_MOD" true)
+    (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/lib/ete")
+  ];
+
+  postInstall = ''
+    mkdir -p $out/bin
+    for f in ete-ded.${arch} ete.${arch}; do
+      mv $out/lib/ete/''${f} $out/bin/''${f}
+    done
+  '';
+
+  meta = {
+    description = "Improved Wolfenstein: Enemy Territory Engine";
+    homepage = "https://github.com/etfdevs/ETe";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [
+      ashleyghooper
+      drupol
+    ];
+  };
+})
