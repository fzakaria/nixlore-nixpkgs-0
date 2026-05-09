From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore: drop
Date: Sat, 09 May 2026 21:17:01 +0000
Message-ID: <518504.patch.9eff9ae80eae@nixpkgs.nixlore.dev>
In-Reply-To: <518504@nixpkgs.nixlore.dev>
References: <518504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518504/commits/9eff9ae80eae297c50ed0c5643fd2eb576f54471
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-blastem/package.nix |  54 --------
 pkgs/by-name/hi/highscore-bsnes/package.nix   |  58 ---------
 pkgs/by-name/hi/highscore-desmume/package.nix |  62 ---------
 .../hi/highscore-gearsystem/package.nix       |  51 --------
 .../by-name/hi/highscore-mednafen/package.nix |  57 ---------
 pkgs/by-name/hi/highscore-mgba/package.nix    |  68 ----------
 .../hi/highscore-mupen64plus/package.nix      |  52 --------
 .../by-name/hi/highscore-nestopia/package.nix |  51 --------
 .../hi/highscore-prosystem/package.nix        |  51 --------
 pkgs/by-name/hi/highscore-sameboy/package.nix |  53 --------
 pkgs/by-name/hi/highscore-stella/package.nix  |  51 --------
 .../cores-dir-from-envvar.patch               |  25 ----
 .../hi/highscore-unwrapped/package.nix        | 119 ------------------
 pkgs/by-name/hi/highscore/package.nix         |  73 -----------
 pkgs/by-name/li/libhighscore/package.nix      |  54 --------
 pkgs/top-level/aliases.nix                    |   1 +
 16 files changed, 1 insertion(+), 879 deletions(-)
 delete mode 100644 pkgs/by-name/hi/highscore-blastem/package.nix
 delete mode 100644 pkgs/by-name/hi/highscore-bsnes/package.nix
 delete mode 100644 pkgs/by-name/hi/highscore-desmume/package.nix
 delete mode 100644 pkgs/by-name/hi/highscore-gearsystem/package.nix
 delete mode 100644 pkgs/by-name/hi/highscore-mednafen/package.nix
 delete mode 100644 pkgs/by-name/hi/highscore-mgba/package.nix
 delete mode 100644 pkgs/by-name/hi/highscore-mupen64plus/package.nix
 delete mode 100644 pkgs/by-name/hi/highscore-nestopia/package.nix
 delete mode 100644 pkgs/by-name/hi/highscore-prosystem/package.nix
 delete mode 100644 pkgs/by-name/hi/highscore-sameboy/package.nix
 delete mode 100644 pkgs/by-name/hi/highscore-stella/package.nix
 delete mode 100644 pkgs/by-name/hi/highscore-unwrapped/cores-dir-from-envvar.patch
 delete mode 100644 pkgs/by-name/hi/highscore-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/hi/highscore/package.nix
 delete mode 100644 pkgs/by-name/li/libhighscore/package.nix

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
diff --git a/pkgs/by-name/hi/highscore-bsnes/package.nix b/pkgs/by-name/hi/highscore-bsnes/package.nix
deleted file mode 100644
index 4102cae2b5a7..000000000000
--- a/pkgs/by-name/hi/highscore-bsnes/package.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  libhighscore,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "highscore-bsnes";
-  version = "0-unstable-2026-02-17";
-
-  src = fetchFromGitHub {
-    owner = "highscore-emu";
-    repo = "bsnes";
-    rev = "db1f255622b3410485a54c7c0097c747e7144091";
-    hash = "sha256-SZugEb/vzFlzHjgHE/5ha03ULB95886N0b15iIlTsqA=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/bsnes";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    libhighscore
-  ];
-
-  makeFlags = [
-    "target=highscore"
-    "binary=library"
-    "build=performance"
-    "local=false"
-    "platform=linux"
-  ];
-
-  installFlags = [
-    "libdir=${placeholder "out"}/lib"
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = unstableGitUpdater {
-    url = finalAttrs.src.gitRepoUrl;
-  };
-
-  meta = {
-    description = "Port of bsnes to Highscore";
-    homepage = "https://github.com/highscore-emu/bsnes";
-    license = with lib.licenses; [
-      gpl2Plus
-      mit
-    ];
-    inherit (libhighscore.meta) maintainers platforms;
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
diff --git a/pkgs/by-name/hi/highscore-mednafen/package.nix b/pkgs/by-name/hi/highscore-mednafen/package.nix
deleted file mode 100644
index 29deded80c82..000000000000
--- a/pkgs/by-name/hi/highscore-mednafen/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  libhighscore,
-  zstd,
-  libchdr,
-  libvorbis,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "highscore-mednafen";
-  version = "0-unstable-2026-01-31";
-
-  src = fetchFromGitHub {
-    owner = "highscore-emu";
-    repo = "mednafen-highscore";
-    rev = "f1646bbc664837f5b2ecbfb32cc5c42101466bfd";
-    hash = "sha256-YHVV6/8JTESLtGA5jFozE5IhXHB4RaUaT2yvFd7wGo8=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/highscore";
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace-fail "run_command('git', 'describe', '--always', '--dirty', check: false).stdout().strip()" \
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
-    zstd
-    libchdr
-    libvorbis
-  ];
-
-  passthru.updateScript = unstableGitUpdater {
-    hardcodeZeroVersion = true;
-  };
-
-  meta = {
-    description = "Port of Mednafen to Highscore";
-    homepage = "https://github.com/highscore-emu/mednafen-highscore";
-    license = lib.licenses.gpl2Plus;
-    inherit (libhighscore.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/hi/highscore-mgba/package.nix b/pkgs/by-name/hi/highscore-mgba/package.nix
deleted file mode 100644
index 72c52a4a2040..000000000000
--- a/pkgs/by-name/hi/highscore-mgba/package.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  libhighscore,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation {
-  pname = "highscore-mgba";
-  version = "0-unstable-2026-05-01";
-
-  src = fetchFromGitHub {
-    owner = "highscore-emu";
-    repo = "mgba";
-    rev = "eeb3cf0f34af549d9224dd75a1e6cb6361d09aeb";
-    hash = "sha256-yGUAnG8LnZ+hCV+uE1tGX2Zmp5Hriu7LQaWfXZTJqXk=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "doc"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    libhighscore
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "ENABLE_DEBUGGERS" false)
-    (lib.cmakeBool "USE_EDITLINE" false)
-    (lib.cmakeBool "ENABLE_GDB_STUB" false)
-    (lib.cmakeBool "USE_ZLIB" false)
-    (lib.cmakeBool "USE_MINIZIP" false)
-    (lib.cmakeBool "USE_PNG" false)
-    (lib.cmakeBool "USE_LIBZIP" false)
-    (lib.cmakeBool "USE_SQLITE3" false)
-    (lib.cmakeBool "USE_ELF" false)
-    (lib.cmakeBool "USE_LUA" false)
-    (lib.cmakeBool "USE_JSON_C" false)
-    (lib.cmakeBool "USE_LZMA" false)
-    (lib.cmakeBool "USE_DISCORD_RPC" false)
-    (lib.cmakeBool "ENABLE_SCRIPTING" false)
-    (lib.cmakeBool "BUILD_QT" false)
-    (lib.cmakeBool "BUILD_SDL" false)
-    (lib.cmakeBool "BUILD_HIGHSCORE" true)
-    (lib.cmakeBool "SKIP_LIBRARY" true)
-  ];
-
-  passthru.updateScript = unstableGitUpdater {
-    hardcodeZeroVersion = true;
-  };
-
-  meta = {
-    description = "Port of mGBA to Highscore";
-    homepage = "https://github.com/highscore-emu/mednafen-highscore";
-    license = lib.licenses.mpl20;
-    inherit (libhighscore.meta) maintainers platforms;
-  };
-}
diff --git a/pkgs/by-name/hi/highscore-mupen64plus/package.nix b/pkgs/by-name/hi/highscore-mupen64plus/package.nix
deleted file mode 100644
index bf51bd613105..000000000000
--- a/pkgs/by-name/hi/highscore-mupen64plus/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  libhighscore,
-  mupen64plus,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "highscore-mupen64plus";
-  version = "0-unstable-2026-04-11";
-
-  src = fetchFromGitHub {
-    owner = "highscore-emu";
-    repo = "mupen64plus-highscore";
-    rev = "9654f94da5ab382e4257c26c9a26cbab4fe6b43f";
-    hash = "sha256-oE7yDKYxDz4WTrttOLHY8zvHw0Xnu1ERfBjAOeqkSOQ=";
-  };
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace-fail "run_command('git', 'describe', '--always', '--dirty', check: false).stdout().strip()" \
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
-    mupen64plus
-  ];
-
-  passthru.updateScript = unstableGitUpdater {
-    hardcodeZeroVersion = true;
-  };
-
-  meta = {
-    description = "Port of Mupen64Plus to Highscore";
-    homepage = "https://github.com/highscore-emu/mupen64plus-highscore";
-    license = lib.licenses.gpl2Plus;
-    inherit (libhighscore.meta) maintainers;
-    inherit (mupen64plus.meta) platforms broken;
-  };
-})
diff --git a/pkgs/by-name/hi/highscore-nestopia/package.nix b/pkgs/by-name/hi/highscore-nestopia/package.nix
deleted file mode 100644
index 7bf2dfc936a6..000000000000
--- a/pkgs/by-name/hi/highscore-nestopia/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  meson,
-  ninja,
-  pkg-config,
-  libhighscore,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "highscore-nestopia";
-  version = "0-unstable-2026-03-03";
-
-  src = fetchFromGitLab {
-    owner = "highscore-emu";
-    repo = "nestopia";
-    rev = "0ef62709df9ff3af8729c9d7dc257d8fbc2cd48c";
-    hash = "sha256-DRA1l5wV/jZhbFni5ZXD6agObt+XZYrPIbgkzSgUGEo=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/highscore";
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace-fail "run_command('git', 'describe', '--always', '--dirty', '--match', ''', check: false).stdout().strip()" \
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
-    description = "Port of Nestopia to Highscore";
-    homepage = "https://gitlab.com/highscore-emu/nestopia";
-    license = lib.licenses.gpl2Plus;
-    inherit (libhighscore.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/hi/highscore-prosystem/package.nix b/pkgs/by-name/hi/highscore-prosystem/package.nix
deleted file mode 100644
index 278d6b4d670e..000000000000
--- a/pkgs/by-name/hi/highscore-prosystem/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  meson,
-  ninja,
-  pkg-config,
-  libhighscore,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "highscore-prosystem";
-  version = "0-unstable-2025-12-27";
-
-  src = fetchFromGitLab {
-    owner = "highscore-emu";
-    repo = "prosystem";
-    rev = "44d86957d9377fdc1650c8cdaafbf7e2e2671827";
-    hash = "sha256-vxgh819XwI6rjoI7WwUEPx0PVpb58+MIOhCINQKom0Q=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/highscore";
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace-fail "run_command('git', 'describe', '--always', '--dirty', '--match', ''', check: false).stdout().strip()" \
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
-    description = "Port of ProSystem to Highscore";
-    homepage = "https://gitlab.com/highscore-emu/prosystem";
-    license = lib.licenses.gpl2Plus;
-    inherit (libhighscore.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/hi/highscore-sameboy/package.nix b/pkgs/by-name/hi/highscore-sameboy/package.nix
deleted file mode 100644
index 2dbf26a11db8..000000000000
--- a/pkgs/by-name/hi/highscore-sameboy/package.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  rgbds,
-  libhighscore,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "highscore-sameboy";
-  version = "0-unstable-2026-04-01";
-
-  src = fetchFromGitHub {
-    owner = "highscore-emu";
-    repo = "SameBoy";
-    rev = "f59693cc4f1f3ac547eaf25856574fb850c1da61";
-    hash = "sha256-GzBTB3lqWi+Cw24fFVN9YBa3ecOA5G9756RWM6mMxvA=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/highscore";
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace-fail "run_command('git', 'describe', '--always', '--dirty', '--match', ''', check: false).stdout().strip()" \
-        "'${finalAttrs.src.rev}'"
-  '';
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    rgbds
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
-    description = "Port of SameBoy to Highscore";
-    homepage = "https://github.com/highscore-emu/SameBoy";
-    license = lib.licenses.mit;
-    inherit (libhighscore.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/hi/highscore-stella/package.nix b/pkgs/by-name/hi/highscore-stella/package.nix
deleted file mode 100644
index 2b924bb6b63a..000000000000
--- a/pkgs/by-name/hi/highscore-stella/package.nix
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
-  pname = "highscore-stella";
-  version = "0-unstable-2026-04-02";
-
-  src = fetchFromGitHub {
-    owner = "highscore-emu";
-    repo = "stella";
-    rev = "d4e5a1f26fd62766e2ff9eb070f59efa89d68ed6";
-    hash = "sha256-/TbINGmvsDFxTwdaewg1Hv/fDQMk4ELz6j1TDLaffUQ=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/src/os/highscore";
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace-fail "run_command('git', 'describe', '--always', '--dirty', check: false).stdout().strip()" \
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
-    description = "Port of Stella to Highscore";
-    homepage = "https://github.com/highscore-emu/stella";
-    license = lib.licenses.gpl2Only;
-    inherit (libhighscore.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/hi/highscore-unwrapped/cores-dir-from-envvar.patch b/pkgs/by-name/hi/highscore-unwrapped/cores-dir-from-envvar.patch
deleted file mode 100644
index 5c728842924c..000000000000
--- a/pkgs/by-name/hi/highscore-unwrapped/cores-dir-from-envvar.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/shared/config.vapi b/shared/config.vapi
-index 1b0d8d7..e25bfbc 100644
---- a/shared/config.vapi
-+++ b/shared/config.vapi
-@@ -9,7 +9,6 @@ namespace Config {
-     public const string VERSION_SUFFIX;
-     public const string VCS_TAG;
-     public const string PROFILE;
--    public const string CORES_DIR;
-     public const string DATA_DIR;
-     public const string RUNNER_PATH;
- }
-diff --git a/src/core-register.vala b/src/core-register.vala
-index 892aca7..2485cc7 100644
---- a/src/core-register.vala
-+++ b/src/core-register.vala
-@@ -15,7 +15,7 @@ public class Highscore.CoreRegister : Object {
-         suggested_cores = new HashTable<string, SuggestedCore?> (str_hash, str_equal);
- 
-         try {
--            scan_directory (File.new_for_path (Config.CORES_DIR));
-+            scan_directory (File.new_for_path (Environment.get_variable ("HIGHSCORE_CORES_DIR")));
-         } catch (Error e) {
-             critical ("Failed to scan cores: %s", e.message);
-         }
diff --git a/pkgs/by-name/hi/highscore-unwrapped/package.nix b/pkgs/by-name/hi/highscore-unwrapped/package.nix
deleted file mode 100644
index fb5e1fea6e8a..000000000000
--- a/pkgs/by-name/hi/highscore-unwrapped/package.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  blueprint-compiler,
-  meson,
-  ninja,
-  pkg-config,
-  vala,
-  glib,
-  gtk4,
-  desktop-file-utils,
-  itstool,
-  python3,
-  json-glib,
-  libgee,
-  libadwaita,
-  libarchive,
-  libglycin,
-  libglycin-gtk4,
-  libhighscore,
-  libmanette,
-  sqlite,
-  libGL,
-  libepoxy,
-  libpulseaudio,
-  SDL2,
-  librsvg,
-  libmirage,
-  feedbackd,
-  unstableGitUpdater,
-}:
-
-let
-  libmanette-1-alpha = libmanette.overrideAttrs (prev: {
-    version = "0.2.13-unstable-2025-10-10";
-    src = fetchFromGitLab {
-      domain = "gitlab.gnome.org";
-      owner = "GNOME";
-      repo = "libmanette";
-      rev = "9b1b45e2aa3221938cd23e5f87a79b69e1996f64";
-      hash = "sha256-4Vinc3sBU2PJmOZUOrod6AJbRq6W2nNLcC//FVHGuhg=";
-    };
-
-    buildInputs = prev.buildInputs ++ [ libadwaita ];
-  });
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "highscore-unwrapped";
-  version = "0-unstable-2026-02-01";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "World";
-    repo = "highscore";
-    rev = "281d8e1d7d9abaa8452b869d1d52d4a933a00d26";
-    hash = "sha256-HQD8Dge/nSvIDgiekCxHzCmRl4cO98Er8X24ZoP8OiQ=";
-  };
-
-  patches = [
-    # Highscore finds cores under $out/lib/highscore/cores/
-    # Allow the wrapper to override it with $HIGHSCORE_CORES_DIR
-    ./cores-dir-from-envvar.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace meson.build --replace-fail \
-      "run_command('git', 'rev-parse', '--short', 'HEAD', check: false).stdout().strip()" \
-      "'${finalAttrs.src.rev}'"
-  '';
-
-  nativeBuildInputs = [
-    blueprint-compiler
-    meson
-    ninja
-    pkg-config
-    vala
-    glib # For glib-compile-resources
-    gtk4 # For gtk4-update-icon-cache
-    desktop-file-utils
-    itstool
-    # Used in build time, detected by meson
-    (python3.withPackages (ps: [ ps.pygobject3 ]))
-    # To prevent double wrapping, not wrapping it here
-    # wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    glib
-    libgee
-    gtk4
-    json-glib
-    libadwaita
-    libarchive
-    libglycin
-    libglycin-gtk4
-    libhighscore
-    libmanette-1-alpha
-    sqlite
-    libGL
-    libepoxy
-    libpulseaudio
-    SDL2
-    librsvg
-    libmirage
-    feedbackd
-  ];
-
-  passthru.updateScript = unstableGitUpdater {
-    hardcodeZeroVersion = true;
-  };
-
-  meta = {
-    description = "Rewrite of Highscore, formerly gnome-games";
-    homepage = "https://gitlab.gnome.org/World/highscore/";
-    license = lib.licenses.gpl3Plus;
-    inherit (libhighscore.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/hi/highscore/package.nix b/pkgs/by-name/hi/highscore/package.nix
deleted file mode 100644
index 9ca252e1ff23..000000000000
--- a/pkgs/by-name/hi/highscore/package.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  symlinkJoin,
-  wrapGAppsHook4,
-  gtk4,
-  feedbackd,
-  librsvg,
-  glycin-loaders,
-  highscore-unwrapped,
-  highscore-blastem,
-  highscore-bsnes,
-  highscore-desmume,
-  highscore-gearsystem,
-  highscore-mednafen,
-  highscore-mgba,
-  highscore-mupen64plus,
-  highscore-nestopia,
-  highscore-prosystem,
-  highscore-sameboy,
-  highscore-stella,
-
-  # Allow users to override
-  cores ? builtins.filter (p: p.meta.available) [
-    highscore-blastem
-    highscore-bsnes
-    highscore-desmume
-    highscore-gearsystem
-    highscore-mednafen
-    highscore-mgba
-    highscore-mupen64plus
-    highscore-nestopia
-    highscore-prosystem
-    highscore-sameboy
-    highscore-stella
-  ],
-}:
-
-symlinkJoin {
-  pname = "highscore";
-  inherit (highscore-unwrapped) version meta;
-
-  paths = [ highscore-unwrapped ] ++ cores;
-
-  nativeBuildInputs = [
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    # For gsettings-schemas
-    highscore-unwrapped
-    gtk4
-    feedbackd
-    # For GDK_PIXBUF_MODULE_FILE
-    librsvg
-  ];
-
-  dontWrapGApps = true;
-
-  # symlinkJoin doesn't run other build phases
-  postBuild = ''
-    rm $out/share/dbus-1/services/app.drey.Highscore{,.SearchProvider}.service
-    cp {${highscore-unwrapped},$out}/share/dbus-1/services/app.drey.Highscore.service
-    cp {${highscore-unwrapped},$out}/share/dbus-1/services/app.drey.Highscore.SearchProvider.service
-    substituteInPlace $out/share/dbus-1/services/app.drey.Highscore{,.SearchProvider}.service \
-      --replace-fail "${highscore-unwrapped}" "$out"
-
-    gappsWrapperArgsHook
-
-    makeWrapper ${highscore-unwrapped}/bin/highscore $out/bin/highscore \
-      "''${gappsWrapperArgs[@]}" \
-      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share" \
-      --set HIGHSCORE_CORES_DIR $out/lib/highscore/cores
-  '';
-}
diff --git a/pkgs/by-name/li/libhighscore/package.nix b/pkgs/by-name/li/libhighscore/package.nix
deleted file mode 100644
index 89e0e2aa6fa8..000000000000
--- a/pkgs/by-name/li/libhighscore/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  meson,
-  ninja,
-  pkg-config,
-  glib,
-  vala,
-  gobject-introspection,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation {
-  pname = "libhighscore";
-  version = "0-unstable-2026-04-01";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "alicem";
-    repo = "libhighscore";
-    rev = "a2fcebc004be977f45ecbe40e94a85d0c1690f43";
-    hash = "sha256-npJDapediUTpDgevwfsEskEWSObPD/0ERFL0JWzAvM0=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    glib # For glib-mkenums
-    gobject-introspection # For g-ir-scanner
-    vala # For vapigen
-  ];
-
-  # In highscore-1.pc
-  propagatedBuildInputs = [
-    glib
-  ];
-
-  passthru.updateScript = unstableGitUpdater {
-    hardcodeZeroVersion = true;
-  };
-
-  meta = {
-    description = "Interface for porting emulators to Highscore";
-    homepage = "https://gitlab.gnome.org/alicem/libhighscore";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [
-      chuangzhu
-      aleksana
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 403b2b4aa6ed..06eb184c0f39 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -936,6 +936,7 @@ mapAliases {
   hiawatha = throw "hiawatha has been removed, since it is no longer actively supported upstream, nor well maintained in nixpkgs"; # Added 2025-09-10
   hibernate = throw "hibernate has been removed due to lack of maintenance"; # Added 2025-09-10
   hiddify-app = throw "hiddify-app has been removed, since it is unmaintained"; # Added 2025-08-20
+  highscore = throw "highscore has been removed at upstream's request. Consider using the Nix expressions provided by https://github.com/chuangzhu/nixpkgs-highscore"; # Added 2026-05-10
   himitsu-firefox = throw "himitsu-firefox has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
   hiPrio = warnAlias "'hiPrio' has been removed from pkgs, use `lib.hiPrio` instead" lib.hiPrio; # Added 2025-10-30
   hobbes = throw "hobbes has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-20
