From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/32] projectm_3: move to by-name/
Date: Tue, 21 Oct 2025 00:10:28 +0000
Message-ID: <454032.patch.b2ed4d386a81@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/b2ed4d386a8178619db0fa00e9df664573c18595
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/projectm_3/default.nix | 68 -------------------
 pkgs/by-name/pr/projectm_3/package.nix        | 68 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 68 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/applications/audio/projectm_3/default.nix
 create mode 100644 pkgs/by-name/pr/projectm_3/package.nix

diff --git a/pkgs/applications/audio/projectm_3/default.nix b/pkgs/applications/audio/projectm_3/default.nix
deleted file mode 100644
index 09db5ad83393..000000000000
--- a/pkgs/applications/audio/projectm_3/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  stdenv,
-  mkDerivation,
-  lib,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  SDL2,
-  qtdeclarative,
-  libpulseaudio,
-  glm,
-  which,
-}:
-
-mkDerivation rec {
-  pname = "projectm";
-  version = "3.1.12";
-
-  src = fetchFromGitHub {
-    owner = "projectM-visualizer";
-    repo = "projectM";
-    rev = "v${version}";
-    sha256 = "sha256-oEfOx93JyR94II5NkUCvMwqxuV7ktpOHZ8PNMLCiqDw=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-    which
-  ];
-
-  buildInputs = [
-    SDL2
-    qtdeclarative
-    libpulseaudio
-    glm
-  ];
-
-  configureFlags = [
-    "--enable-qt"
-    "--enable-sdl"
-  ];
-
-  fixupPhase =
-    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-      # NOTE: 2019-10-05: Upstream inserts the src path buring build into ELF rpath, so must delete it out
-      # upstream report: https://github.com/projectM-visualizer/projectm/issues/245
-      for entry in $out/bin/* ; do
-        patchelf --set-rpath "$(patchelf --print-rpath $entry | tr ':' '\n' | grep -v 'src/libprojectM' | tr '\n' ':')" "$entry"
-      done
-    ''
-    + ''
-      wrapQtApp $out/bin/projectM-pulseaudio
-      rm $out/bin/projectM-unittest
-    '';
-
-  meta = {
-    homepage = "https://github.com/projectM-visualizer/projectm";
-    description = "Cross-platform Milkdrop-compatible music visualizer";
-    license = lib.licenses.lgpl21;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-    longDescription = ''
-      The open-source project that reimplements the esteemed Winamp Milkdrop by Geiss in a more modern, cross-platform reusable library.
-      Read an audio input and produces mesmerizing visuals, detecting tempo, and rendering advanced equations into a limitless array of user-contributed visualizations.
-    '';
-  };
-}
diff --git a/pkgs/by-name/pr/projectm_3/package.nix b/pkgs/by-name/pr/projectm_3/package.nix
new file mode 100644
index 000000000000..fb283966c723
--- /dev/null
+++ b/pkgs/by-name/pr/projectm_3/package.nix
@@ -0,0 +1,68 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  SDL2,
+  libpulseaudio,
+  glm,
+  which,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "projectm";
+  version = "3.1.12";
+
+  src = fetchFromGitHub {
+    owner = "projectM-visualizer";
+    repo = "projectM";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oEfOx93JyR94II5NkUCvMwqxuV7ktpOHZ8PNMLCiqDw=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+    which
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    SDL2
+    libsForQt5.qtdeclarative
+    libpulseaudio
+    glm
+  ];
+
+  configureFlags = [
+    "--enable-qt"
+    "--enable-sdl"
+  ];
+
+  fixupPhase =
+    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      # NOTE: 2019-10-05: Upstream inserts the src path buring build into ELF rpath, so must delete it out
+      # upstream report: https://github.com/projectM-visualizer/projectm/issues/245
+      for entry in $out/bin/* ; do
+        patchelf --set-rpath "$(patchelf --print-rpath $entry | tr ':' '\n' | grep -v 'src/libprojectM' | tr '\n' ':')" "$entry"
+      done
+    ''
+    + ''
+      wrapQtApp $out/bin/projectM-pulseaudio
+      rm $out/bin/projectM-unittest
+    '';
+
+  meta = {
+    homepage = "https://github.com/projectM-visualizer/projectm";
+    description = "Cross-platform Milkdrop-compatible music visualizer";
+    license = lib.licenses.lgpl21;
+    platforms = lib.platforms.unix;
+    maintainers = [ ];
+    longDescription = ''
+      The open-source project that reimplements the esteemed Winamp Milkdrop by Geiss in a more modern, cross-platform reusable library.
+      Read an audio input and produces mesmerizing visuals, detecting tempo, and rendering advanced equations into a limitless array of user-contributed visualizations.
+    '';
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77825ef64ec5..96ce666dc72a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3833,8 +3833,6 @@ with pkgs;
 
   polaris-web = callPackage ../servers/polaris/web.nix { };
 
-  projectm_3 = libsForQt5.callPackage ../applications/audio/projectm_3 { };
-
   proxmark3 = libsForQt5.callPackage ../tools/security/proxmark3/default.nix { };
 
   pycflow2dot = with python3.pkgs; toPythonApplication pycflow2dot;
