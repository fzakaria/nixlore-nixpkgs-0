From: "Edward Hesketh" <inbox@edwardh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vanilla-wiiu: init at 0-unstable-2026-09-22
Date: Sun, 11 Jan 2026 13:18:09 +0000
Message-ID: <479026.patch.9b41094db005@nixpkgs.nixlore.dev>
In-Reply-To: <479026@nixpkgs.nixlore.dev>
References: <479026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479026/commits/9b41094db005c462a3365a344fbf10e010758feb
X-GitHub-Login: headblockhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../va/vanilla-wiiu/fix-sdl2-include.patch    | 17 ++++
 .../va/vanilla-wiiu/override-drc-hostap.patch |  9 ++
 pkgs/by-name/va/vanilla-wiiu/package.nix      | 84 +++++++++++++++++++
 3 files changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/va/vanilla-wiiu/fix-sdl2-include.patch
 create mode 100644 pkgs/by-name/va/vanilla-wiiu/override-drc-hostap.patch
 create mode 100644 pkgs/by-name/va/vanilla-wiiu/package.nix

diff --git a/pkgs/by-name/va/vanilla-wiiu/fix-sdl2-include.patch b/pkgs/by-name/va/vanilla-wiiu/fix-sdl2-include.patch
new file mode 100644
index 000000000000..ea6291f4836b
--- /dev/null
+++ b/pkgs/by-name/va/vanilla-wiiu/fix-sdl2-include.patch
@@ -0,0 +1,17 @@
+diff --git a/gui/ui/ui_sdl.c b/gui/ui/ui_sdl.c
+index 023165d..09bf82e 100644
+--- a/gui/ui/ui_sdl.c
++++ b/gui/ui/ui_sdl.c
+@@ -5,9 +5,9 @@
+ #include <SDL2/SDL.h>
+ #include <SDL2/SDL_hints.h>
+ #include <SDL2/SDL_syswm.h>
+-#include <SDL_image.h>
+-#include <SDL_power.h>
+-#include <SDL_ttf.h>
++#include <SDL2/SDL_image.h>
++#include <SDL2/SDL_power.h>
++#include <SDL2/SDL_ttf.h>
+ #include <pthread.h>
+ #include <vanilla.h>
+ #include <libavutil/hwcontext.h>
diff --git a/pkgs/by-name/va/vanilla-wiiu/override-drc-hostap.patch b/pkgs/by-name/va/vanilla-wiiu/override-drc-hostap.patch
new file mode 100644
index 000000000000..44aceaffb9f6
--- /dev/null
+++ b/pkgs/by-name/va/vanilla-wiiu/override-drc-hostap.patch
@@ -0,0 +1,9 @@
+diff --git a/pipe/linux/CMakeLists.txt b/pipe/linux/CMakeLists.txt
+--- a/pipe/linux/CMakeLists.txt
++++ b/pipe/linux/CMakeLists.txt
+@@ -124,4 +124,3 @@
+     DOWNLOAD_COMMAND
+         ${CMAKE_COMMAND} -E remove_directory "${HOSTAP_DIR}" &&
+-        ${CMAKE_COMMAND} -E env --unset=GIT_DIR ${GIT_EXECUTABLE} clone https://github.com/vanilla-wiiu/drc-hostap.git "${HOSTAP_DIR}" &&
+-        ${CMAKE_COMMAND} -E env --unset=GIT_DIR ${GIT_EXECUTABLE} -C "${HOSTAP_DIR}" checkout a2f705daa143791180754100194c91714f7e8801
++        ${CMAKE_COMMAND} -E copy_directory @hostap@ "${HOSTAP_DIR}"
diff --git a/pkgs/by-name/va/vanilla-wiiu/package.nix b/pkgs/by-name/va/vanilla-wiiu/package.nix
new file mode 100644
index 000000000000..363f4fb0123b
--- /dev/null
+++ b/pkgs/by-name/va/vanilla-wiiu/package.nix
@@ -0,0 +1,84 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  networkmanager,
+  libnl,
+  openssl,
+  git,
+  SDL2,
+  SDL2_ttf,
+  SDL2_image,
+  libwebp,
+  libtiff,
+  ffmpeg,
+  polkit,
+  libxml2,
+  libx11,
+  libGL,
+  libdrm,
+  gitUpdater,
+  replaceVars,
+}:
+stdenv.mkDerivation {
+  pname = "vanilla-wiiu";
+  version = "0-unstable-2026-09-22";
+
+  src = fetchFromGitHub {
+    owner = "vanilla-wiiu";
+    repo = "vanilla";
+    rev = "786e70914ff5edcc6e989fcb237fb04f78eb3151";
+    hash = "sha256-Di825OVklNKZ4kH4hZh/htKuWJrGjIDcLPOtJ33rvok=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    git
+  ];
+
+  buildInputs = [
+    networkmanager
+    libnl
+    openssl
+    SDL2
+    SDL2_ttf
+    SDL2_image
+    libwebp
+    libtiff
+    ffmpeg
+    polkit
+    libxml2
+    libx11
+    libGL
+    libdrm
+  ];
+
+  patches = [
+    ./fix-sdl2-include.patch
+    (replaceVars ./override-drc-hostap.patch {
+      hostap = fetchFromGitHub {
+        owner = "vanilla-wiiu";
+        repo = "drc-hostap";
+        rev = "a2f705daa143791180754100194c91714f7e8801";
+        hash = "sha256-x99Nn7Gknx09vePQy1bKQPspPLBoUUeRJa1kLJQLkqk=";
+      };
+    })
+  ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Software clone of the Wii U gamepad";
+    homepage = "https://github.com/vanilla-wiiu/vanilla";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ headblockhead ];
+    mainProgram = "vanilla";
+    platforms = lib.platforms.linux;
+  };
+}
