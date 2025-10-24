From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] openxcom: move to by-name/
Date: Fri, 24 Oct 2025 23:58:28 +0000
Message-ID: <455402.patch.cdfda72c650a@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/cdfda72c650a072ee51083f78166f89801687580
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openxcom/package.nix | 56 ++++++++++++++++++++++++++++
 pkgs/games/openxcom/default.nix      | 56 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 56 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/op/openxcom/package.nix
 delete mode 100644 pkgs/games/openxcom/default.nix

diff --git a/pkgs/by-name/op/openxcom/package.nix b/pkgs/by-name/op/openxcom/package.nix
new file mode 100644
index 000000000000..275c1191ef8c
--- /dev/null
+++ b/pkgs/by-name/op/openxcom/package.nix
@@ -0,0 +1,56 @@
+{
+  boost,
+  cmake,
+  fetchFromGitHub,
+  lib,
+  libGLU,
+  libGL,
+  openssl,
+  pkg-config,
+  SDL_compat,
+  SDL_image,
+  SDL_mixer,
+  SDL_gfx,
+  stdenv,
+  yaml-cpp,
+  zlib,
+}:
+
+stdenv.mkDerivation {
+  pname = "openxcom";
+  version = "1.0.0-unstable-2025-09-28";
+
+  src = fetchFromGitHub {
+    owner = "OpenXcom";
+    repo = "OpenXcom";
+    rev = "0f262a10ff447d09571375cef6e646f70868dae2";
+    hash = "sha256-q36Lx+PRFKhL87hZr2INcjlxNUX5Y5k8YkA9WDEjagQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    libGL
+    libGLU
+    SDL_compat
+    SDL_gfx
+    SDL_image
+    SDL_mixer
+    yaml-cpp
+    openssl
+    zlib
+  ];
+
+  meta = {
+    description = "Open source clone of UFO: Enemy Unknown";
+    mainProgram = "openxcom";
+    homepage = "https://openxcom.org";
+    license = lib.licenses.gpl3;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/games/openxcom/default.nix b/pkgs/games/openxcom/default.nix
deleted file mode 100644
index e17ea01a0e8d..000000000000
--- a/pkgs/games/openxcom/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  boost,
-  cmake,
-  fetchFromGitHub,
-  lib,
-  libGLU,
-  libGL,
-  openssl,
-  pkg-config,
-  SDL,
-  SDL_image,
-  SDL_mixer,
-  SDL_gfx,
-  stdenv,
-  yaml-cpp,
-  zlib,
-}:
-
-stdenv.mkDerivation {
-  pname = "openxcom";
-  version = "1.0.0-unstable-2025-09-28";
-
-  src = fetchFromGitHub {
-    owner = "OpenXcom";
-    repo = "OpenXcom";
-    rev = "0f262a10ff447d09571375cef6e646f70868dae2";
-    hash = "sha256-q36Lx+PRFKhL87hZr2INcjlxNUX5Y5k8YkA9WDEjagQ=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    boost
-    libGL
-    libGLU
-    SDL
-    SDL_gfx
-    SDL_image
-    SDL_mixer
-    yaml-cpp
-    openssl
-    zlib
-  ];
-
-  meta = {
-    description = "Open source clone of UFO: Enemy Unknown";
-    mainProgram = "openxcom";
-    homepage = "https://openxcom.org";
-    license = lib.licenses.gpl3;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4009daf8a6dc..4cf105e26898 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13267,8 +13267,6 @@ with pkgs;
   openttd-grfcodec = callPackage ../games/openttd/grfcodec.nix { };
   openttd-nml = callPackage ../games/openttd/nml.nix { };
 
-  openxcom = callPackage ../games/openxcom { SDL = SDL_compat; };
-
   openxray = callPackage ../games/openxray {
     # Builds with Clang, but hits an assertion failure unless GCC is used
     # https://github.com/OpenXRay/xray-16/issues/1224
