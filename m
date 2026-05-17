From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brux-gdk: init at 0-unstable-2026-05-06
Date: Sun, 17 May 2026 03:40:44 +0000
Message-ID: <521151.patch.4bf5698176e8@nixpkgs.nixlore.dev>
In-Reply-To: <521151@nixpkgs.nixlore.dev>
References: <521151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521151/commits/4bf5698176e824c00f70d30875807e444205b651
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brux-gdk/package.nix | 83 ++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/br/brux-gdk/package.nix

diff --git a/pkgs/by-name/br/brux-gdk/package.nix b/pkgs/by-name/br/brux-gdk/package.nix
new file mode 100644
index 000000000000..d3b11cc18d78
--- /dev/null
+++ b/pkgs/by-name/br/brux-gdk/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  meson,
+  ninja,
+  pkg-config,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  SDL2_net,
+  SDL2_gfx,
+  libgit2,
+  curl,
+  physfs,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "brux-gdk";
+  version = "0-unstable-2026-05-25";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromCodeberg {
+    owner = "KelvinShadewing";
+    repo = "brux-gdk";
+    rev = "3011d9921294c1a07009e0d981e66c5d15a1dc2c";
+    hash = "sha256-MBbqx+LFHwnmYN/5Wsx2vD0TGdgZ9CVC/qeO6A8rQ24=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_image
+    SDL2_mixer
+    SDL2_net
+    SDL2_gfx
+    libgit2
+    curl
+    physfs
+  ];
+
+  dontUseCmakeConfigure = true;
+  dontUseMesonConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+    patchShebangs rte
+
+    meson setup rte/build rte --prefix "$out"
+    meson compile -C rte/build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    meson install -C rte/build
+    mkdir -p "$out/bin"
+    mv "$out/brux" "$out/bin/brux"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "2D game engine used by SuperTux Advance and other games written in Squirrel";
+    homepage = "https://codeberg.org/KelvinShadewing/brux-gdk";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "brux";
+  };
+})
