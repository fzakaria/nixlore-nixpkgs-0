From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/29] csound: move to by-name/
Date: Sat, 18 Oct 2025 15:24:34 +0000
Message-ID: <453254.patch.e782bbc1768c@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/e782bbc1768c7342ade0c27e30607e1bdda0d3a6
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/csound/default.nix | 90 ----------------------
 pkgs/by-name/cs/csound/package.nix         | 90 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 90 insertions(+), 92 deletions(-)
 delete mode 100644 pkgs/applications/audio/csound/default.nix
 create mode 100644 pkgs/by-name/cs/csound/package.nix

diff --git a/pkgs/applications/audio/csound/default.nix b/pkgs/applications/audio/csound/default.nix
deleted file mode 100644
index 965ff2310bad..000000000000
--- a/pkgs/applications/audio/csound/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  libsndfile,
-  libsamplerate,
-  flex,
-  bison,
-  boost,
-  gettext,
-  portaudio,
-  alsa-lib ? null,
-  libpulseaudio ? null,
-  libjack2 ? null,
-  liblo ? null,
-  ladspa-sdk ? null,
-  fluidsynth ? null,
-  # , gmm ? null  # opcodes don't build with gmm 5.1
-  eigen ? null,
-  curl ? null,
-  tcltk ? null,
-  fltk ? null,
-}:
-
-stdenv.mkDerivation {
-  pname = "csound";
-  version = "6.18.1-unstable-2024-07-02";
-
-  hardeningDisable = [ "format" ];
-
-  src = fetchFromGitHub {
-    owner = "csound";
-    repo = "csound";
-    rev = "2536da284dd70ec7272040cb0763f70ae57123c4";
-    sha256 = "sha256-NDYltwmjBsX1DWCjy8/4cXMSl3/mK+HaQHSKUmRR9TI=";
-  };
-
-  cmakeFlags = [
-    "-DBUILD_CSOUND_AC=0"
-  ] # fails to find Score.hpp
-  ++ lib.optional stdenv.hostPlatform.isDarwin "-DCS_FRAMEWORK_DEST=${placeholder "out"}/lib"
-  # Ignore gettext in CMAKE_PREFIX_PATH on cross to prevent find_program picking up the wrong gettext
-  ++ lib.optional (
-    stdenv.hostPlatform != stdenv.buildPlatform
-  ) "-DCMAKE_IGNORE_PATH=${lib.getBin gettext}/bin";
-
-  nativeBuildInputs = [
-    cmake
-    flex
-    bison
-    gettext
-  ];
-  buildInputs = [
-    libsndfile
-    libsamplerate
-    boost
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    portaudio
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux (
-    builtins.filter (optional: optional != null) [
-      alsa-lib
-      libpulseaudio
-      libjack2
-      liblo
-      ladspa-sdk
-      fluidsynth
-      eigen
-      curl
-      tcltk
-      fltk
-    ]
-  );
-
-  postInstall = lib.optional stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Library/Frameworks
-    ln -s $out/lib/CsoundLib64.framework $out/Library/Frameworks
-  '';
-
-  meta = with lib; {
-    description = "Sound design, audio synthesis, and signal processing system, providing facilities for music composition and performance on all major operating systems and platforms";
-    homepage = "https://csound.com/";
-    license = licenses.lgpl21Plus;
-    maintainers = [ maintainers.marcweber ];
-    platforms = platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/by-name/cs/csound/package.nix b/pkgs/by-name/cs/csound/package.nix
new file mode 100644
index 000000000000..155fddc1ca92
--- /dev/null
+++ b/pkgs/by-name/cs/csound/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libsndfile,
+  libsamplerate,
+  flex,
+  bison,
+  boost,
+  gettext,
+  portaudio,
+  alsa-lib ? null,
+  libpulseaudio ? null,
+  libjack2 ? null,
+  liblo ? null,
+  ladspa-sdk ? null,
+  fluidsynth ? null,
+  # , gmm ? null  # opcodes don't build with gmm 5.1
+  eigen ? null,
+  curl ? null,
+  tcltk ? null,
+  fltk ? null,
+}:
+
+stdenv.mkDerivation {
+  pname = "csound";
+  version = "6.18.1-unstable-2024-07-02";
+
+  hardeningDisable = [ "format" ];
+
+  src = fetchFromGitHub {
+    owner = "csound";
+    repo = "csound";
+    rev = "2536da284dd70ec7272040cb0763f70ae57123c4";
+    sha256 = "sha256-NDYltwmjBsX1DWCjy8/4cXMSl3/mK+HaQHSKUmRR9TI=";
+  };
+
+  cmakeFlags = [
+    "-DBUILD_CSOUND_AC=0"
+  ] # fails to find Score.hpp
+  ++ lib.optional stdenv.hostPlatform.isDarwin "-DCS_FRAMEWORK_DEST=${placeholder "out"}/lib"
+  # Ignore gettext in CMAKE_PREFIX_PATH on cross to prevent find_program picking up the wrong gettext
+  ++ lib.optional (
+    stdenv.hostPlatform != stdenv.buildPlatform
+  ) "-DCMAKE_IGNORE_PATH=${lib.getBin gettext}/bin";
+
+  nativeBuildInputs = [
+    cmake
+    flex
+    bison
+    gettext
+  ];
+  buildInputs = [
+    libsndfile
+    libsamplerate
+    boost
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    portaudio
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux (
+    builtins.filter (optional: optional != null) [
+      alsa-lib
+      libpulseaudio
+      libjack2
+      liblo
+      ladspa-sdk
+      fluidsynth
+      eigen
+      curl
+      tcltk
+      fltk
+    ]
+  );
+
+  postInstall = lib.optional stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Library/Frameworks
+    ln -s $out/lib/CsoundLib64.framework $out/Library/Frameworks
+  '';
+
+  meta = {
+    description = "Sound design, audio synthesis, and signal processing system, providing facilities for music composition and performance on all major operating systems and platforms";
+    homepage = "https://csound.com/";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ marcweber ];
+    platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9b36909ca43..aeee7b5efd37 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10910,8 +10910,6 @@ with pkgs;
 
   copyq = qt6Packages.callPackage ../applications/misc/copyq { };
 
-  csound = callPackage ../applications/audio/csound { };
-
   csound-qt = libsForQt5.callPackage ../applications/audio/csound/csound-qt { };
 
   codeblocksFull = codeblocks.override { contribPlugins = true; };
