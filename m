From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] highscore-mupen64plus-{rsp-parallel,video-parallel}: init
Date: Sat, 09 May 2026 21:16:51 +0000
Message-ID: <518503.patch.fa3c73afc7f1@nixpkgs.nixlore.dev>
In-Reply-To: <518503@nixpkgs.nixlore.dev>
References: <518503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518503/commits/fa3c73afc7f1e2b48813f34a8069f04b81c3aa71
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 45 ++++++++++++++++
 .../package.nix                               | 53 +++++++++++++++++++
 .../hi/highscore-mupen64plus/package.nix      |  9 ++++
 3 files changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix
 create mode 100644 pkgs/by-name/hi/highscore-mupen64plus-video-parallel/package.nix

diff --git a/pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix b/pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix
new file mode 100644
index 000000000000..2ddff79f0b5e
--- /dev/null
+++ b/pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  mupen64plus,
+  libhighscore,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "highscore-mupen64plus-rsp-parallel";
+  version = "0-unstable-2025-02-10";
+
+  src = fetchFromGitHub {
+    owner = "highscore-emu";
+    repo = "parallel-rsp";
+    rev = "738c95cdb3acdc6340b3047e27d6c256e8bc81a6";
+    hash = "sha256-5Fxs1f9bl2uIahX2ToGILZe2Hu7iewLSND6ntuySd7A=";
+  };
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
+    mupen64plus
+  ];
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "ParaLLEl-RSP with mupen64plus-highscore patches";
+    homepage = "https://github.com/highscore-emu/parallel-rsp";
+    license = lib.licenses.mit;
+    inherit (libhighscore.meta) maintainers platforms;
+  };
+})
diff --git a/pkgs/by-name/hi/highscore-mupen64plus-video-parallel/package.nix b/pkgs/by-name/hi/highscore-mupen64plus-video-parallel/package.nix
new file mode 100644
index 000000000000..1cb809031111
--- /dev/null
+++ b/pkgs/by-name/hi/highscore-mupen64plus-video-parallel/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  mupen64plus,
+  libGL,
+  vulkan-headers,
+  vulkan-loader,
+  libhighscore,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "highscore-mupen64plus-video-parallel";
+  version = "0-unstable-2026-04-10";
+
+  src = fetchFromGitHub {
+    owner = "highscore-emu";
+    repo = "parallel-rdp";
+    rev = "cee71758e013b899182ea4e2e77d9d77544a98cc";
+    hash = "sha256-4krPaQ+2kTMGxUfGbL9yyz/qp2rTHtOC5F6zE+0NrGo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    mupen64plus
+    libGL
+    vulkan-headers
+    vulkan-loader
+  ];
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "ParaLLEl-RDP with mupen64plus-highscore modifications";
+    homepage = "https://github.com/highscore-emu/parallel-rdp";
+    license = lib.licenses.mit;
+    inherit (libhighscore.meta) maintainers platforms;
+  };
+})
diff --git a/pkgs/by-name/hi/highscore-mupen64plus/package.nix b/pkgs/by-name/hi/highscore-mupen64plus/package.nix
index dc6617a51ffa..f88b42d8127c 100644
--- a/pkgs/by-name/hi/highscore-mupen64plus/package.nix
+++ b/pkgs/by-name/hi/highscore-mupen64plus/package.nix
@@ -7,7 +7,14 @@
   pkg-config,
   libhighscore,
   mupen64plus,
+
+  # Emulation mode: Performance
   gliden64,
+
+  # Emulation mode: Accuracy
+  highscore-mupen64plus-rsp-parallel,
+  highscore-mupen64plus-video-parallel,
+
   unstableGitUpdater,
 }:
 
@@ -48,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -sf ${mupen64plus}/lib/*.so* $out/lib/
     ln -sf ${mupen64plus}/lib/mupen64plus/*.so* $out/lib/mupen64plus/
     ln -sf ${gliden64}/lib/mupen64plus/*.so* $out/lib/mupen64plus/
+    ln -sf ${highscore-mupen64plus-rsp-parallel}/lib/mupen64plus/*.so* $out/lib/mupen64plus/
+    ln -sf ${highscore-mupen64plus-video-parallel}/lib/mupen64plus/*.so* $out/lib/mupen64plus/
   '';
 
   meta = {
