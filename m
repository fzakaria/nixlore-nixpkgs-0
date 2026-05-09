From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gliden64: init at 0-unstable-2026-01-25
Date: Sat, 09 May 2026 21:16:50 +0000
Message-ID: <518503.patch.8cf42359f293@nixpkgs.nixlore.dev>
In-Reply-To: <518503@nixpkgs.nixlore.dev>
References: <518503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518503/commits/8cf42359f293674c2d7822aa217aea21a0356f6c
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gliden64/package.nix          | 55 +++++++++++++++++++
 .../hi/highscore-mupen64plus/package.nix      |  8 +++
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/gl/gliden64/package.nix

diff --git a/pkgs/by-name/gl/gliden64/package.nix b/pkgs/by-name/gl/gliden64/package.nix
new file mode 100644
index 000000000000..564a632daafd
--- /dev/null
+++ b/pkgs/by-name/gl/gliden64/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libGL,
+  libx11,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gliden64";
+  version = "0-unstable-2026-01-25";
+
+  src = fetchFromGitHub {
+    owner = "gonetz";
+    repo = "GLideN64";
+    rev = "c8ef81c7d9aede9f67f6ed3d3426c90541f9f13e";
+    hash = "sha256-UQ2sS45sj2v45EZpOtsKXperE8Nf//qtYTYceGaqT5k=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libGL
+    libx11
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "MUPENPLUSAPI" true)
+    (lib.cmakeBool "NO_OSD" true)
+    (lib.cmakeBool "NOHQ" true)
+  ];
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "New generation, open-source graphics plugin for N64 emulators";
+    homepage = "https://github.com/gonetz/GLideN64";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ chuangzhu ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/hi/highscore-mupen64plus/package.nix b/pkgs/by-name/hi/highscore-mupen64plus/package.nix
index bf51bd613105..dc6617a51ffa 100644
--- a/pkgs/by-name/hi/highscore-mupen64plus/package.nix
+++ b/pkgs/by-name/hi/highscore-mupen64plus/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   libhighscore,
   mupen64plus,
+  gliden64,
   unstableGitUpdater,
 }:
 
@@ -42,6 +43,13 @@ stdenv.mkDerivation (finalAttrs: {
     hardcodeZeroVersion = true;
   };
 
+  postInstall = ''
+    mkdir -p $out/lib/mupen64plus
+    ln -sf ${mupen64plus}/lib/*.so* $out/lib/
+    ln -sf ${mupen64plus}/lib/mupen64plus/*.so* $out/lib/mupen64plus/
+    ln -sf ${gliden64}/lib/mupen64plus/*.so* $out/lib/mupen64plus/
+  '';
+
   meta = {
     description = "Port of Mupen64Plus to Highscore";
     homepage = "https://github.com/highscore-emu/mupen64plus-highscore";
