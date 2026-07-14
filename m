From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] flacon: 12.0.0 -> 13.0.1
Date: Tue, 14 Jul 2026 13:04:49 +0000
Message-ID: <541791.patch.f8bbda113985@nixpkgs.nixlore.dev>
In-Reply-To: <541791@nixpkgs.nixlore.dev>
References: <541791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541791/commits/f8bbda113985f20413c44b3a392dee6c6ceda79d
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flacon/package.nix | 64 ++++++++++++++++++------------
 1 file changed, 39 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/fl/flacon/package.nix b/pkgs/by-name/fl/flacon/package.nix
index 5528bc4b42a5..7841cf35e1f3 100644
--- a/pkgs/by-name/fl/flacon/package.nix
+++ b/pkgs/by-name/fl/flacon/package.nix
@@ -5,7 +5,7 @@
   cmake,
   libuchardet,
   pkg-config,
-  shntool,
+  faac,
   flac,
   opus-tools,
   vorbis-tools,
@@ -17,53 +17,67 @@
   monkeys-audio,
   sox,
   gtk3,
-  libsForQt5,
+  qt6,
+  ttaenc,
+  withFaac ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flacon";
-  version = "12.0.0";
+  version = "13.0.1";
 
   src = fetchFromGitHub {
     owner = "flacon";
     repo = "flacon";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-r9SdQg6JTMoGxO2xUtkkBe5F5cajnsndZEq20BjJGuU=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-OsfgaSC6tji653n2V+bMYIJHatax6GsXZ02PH6hnDpk=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
-    libsForQt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
   buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qttools
+    qt6.qtbase
+    qt6.qttools
     libuchardet
     taglib
   ];
 
-  bin_path = lib.makeBinPath [
-    shntool
-    flac
-    opus-tools
-    vorbis-tools
-    mp3gain
-    lame
-    wavpack
-    monkeys-audio
-    vorbisgain
-    sox
-  ];
+  bin_path = lib.makeBinPath (
+    [
+      flac
+      opus-tools
+      vorbis-tools
+      mp3gain
+      lame
+      ttaenc
+      wavpack
+      monkeys-audio
+      vorbisgain
+      sox
+    ]
+    ++ lib.optional withFaac faac
+  );
 
-  postInstall = ''
-    wrapProgram $out/bin/flacon \
-      --suffix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \
-      --prefix PATH : "$bin_path";
-  '';
+  qtWrapperArgs = [
+    "--suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}"
+    "--prefix PATH : ${finalAttrs.bin_path}"
+  ];
 
   meta = {
     description = "Extracts audio tracks from an audio CD image to separate tracks";
+    longDescription = ''
+      Flacon extracts individual tracks from one big audio file containing the
+      entire album of music and saves them as separate audio files. To do this,
+      it uses information from the appropriate CUE file. Besides, Flacon makes
+      it possible to conveniently revise or specify tags both for all tracks
+      at once or for each tag separately.
+
+      Supported input formats: WAV, FLAC, APE, WavPack, True Audio (TTA)
+      Supported output formats: FLAC, WAV, WavPack, AAC, OGG or MP3
+    '';
     mainProgram = "flacon";
     homepage = "https://flacon.github.io/";
     license = lib.licenses.lgpl21;
