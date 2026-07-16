From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioquake3: 0-unstable-2025-05-15 -> 0-unstable-2026-07-19
Date: Thu, 16 Jul 2026 11:13:31 +0000
Message-ID: <542537.patch.afa5cff636fe@nixpkgs.nixlore.dev>
In-Reply-To: <542537@nixpkgs.nixlore.dev>
References: <542537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542537/commits/afa5cff636fe6c607da7bd54047036a6eabbf206
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ioquake3/Makefile.local |  6 --
 pkgs/by-name/io/ioquake3/package.nix    | 88 ++++++++-----------------
 2 files changed, 29 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/io/ioquake3/Makefile.local

diff --git a/pkgs/by-name/io/ioquake3/Makefile.local b/pkgs/by-name/io/ioquake3/Makefile.local
deleted file mode 100644
index 9f487970eabc..000000000000
--- a/pkgs/by-name/io/ioquake3/Makefile.local
+++ /dev/null
@@ -1,6 +0,0 @@
-USE_CURL = 1
-USE_CURL_DLOPEN = 0
-USE_FREETYPE = 1
-USE_INTERNAL_LIBS = 0
-USE_OPENAL = 1
-USE_OPENAL_DLOPEN = 0
diff --git a/pkgs/by-name/io/ioquake3/package.nix b/pkgs/by-name/io/ioquake3/package.nix
index d10726ced535..802c519e74a9 100644
--- a/pkgs/by-name/io/ioquake3/package.nix
+++ b/pkgs/by-name/io/ioquake3/package.nix
@@ -20,97 +20,67 @@
   mumble,
   unstableGitUpdater,
   bc,
-  buildPackages,
+  cmake,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ioquake3";
-  version = "0-unstable-2025-05-15";
+  version = "0-unstable-2026-07-19";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ioquake";
     repo = "ioq3";
-    rev = "8d2c2b42a55598d99873203194d13161ec2789c6";
-    hash = "sha256-OszPRlS5NTvajDZhtGw2wa275O8YodkIgiBz3POouYs=";
+    rev = "588393618dbc82e7207c21c6ddecca229944a03a";
+    hash = "sha256-BiyBg+Jy8V2v119NqcX/YUwDb8zZdq7+FfjWNenaEA4=";
   };
 
-  makeFlags = [
-    "ARCH=${stdenv.hostPlatform.parsed.cpu.name}"
-    "NO_STRIP=1"
-  ];
-
   nativeBuildInputs = [
+    bc
+    cmake
     copyDesktopItems
     makeBinaryWrapper
     pkg-config
     which
-    bc
   ];
 
   buildInputs = [
     SDL2
-    libGL
-    openal
     curl
-    speex
-    opusfile
+    freetype
+    libGL
+    libjpeg
     libogg
     libvorbis
-    libjpeg
-    freetype
     mumble
+    openal
+    opusfile
+    speex
   ];
 
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-
   enableParallelBuilding = true;
 
-  preConfigure = ''
-    cp ${./Makefile.local} ./Makefile.local
-  '';
-
-  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace Makefile \
-      --replace-fail \
-        "-I/Library/Frameworks/SDL2.framework/Headers" \
-        "-I${lib.getDev SDL2}/include/SDL2" \
-      --replace-fail \
-        "CLIENT_LIBS += -framework SDL2" \
-        "CLIENT_LIBS += -L${lib.getLib SDL2}/lib -lSDL2" \
-      --replace-fail \
-        "RENDERER_LIBS += -framework SDL2" \
-        "RENDERER_LIBS += -L${lib.getLib SDL2}/lib -lSDL2" \
-      --replace-fail \
-        "-I/System/Library/Frameworks/OpenAL.framework/Headers" \
-        "-I${lib.getDev openal}/include/AL" \
-      --replace-fail \
-        "CLIENT_LIBS += -framework OpenAL" \
-        "CLIENT_LIBS += -L${lib.getLib openal}/lib -lopenal" \
-      --replace-fail \
-        "TOOLS_CC = gcc" \
-        "TOOLS_CC = clang"
-  '';
-
-  postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    echo "Building Application Bundle for Darwin / macOS"
-    # The following script works without extensive patching (see preBuild), as the regular buil already
-    # built all the c code and libraries.
-    ./make-macosx.sh ${stdenv.hostPlatform.darwinArch}
-  '';
-
-  installTargets = [ "copyfiles" ];
-
-  installFlags = [ "COPYDIR=$(out)/share/ioquake3" ];
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/share/ioquake3"
+    (lib.cmakeBool "USE_INTERNAL_LIBS" true)
+  ];
 
   postInstall = ''
-    install -Dm644 misc/quake3.svg $out/share/icons/hicolor/scalable/apps/ioquake3.svg
-
-    makeWrapper $out/share/ioquake3/ioquake3.* $out/bin/ioquake3
-    makeWrapper $out/share/ioquake3/ioq3ded.* $out/bin/ioq3ded
+    install -Dm644 ${finalAttrs.src}/misc/quake3.svg \
+      $out/share/icons/hicolor/scalable/apps/ioquake3.svg
+    makeWrapper $out/share/ioquake3/ioq3ded $out/bin/ioq3ded
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    makeWrapper $out/share/ioquake3/ioquake3 $out/bin/ioquake3
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/Applications
-    mv build/release-darwin-${stdenv.hostPlatform.darwinArch}/ioquake3.app $out/Applications/
+    mv $out/share/ioquake3/ioquake3.app $out/Applications/
+    mkdir -p $out/bin
+    makeWrapper $out/Applications/ioquake3.app/Contents/MacOS/ioquake3 $out/bin/ioquake3
+    makeWrapper $out/share/ioquake3/ioq3ded $out/Applications/ioquake3.app/Contents/MacOS/ioq3ded
   '';
 
   desktopItems = [
