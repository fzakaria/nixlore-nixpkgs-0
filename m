From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/37] openshot-qt: 3.3.0 -> 3.5.1-unstable-2026-04-22, migrate to qt6
Date: Wed, 14 Jan 2026 23:21:23 +0000
Message-ID: <480196.patch.e217a25c1baa@nixpkgs.nixlore.dev>
In-Reply-To: <480196@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196/commits/e217a25c1baa503e10fbeaf361cc25a8a00ab5e4
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/openshot-qt/default.nix             | 100 ------------------
 pkgs/by-name/op/openshot-qt/package.nix       |  76 +++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 76 insertions(+), 102 deletions(-)
 delete mode 100644 pkgs/applications/video/openshot-qt/default.nix
 create mode 100644 pkgs/by-name/op/openshot-qt/package.nix

diff --git a/pkgs/applications/video/openshot-qt/default.nix b/pkgs/applications/video/openshot-qt/default.nix
deleted file mode 100644
index d65bde5d4c85..000000000000
--- a/pkgs/applications/video/openshot-qt/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  stdenv,
-  mkDerivationWith,
-  fetchFromGitHub,
-  doxygen,
-  gtk3,
-  libopenshot,
-  python3,
-  qtbase,
-  qtsvg,
-  qtwayland,
-  wayland,
-  waylandSupport ? stdenv.hostPlatform.isLinux,
-  wrapGAppsHook3,
-}:
-
-let
-  pname = "openshot-qt";
-  version = "3.3.0";
-  src = fetchFromGitHub {
-    owner = "OpenShot";
-    repo = "openshot-qt";
-    tag = "v${version}";
-    hash = "sha256-+QI1772ys1Czd+KSVBAdAUjLg9mUcMZs+UhkNljY7nQ=";
-  };
-in
-mkDerivationWith python3.pkgs.buildPythonApplication {
-  format = "setuptools";
-  inherit pname version src;
-
-  outputs = [ "out" ]; # "lib" can't be split
-
-  nativeBuildInputs = [
-    doxygen
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-  ]
-  ++ lib.optionals waylandSupport [
-    qtwayland
-    wayland
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    httplib2
-    libopenshot
-    pyqtwebengine
-    pyzmq
-    requests
-    sip
-  ];
-
-  strictDeps = true;
-
-  preConfigure = ''
-    # the builder tries to create caching directories during install
-    export HOME=$(mktemp -d)
-  '';
-
-  doCheck = false;
-
-  dontWrapGApps = true;
-  dontWrapQtApps = true;
-
-  postFixup = ''
-    wrapProgram $out/bin/openshot-qt \
-  ''
-  # Fix toolbar icons on Darwin
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    --suffix QT_PLUGIN_PATH : "${lib.getBin qtsvg}/${qtbase.qtPluginPrefix}" \
-  ''
-  + ''
-    "''${gappsWrapperArgs[@]}" \
-    "''${qtWrapperArgs[@]}"
-  '';
-
-  passthru = {
-    inherit libopenshot;
-    inherit (libopenshot) libopenshot-audio;
-  };
-
-  meta = {
-    homepage = "http://openshot.org/";
-    description = "Free, open-source video editor";
-    longDescription = ''
-      OpenShot Video Editor is a free, open-source video editor for Linux.
-      OpenShot can take your videos, photos, and music files and help you create
-      the film you have always dreamed of. Easily add sub-titles, transitions,
-      and effects, and then export your film to DVD, YouTube, Vimeo, Xbox 360,
-      and many other common formats.
-    '';
-    license = with lib.licenses; [ gpl3Plus ];
-    mainProgram = "openshot-qt";
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/op/openshot-qt/package.nix b/pkgs/by-name/op/openshot-qt/package.nix
new file mode 100644
index 000000000000..7e84ad63bed9
--- /dev/null
+++ b/pkgs/by-name/op/openshot-qt/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  fetchFromGitHub,
+  doxygen,
+  gtk3,
+  libopenshot,
+  wrapGAppsHook3,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "openshot-qt";
+  version = "3.5.1-unstable-2026-04-22";
+  src = fetchFromGitHub {
+    owner = "OpenShot";
+    repo = "openshot-qt";
+    rev = "930ff919762570eaf35a879574da8f8da9f196be";
+    hash = "sha256-o0BPEzkEAyoZkPkiR9G8i2nANgDFI4wjD5b9hGOqB0c=";
+  };
+  format = "setuptools";
+
+  outputs = [ "out" ]; # "lib" can't be split
+
+  nativeBuildInputs = [
+    doxygen
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    httplib2
+    libopenshot
+    pyzmq
+    requests
+    sip
+    pyside6
+  ];
+
+  strictDeps = true;
+
+  doCheck = false;
+
+  dontWrapGApps = true;
+  dontWrapQtApps = true;
+
+  # https://github.com/OpenShot/openshot-qt/blob/930ff919762570eaf35a879574da8f8da9f196be/src/launch.py#L86
+  # imports qt_api.py from its own site-packages directory
+  postFixup = ''
+    wrapProgram $out/bin/openshot-qt \
+      --prefix PYTHONPATH : "$out/${python3Packages.python.sitePackages}/openshot_qt"
+  '';
+
+  passthru = {
+    inherit libopenshot;
+    inherit (libopenshot) libopenshot-audio;
+  };
+
+  meta = {
+    homepage = "http://openshot.org/";
+    description = "Free, open-source video editor";
+    longDescription = ''
+      OpenShot Video Editor is a free, open-source video editor for Linux.
+      OpenShot can take your videos, photos, and music files and help you create
+      the film you have always dreamed of. Easily add sub-titles, transitions,
+      and effects, and then export your film to DVD, YouTube, Vimeo, Xbox 360,
+      and many other common formats.
+    '';
+    license = with lib.licenses; [ gpl3Plus ];
+    mainProgram = "openshot-qt";
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8038e21799d1..0e930be30fd5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4325,8 +4325,6 @@ with pkgs;
   graalvmPackages = recurseIntoAttrs (callPackage ../development/compilers/graalvm { });
   buildGraalvmNativeImage = callPackage ../build-support/build-graalvm-native-image { };
 
-  openshot-qt = libsForQt5.callPackage ../applications/video/openshot-qt { };
-
   inherit (callPackage ../development/compilers/julia { })
     julia_110-bin
     julia_111-bin
