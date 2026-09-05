From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vanilla-wiiu: init at 0-unstable-2026-09-03
Date: Sat, 05 Sep 2026 13:26:39 +0000
Message-ID: <560207.patch.824042d1bbf7@nixpkgs.nixlore.dev>
In-Reply-To: <560207@nixpkgs.nixlore.dev>
References: <560207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560207/commits/824042d1bbf774470c90f4ab21dffd0849cee877
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../va/vanilla-wiiu/hostap-nix-source.patch   |  14 +++
 pkgs/by-name/va/vanilla-wiiu/package.nix      | 114 ++++++++++++++++++
 2 files changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/va/vanilla-wiiu/hostap-nix-source.patch
 create mode 100644 pkgs/by-name/va/vanilla-wiiu/package.nix

diff --git a/pkgs/by-name/va/vanilla-wiiu/hostap-nix-source.patch b/pkgs/by-name/va/vanilla-wiiu/hostap-nix-source.patch
new file mode 100644
index 000000000000..d2ad5c1bd115
--- /dev/null
+++ b/pkgs/by-name/va/vanilla-wiiu/hostap-nix-source.patch
@@ -0,0 +1,14 @@
+--- a/pipe/linux/CMakeLists.txt
++++ b/pipe/linux/CMakeLists.txt
+@@ -99,10 +99,7 @@
+     #       setting GIT_DIR=. which fucks this up. So we have to write our own
+     #       DOWNLOAD_COMMAND which explicitly unsets GIT_DIR to solve that.
+     #GIT_REPOSITORY https://github.com/vanilla-wiiu/drc-hostap.git
+-    DOWNLOAD_COMMAND
+-        ${CMAKE_COMMAND} -E remove_directory "${HOSTAP_DIR}" &&
+-        ${CMAKE_COMMAND} -E env --unset=GIT_DIR ${GIT_EXECUTABLE} clone https://github.com/vanilla-wiiu/drc-hostap.git "${HOSTAP_DIR}" &&
+-        ${CMAKE_COMMAND} -E env --unset=GIT_DIR ${GIT_EXECUTABLE} -C "${HOSTAP_DIR}" checkout a2f705daa143791180754100194c91714f7e8801
++    DOWNLOAD_COMMAND ${CMAKE_COMMAND} -E copy_directory @DRC_HOSTAP_SRC@ "${HOSTAP_DIR}"
+     CONFIGURE_COMMAND ${CMAKE_COMMAND} -E copy_if_different conf/wpa_supplicant.config wpa_supplicant/.config
+     BUILD_COMMAND env ${HOSTAP_ENV} make -C wpa_supplicant clean &&
+     env ${HOSTAP_ENV} make -C wpa_supplicant -j${CMAKE_BUILD_PARALLEL_LEVEL} libwpa_supplicant.a libwpa_client.a
diff --git a/pkgs/by-name/va/vanilla-wiiu/package.nix b/pkgs/by-name/va/vanilla-wiiu/package.nix
new file mode 100644
index 000000000000..e86a67c27e34
--- /dev/null
+++ b/pkgs/by-name/va/vanilla-wiiu/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ffmpeg,
+  networkmanager,
+  SDL2,
+  SDL2_ttf,
+  SDL2_image,
+  openssl,
+  pkg-config,
+  glib,
+  libnl,
+  git,
+  libwebp,
+  libtiff,
+  polkit,
+  libxml2,
+  libx11,
+  autoAddDriverRunpath,
+  unstableGitUpdater,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vanilla-wiiu";
+  version = "0-unstable-2026-09-13";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "vanilla-wiiu";
+    repo = "vanilla";
+    rev = "7151067c1f395ac25b92c4bc60a6c0d31f5847fd";
+    hash = "sha256-ft1EAJLuY5BGXl6PQuD18kS7Tjmessmmqpq7jbgJ+GQ=";
+    fetchSubmodules = true;
+  };
+
+  drc-hostap-src = fetchFromGitHub {
+    owner = "vanilla-wiiu";
+    repo = "drc-hostap";
+    rev = "257096accc39f9c2750a7718ff5751108d15f668";
+    hash = "sha256-W6oSFMym9vOK6Q7EQA0yyGuCqJmSNKD0Ff21lLSWkAg=";
+  };
+
+  patches = [ ./hostap-nix-source.patch ];
+
+  postPatch = ''
+    substituteInPlace pipe/linux/CMakeLists.txt \
+      --replace-fail '@DRC_HOSTAP_SRC@' '${finalAttrs.drc-hostap-src}'
+
+    substituteInPlace gui/ui/ui_sdl.c \
+      --replace-fail '<SDL_image.h>' '<SDL2/SDL_image.h>' \
+      --replace-fail '<SDL_ttf.h>' '<SDL2/SDL_ttf.h>'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    git
+  ];
+
+  buildInputs = [
+    ffmpeg
+    networkmanager
+    libnl
+    glib
+    SDL2
+    SDL2_ttf
+    SDL2_image
+    openssl
+    libwebp
+    libtiff
+    polkit
+    libxml2
+    libx11
+    autoAddDriverRunpath
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
+  postInstall = ''
+    # namespace to match pname
+    mv "$out/bin/vanilla" "$out/bin/vanilla-wiiu"
+    mv "$out/bin/vanilla-pipe" "$out/bin/vanilla-wiiu-pipe"
+    substituteInPlace "$out/share/applications/com.mattkc.vanilla.desktop" \
+      --replace-fail "Exec=vanilla" "Exec=vanilla-wiiu"
+
+    # unsure whether these are dev artifacts or genuine required libraries. As far as I can tell, they're dev artifacts
+    moveToOutput "lib/*.a" "$dev"
+  '';
+
+  # should be able to handle occasional updates at this time
+  passthru.updateScript = unstableGitUpdater {
+    branch = "master";
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "";
+    homepage = "https://github.com/vanilla-wiiu/vanilla";
+    changelog = "https://github.com/vanilla-wiiu/vanilla/releases/tag/continuous";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ mistyttm ];
+    mainProgram = "vanilla-wiiu";
+    platforms = lib.platforms.all;
+  };
+})
