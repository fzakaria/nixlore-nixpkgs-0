From: "Nia" <hakase@litdevs.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.melondsds: init at 1.2.0
Date: Mon, 29 Dec 2025 15:12:09 +0000
Message-ID: <475067.patch.3537e7ad7f42@nixpkgs.nixlore.dev>
In-Reply-To: <475067@nixpkgs.nixlore.dev>
References: <475067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475067/commits/3537e7ad7f42d2810647378146327b0160f9ed03
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/melondsds.nix    | 109 ++++++++++++++++++
 .../cores/patches/melondsds-noslirpcopy.patch |  17 +++
 .../emulators/libretro/default.nix            |   2 +
 3 files changed, 128 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/melondsds.nix
 create mode 100644 pkgs/applications/emulators/libretro/cores/patches/melondsds-noslirpcopy.patch

diff --git a/pkgs/applications/emulators/libretro/cores/melondsds.nix b/pkgs/applications/emulators/libretro/cores/melondsds.nix
new file mode 100644
index 000000000000..ea5e45cbcfc7
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/melondsds.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  fetchFromGitHub,
+  glm,
+  libslirp,
+  fmt_11,
+  span-lite,
+  howard-hinnant-date,
+  libGL,
+  libGLU,
+  cmake,
+  mkLibretroCore,
+}:
+let
+  # https://github.com/JesseTG/melonds-ds/blob/33c48260402865ef77667487528efd5ca7ce1233/cmake/FetchDependencies.cmake#L44
+  melonDS-src = fetchFromGitHub {
+    owner = "JesseTG";
+    repo = "melonDS";
+    rev = "f6692dff8c0c53f77639a08e5e746a286312bb41";
+    hash = "sha256-+bMqpjspQzyRci3u0PEpR9oX3S9LBqP223y6VfI2j14=";
+  };
+  libretro-common-src = fetchFromGitHub {
+    owner = "JesseTG";
+    repo = "libretro-common";
+    rev = "8e2b884db16711a999a0e46a02a3dc0be294b048";
+    hash = "sha256-NYxi1BADUgMAtLfmYcOIhTAnmJ/LYd0OyfPKx6lorw4=";
+  };
+  embed-binaries-src = fetchFromGitHub {
+    owner = "andoalon";
+    repo = "embed-binaries";
+    rev = "21f28cabbba02cd657578c70b7aedd0f141467ff";
+    hash = "sha256-iW3DBGdp/ykE3EoGcuirq5V5lKV0vemzIjDFrINzQPM=";
+  };
+  pntr-src = fetchFromGitHub {
+    owner = "robloach";
+    repo = "pntr";
+    rev = "650237a524ea4fc953de7223a1587c83f2696794";
+    hash = "sha256-qGWPlHkcW/wavxRN76SHiEKCl2b1VZR+O9YrZOFZL0I=";
+  };
+  yamc-src = fetchFromGitHub {
+    owner = "yohhoy";
+    repo = "yamc";
+    rev = "4e015a7e8eb0d61c34e6928676c8c78881a72d73";
+    hash = "sha256-J5wAqF5yQ5KYArJJyKzaqscWsXq+KAPKXybYfVgasXs=";
+  };
+  # using nixpkgs zlib gives a linking error
+  zlib-src = fetchFromGitHub {
+    owner = "madler";
+    repo = "zlib";
+    rev = "570720b0c24f9686c33f35a1b3165c1f568b96be";
+    hash = "sha256-5g/Jo8M/jvkgV0NofSAV4JdwJSk5Lyv9iGRb2Kz/CC0=";
+  };
+in
+mkLibretroCore rec {
+  core = "melondsds";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "JesseTG";
+    repo = "melonds-ds";
+    rev = "33c48260402865ef77667487528efd5ca7ce1233";
+    hash = "sha256-n5MZ6BWUWRi+jz34EbL+SeSkjFZeqQNXE3hS6JzS424=";
+  };
+
+  patches = [ ./patches/melondsds-noslirpcopy.patch ];
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "find_package(Git REQUIRED)" ""
+
+    substituteInPlace src/libretro/CMakeLists.txt \
+      --replace-fail "include(embed-binaries)" "include(${embed-binaries-src}/cmake/embed-binaries.cmake)"
+
+    substituteInPlace cmake/FetchDependencies.cmake \
+      --replace-fail "set_target_properties(example" "set_target_properties(zlib_example" \
+      --replace-fail "set_target_properties(zlib_example64 minigzip64" "set_target_properties(zlib_example64"
+  '';
+
+  makefile = "";
+  extraBuildInputs = [
+    libGL
+    libGLU
+  ];
+  extraNativeBuildInputs = [ cmake ];
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_LTO_RELEASE" false) # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=121831
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") # required by yamc
+
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MELONDS" "${melonDS-src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LIBRETRO-COMMON" "${libretro-common-src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_EMBED-BINARIES" "${embed-binaries-src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GLM" "${glm.src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ZLIB" "${zlib-src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LIBSLIRP" "${libslirp.src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_PNTR" "${pntr-src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_FMT" "${fmt_11.src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_YAMC" "${yamc-src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SPAN-LITE" "${span-lite.src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_DATE" "${howard-hinnant-date.src}")
+  ];
+
+  postBuild = "cd src/libretro";
+
+  meta = {
+    description = "A remake of the libretro MelonDS core";
+    homepage = "https://github.com/JesseTG/melonds-ds";
+    changelog = "https://github.com/JesseTG/melonds-ds/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/cores/patches/melondsds-noslirpcopy.patch b/pkgs/applications/emulators/libretro/cores/patches/melondsds-noslirpcopy.patch
new file mode 100644
index 000000000000..fb589848d0cd
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/patches/melondsds-noslirpcopy.patch
@@ -0,0 +1,17 @@
+diff --git a/cmake/libslirp.cmake b/cmake/libslirp.cmake
+index 1cb6758..bef1793 100644
+--- a/cmake/libslirp.cmake
++++ b/cmake/libslirp.cmake
+@@ -2,12 +2,6 @@ add_library(slirp STATIC
+         src/glib-stub/glib.c
+ )
+ 
+-# Copy libslirp's files to another directory so that we can include it as <slirp/libslirp.h>
+-file(MAKE_DIRECTORY "${libslirp_BINARY_DIR}/include")
+-file(REMOVE_RECURSE "${libslirp_BINARY_DIR}/include/slirp")
+-file(COPY "${libslirp_SOURCE_DIR}/src" DESTINATION "${libslirp_BINARY_DIR}/include")
+-file(RENAME "${libslirp_BINARY_DIR}/include/src" "${libslirp_BINARY_DIR}/include/slirp")
+-
+ target_include_directories(slirp PUBLIC
+     "${libslirp_BINARY_DIR}/include"
+     "${libslirp_SOURCE_DIR}/src"
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index e4925f538cc7..85c0cdfde622 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -106,6 +106,8 @@ lib.makeScope newScope (self: {
 
   melonds = self.callPackage ./cores/melonds.nix { };
 
+  melondsds = self.callPackage ./cores/melondsds.nix { };
+
   mesen = self.callPackage ./cores/mesen.nix { };
 
   mesen-s = self.callPackage ./cores/mesen-s.nix { };
