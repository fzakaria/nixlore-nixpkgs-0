From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] highscore-melonds: init at 0-unstable-2026-05-07; highscore-{blastem,desmume,gearsystem}: drop
Date: Sat, 09 May 2026 21:16:49 +0000
Message-ID: <518503.patch.cb1ba4915408@nixpkgs.nixlore.dev>
In-Reply-To: <518503@nixpkgs.nixlore.dev>
References: <518503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518503/commits/cb1ba4915408602360c301228155444b41168d18
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-blastem/package.nix | 54 ----------------
 pkgs/by-name/hi/highscore-desmume/package.nix | 62 -------------------
 .../hi/highscore-gearsystem/package.nix       | 51 ---------------
 pkgs/by-name/hi/highscore-melonds/package.nix | 52 ++++++++++++++++
 pkgs/by-name/hi/highscore/package.nix         |  8 +--
 5 files changed, 54 insertions(+), 173 deletions(-)
 delete mode 100644 pkgs/by-name/hi/highscore-blastem/package.nix
 delete mode 100644 pkgs/by-name/hi/highscore-desmume/package.nix
 delete mode 100644 pkgs/by-name/hi/highscore-gearsystem/package.nix
 create mode 100644 pkgs/by-name/hi/highscore-melonds/package.nix

diff --git a/pkgs/by-name/hi/highscore-blastem/package.nix b/pkgs/by-name/hi/highscore-blastem/package.nix
deleted file mode 100644
index a8a60f13a6ad..000000000000
--- a/pkgs/by-name/hi/highscore-blastem/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  libhighscore,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "highscore-blastem";
-  version = "0-unstable-2025-06-28";
-
-  src = fetchFromGitHub {
-    owner = "highscore-emu";
-    repo = "blastem-highscore";
-    rev = "d19e9a8ddd0accf017f44dcc81bdd2661f63f25f";
-    hash = "sha256-KetitwqL4S0T4GayeTdwR5hG/LVUF+mJ8oGIN6XPLfU=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/highscore";
-
-  postPatch = ''
-    patchShebangs gen-db.sh
-
-    substituteInPlace meson.build \
-      --replace-fail "run_command('git', 'describe', '--always', '--dirty').stdout().strip()" \
-        "'${finalAttrs.src.rev}'"
-  '';
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    libhighscore
-  ];
-
-  passthru.updateScript = unstableGitUpdater {
-    hardcodeZeroVersion = true;
-  };
-
-  meta = {
-    description = "Port of BlastEm to Highscore";
-    homepage = "https://github.com/highscore-emu/blastem-highscore";
-    license = lib.licenses.gpl3Plus;
-    inherit (libhighscore.meta) maintainers platforms;
-    badPlatforms = lib.platforms.aarch64;
-  };
-})
diff --git a/pkgs/by-name/hi/highscore-desmume/package.nix b/pkgs/by-name/hi/highscore-desmume/package.nix
deleted file mode 100644
index cb0450113577..000000000000
--- a/pkgs/by-name/hi/highscore-desmume/package.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  libhighscore,
-  libGL,
-  libx11,
-  SDL2,
-  libpcap,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "highscore-desmume";
-  version = "0-unstable-2025-09-21";
-
-  src = fetchFromGitHub {
-    owner = "highscore-emu";
-    repo = "desmume";
-    rev = "7d80d2a70850a5595ac8160e6dee5dea8b2fe293";
-    hash = "sha256-wpW8Y68qzuu6J51snw2slbD6cnceFzONG4kutBOeB8I=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/desmume/src/frontend/highscore";
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace-fail "run_command('git', 'describe', '--always', '--dirty').stdout().strip()" \
-        "'${finalAttrs.src.rev}'"
-  '';
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    libhighscore
-    libGL
-    libx11
-    SDL2
-    libpcap
-  ];
-
-  # cc1plus: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]
-  hardeningDisable = [ "format" ];
-
-  passthru.updateScript = unstableGitUpdater {
-    hardcodeZeroVersion = true;
-  };
-
-  meta = {
-    description = "Port of DeSmuME to Highscore";
-    homepage = "https://github.com/highscore-emu/desmume";
-    license = lib.licenses.gpl2Plus;
-    inherit (libhighscore.meta) platforms maintainers;
-  };
-})
diff --git a/pkgs/by-name/hi/highscore-gearsystem/package.nix b/pkgs/by-name/hi/highscore-gearsystem/package.nix
deleted file mode 100644
index 94d65f62e6b4..000000000000
--- a/pkgs/by-name/hi/highscore-gearsystem/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  libhighscore,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "highscore-gearsystem";
-  version = "0-unstable-2026-01-02";
-
-  src = fetchFromGitHub {
-    owner = "highscore-emu";
-    repo = "gearsystem";
-    rev = "7a2cd21c54f1487ec255b71eaf629d1e48d4bbf1";
-    hash = "sha256-y4ZSw2yXBNg49X4aB1TE79ydu3EVqvtb73eB2QBKLEk=";
-  };
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace-fail "run_command('git', 'describe', '--always', '--dirty', '--match', ''', check: false).stdout().strip()" \
-        "'${finalAttrs.src.rev}'"
-  '';
-
-  sourceRoot = "${finalAttrs.src.name}/platforms/highscore";
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    libhighscore
-  ];
-
-  passthru.updateScript = unstableGitUpdater {
-    hardcodeZeroVersion = true;
-  };
-
-  meta = {
-    description = "Port of Gearsystem to Highscore";
-    homepage = "https://github.com/highscore-emu/Gearsystem";
-    license = lib.licenses.gpl3Plus;
-    inherit (libhighscore.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/hi/highscore-melonds/package.nix b/pkgs/by-name/hi/highscore-melonds/package.nix
new file mode 100644
index 000000000000..b985246dea66
--- /dev/null
+++ b/pkgs/by-name/hi/highscore-melonds/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libhighscore,
+  enet,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "highscore-melonds";
+  version = "0-unstable-2026-05-07";
+
+  src = fetchFromGitHub {
+    owner = "highscore-emu";
+    repo = "melonDS";
+    rev = "003d0545edbfed3f0385177a800e3e1304845fed";
+    hash = "sha256-t8MedX/IpBYrUQJ5qmT7e8O9mTlL2i/CpWBx0vIsUag=";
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
+    libhighscore
+    enet
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_QT_SDL" false)
+    (lib.cmakeBool "ENABLE_GDBSTUB" false)
+    (lib.cmakeBool "BUILD_HIGHSCORE" true)
+  ];
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Port of melonDS to Highscore";
+    homepage = "https://github.com/highscore-emu/melonDS";
+    license = lib.licenses.gpl3Plus;
+    inherit (libhighscore.meta) maintainers platforms;
+  };
+}
diff --git a/pkgs/by-name/hi/highscore/package.nix b/pkgs/by-name/hi/highscore/package.nix
index 9ca252e1ff23..37edf28e56c7 100644
--- a/pkgs/by-name/hi/highscore/package.nix
+++ b/pkgs/by-name/hi/highscore/package.nix
@@ -6,10 +6,7 @@
   librsvg,
   glycin-loaders,
   highscore-unwrapped,
-  highscore-blastem,
   highscore-bsnes,
-  highscore-desmume,
-  highscore-gearsystem,
   highscore-mednafen,
   highscore-mgba,
   highscore-mupen64plus,
@@ -17,13 +14,11 @@
   highscore-prosystem,
   highscore-sameboy,
   highscore-stella,
+  highscore-melonds,
 
   # Allow users to override
   cores ? builtins.filter (p: p.meta.available) [
-    highscore-blastem
     highscore-bsnes
-    highscore-desmume
-    highscore-gearsystem
     highscore-mednafen
     highscore-mgba
     highscore-mupen64plus
@@ -31,6 +26,7 @@
     highscore-prosystem
     highscore-sameboy
     highscore-stella
+    highscore-melonds
   ],
 }:
 
