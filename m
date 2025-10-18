From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/29] flacon: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:25:00 +0000
Message-ID: <453254.patch.499ee63b0c99@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/499ee63b0c99e000a79989ed1241f93e642dac57
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/flacon/default.nix | 75 ----------------------
 pkgs/by-name/fl/flacon/package.nix         | 73 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 73 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/applications/audio/flacon/default.nix
 create mode 100644 pkgs/by-name/fl/flacon/package.nix

diff --git a/pkgs/applications/audio/flacon/default.nix b/pkgs/applications/audio/flacon/default.nix
deleted file mode 100644
index 988b81e2ffb8..000000000000
--- a/pkgs/applications/audio/flacon/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  libuchardet,
-  pkg-config,
-  shntool,
-  flac,
-  opusTools,
-  vorbis-tools,
-  mp3gain,
-  lame,
-  taglib,
-  wavpack,
-  vorbisgain,
-  monkeysAudio,
-  sox,
-  gtk3,
-  qtbase,
-  qttools,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "flacon";
-  version = "12.0.0";
-
-  src = fetchFromGitHub {
-    owner = "flacon";
-    repo = "flacon";
-    rev = "v${version}";
-    sha256 = "sha256-r9SdQg6JTMoGxO2xUtkkBe5F5cajnsndZEq20BjJGuU=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    qtbase
-    qttools
-    libuchardet
-    taglib
-  ];
-
-  bin_path = lib.makeBinPath [
-    shntool
-    flac
-    opusTools
-    vorbis-tools
-    mp3gain
-    lame
-    wavpack
-    monkeysAudio
-    vorbisgain
-    sox
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/flacon \
-      --suffix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \
-      --prefix PATH : "$bin_path";
-  '';
-
-  meta = with lib; {
-    description = "Extracts audio tracks from an audio CD image to separate tracks";
-    mainProgram = "flacon";
-    homepage = "https://flacon.github.io/";
-    license = licenses.lgpl21;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ snglth ];
-  };
-}
diff --git a/pkgs/by-name/fl/flacon/package.nix b/pkgs/by-name/fl/flacon/package.nix
new file mode 100644
index 000000000000..c592c8432c9d
--- /dev/null
+++ b/pkgs/by-name/fl/flacon/package.nix
@@ -0,0 +1,73 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  libuchardet,
+  pkg-config,
+  shntool,
+  flac,
+  opusTools,
+  vorbis-tools,
+  mp3gain,
+  lame,
+  taglib,
+  wavpack,
+  vorbisgain,
+  monkeysAudio,
+  sox,
+  gtk3,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flacon";
+  version = "12.0.0";
+
+  src = fetchFromGitHub {
+    owner = "flacon";
+    repo = "flacon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r9SdQg6JTMoGxO2xUtkkBe5F5cajnsndZEq20BjJGuU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qttools
+    libuchardet
+    taglib
+  ];
+
+  bin_path = lib.makeBinPath [
+    shntool
+    flac
+    opusTools
+    vorbis-tools
+    mp3gain
+    lame
+    wavpack
+    monkeysAudio
+    vorbisgain
+    sox
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/flacon \
+      --suffix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \
+      --prefix PATH : "$bin_path";
+  '';
+
+  meta = {
+    description = "Extracts audio tracks from an audio CD image to separate tracks";
+    mainProgram = "flacon";
+    homepage = "https://flacon.github.io/";
+    license = lib.licenses.lgpl21;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ snglth ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 42f24d365aa0..81337614ce87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11055,8 +11055,6 @@ with pkgs;
 
   firewalld-gui = firewalld.override { withGui = true; };
 
-  flacon = libsForQt5.callPackage ../applications/audio/flacon { };
-
   fldigi = callPackage ../applications/radio/fldigi {
     hamlib = hamlib_4;
   };
