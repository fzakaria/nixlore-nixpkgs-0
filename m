From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] sdl-kitchensink: init at 1.0.13
Date: Thu, 10 Dec 2026 17:36:37 +0000
Message-ID: <600436.patch.434e2fa06a23@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/434e2fa06a233dc9104ffdb5b0e1428752f5ccd6
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.x is available, but only currently planned consumer of this needs 1.x API.
---
 pkgs/by-name/sd/sdl-kitchensink/package.nix | 85 +++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/sd/sdl-kitchensink/package.nix

diff --git a/pkgs/by-name/sd/sdl-kitchensink/package.nix b/pkgs/by-name/sd/sdl-kitchensink/package.nix
new file mode 100644
index 000000000000..35f187aa648c
--- /dev/null
+++ b/pkgs/by-name/sd/sdl-kitchensink/package.nix
@@ -0,0 +1,85 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  testers,
+  cmake,
+  doxygen,
+  ffmpeg,
+  libass,
+  SDL2,
+  buildShared ? !stdenv.hostPlatform.isStatic,
+  buildStatic ? stdenv.hostPlatform.isStatic,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sdl-kitchensink";
+  version = "1.0.13";
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "katajakasa";
+    repo = "SDL_kitchensink";
+    tag = finalAttrs.version;
+    hash = "sha256-jcl8CmYLIldRMZBrygDf8MxSPgLU9diu6rAtwEqXM20=";
+  };
+
+  postPatch =
+    # Custom module adds Cocoa framework incorrectly on Darwin, use upstream one instead.
+    ''
+      rm -v cmake/FindSDL2.cmake
+    ''
+    + ''
+      substituteInPlace Doxyfile \
+        --replace-fail \
+          'OUTPUT_DIRECTORY       = docs/' \
+          "OUTPUT_DIRECTORY       = $doc/share/doc/SDL_kitchensink"
+    '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+  ];
+
+  buildInputs = [
+    ffmpeg
+    libass
+    SDL2
+  ];
+
+  cmakeFlags = [
+    (lib.strings.cmakeBool "BUILD_SHARED" buildShared)
+    (lib.strings.cmakeBool "BUILD_STATIC" buildStatic)
+    (lib.strings.cmakeBool "BUILD_EXAMPLES" false)
+    (lib.strings.cmakeBool "USE_DYNAMIC_LIBASS" false) # actually link against it please
+  ];
+
+  postInstall = ''
+    mkdir -p $doc/share/doc/SDL_kitchensink
+    make docs
+  '';
+
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
+
+  meta = {
+    description = "FFmpeg and SDL2 based library for audio and video playback";
+    homepage = "https://github.com/katajakasa/SDL_kitchensink";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.OPNA2608 ];
+    pkgConfigModules = [
+      "SDL_kitchensink"
+    ];
+    platforms = lib.platforms.all;
+  };
+})
