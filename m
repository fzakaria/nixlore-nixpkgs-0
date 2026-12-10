From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] planetblupi: init at 1.16.0-beta1
Date: Thu, 10 Dec 2026 17:36:38 +0000
Message-ID: <600436.patch.8ce158d87d47@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/8ce158d87d47c7f544294336f94f478cee4b3f1b
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Rafael Ieda <git@ieda.me>
---
 pkgs/by-name/pl/planetblupi/package.nix | 108 ++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/pl/planetblupi/package.nix

diff --git a/pkgs/by-name/pl/planetblupi/package.nix b/pkgs/by-name/pl/planetblupi/package.nix
new file mode 100644
index 000000000000..7bff2517c230
--- /dev/null
+++ b/pkgs/by-name/pl/planetblupi/package.nix
@@ -0,0 +1,108 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  argagg,
+  cmake,
+  gettext,
+  libintl,
+  pkg-config,
+  ronn,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  SDL2_ttf,
+  sdl-kitchensink,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "planetblupi";
+  version = "1.16.0-beta1";
+
+  src = fetchFromGitHub {
+    owner = "blupi-games";
+    repo = "planetblupi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UyL/g36OF/iXOwoc4sAraZRhIPmz3xvmoM/WT/k8ZjU=";
+  };
+
+  postPatch =
+    # CMake 3.2 minimum gets rejected by CMake 4.x
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail \
+          'cmake_minimum_required (VERSION 3.2)' \
+          'cmake_minimum_required (VERSION 3.5)'
+    ''
+    # Custom module adds Cocoa framework incorrectly on Darwin, use upstream one instead.
+    + ''
+      rm -v cmake/FindSDL2.cmake
+    ''
+    # Adjust license location. $out makes the text go off the screen.
+    + ''
+      substituteInPlace src/event.cxx resources/po/*.po \
+        --replace-fail \
+          ' share/doc' \
+          ' $(which planetblupi)/../../share/doc'
+    ''
+    # Fullscreen behaves abit buggy, change default to windowed.
+    + ''
+      substituteInPlace resources/data/config.json \
+        --replace-fail \
+          '"fullscreen": true' \
+          '"fullscreen": false'
+    '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    gettext
+    pkg-config
+    ronn
+  ];
+
+  buildInputs = [
+    argagg
+    libintl
+    SDL2
+    SDL2_image
+    SDL2_mixer
+    SDL2_ttf
+    sdl-kitchensink
+  ];
+
+  cmakeFlags = [
+    (lib.strings.cmakeBool "PB_HTTP_VERSION_CHECK" false)
+  ];
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Real-time strategy game for ages 12 and up";
+    longDescription = ''
+      Planet Blupi (also known as Planet Eggbert) is a strategy and adventure game. It subtly blends action with
+      thought-provoking challenges. Behind the quiet and gentle facade, you'll enjoy a fascinating diversion full of
+      surprises. Planet Blupi is ideal for ages 12 to 99.
+
+      This version contains over 30 missions and a built in editor, which enables you to construct your own missions.
+
+      The game was freed (source code and all art files) and ported to all major platforms (Linux, macOS and Windows)
+      for its 20th anniversary.
+
+      This freed release has mostly the same look and functionalities that the original version of 1997, but with a
+      portable code and some bugfixes.
+    '';
+    homepage = "https://www.blupi.org/planet/index.html";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "planetblupi";
+    maintainers = [ lib.maintainers.OPNA2608 ];
+    platforms = with lib.platforms; unix ++ windows;
+    # https://github.com/blupi-games/planetblupi/issues/119
+    badPlatforms = lib.platforms.bigEndian;
+  };
+})
