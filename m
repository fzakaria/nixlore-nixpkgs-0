From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] exult: enable studio, tools, mods and all MIDI backends
Date: Wed, 11 Nov 2026 21:49:18 +0000
Message-ID: <586923.patch.92cf396908ce@nixpkgs.nixlore.dev>
In-Reply-To: <586923@nixpkgs.nixlore.dev>
References: <586923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586923/commits/92cf396908ce69d2b97def738504837588f50d92
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exult/package.nix | 93 ++++++++++++++++++++++++++++---
 1 file changed, 85 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ex/exult/package.nix b/pkgs/by-name/ex/exult/package.nix
index cf016dc8dbe2..26c1c2ce2f28 100644
--- a/pkgs/by-name/ex/exult/package.nix
+++ b/pkgs/by-name/ex/exult/package.nix
@@ -3,16 +3,33 @@
   stdenv,
   fetchFromGitHub,
   SDL2,
+  SDL2_image,
+  alsa-lib,
   autoconf-archive,
   autoreconfHook,
+  bison,
+  fetchzip,
+  flex,
+  fluidsynth,
+  freepats,
+  freetype,
+  gdk-pixbuf,
+  gtk3,
+  icu,
+  libmt32emu,
   libogg,
+  libpng,
   libvorbis,
   libx11,
   nix-update-script,
   pkg-config,
+  soundfont-fluid,
   versionCheckHook,
+  wrapGAppsHook3,
   zlib,
-  enableTools ? false,
+  enableStudio ? true,
+  enableTools ? true,
+  withAudioPack ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,26 +61,86 @@ stdenv.mkDerivation (finalAttrs: {
     autoconf-archive
     autoreconfHook
     pkg-config
-  ];
+  ]
+  ++ lib.optionals enableTools [
+    bison
+    flex
+  ]
+  ++ lib.optionals enableStudio [ wrapGAppsHook3 ];
 
   buildInputs = [
     SDL2
+    fluidsynth
+    libmt32emu
     libogg
+    libpng
     libvorbis
     libx11
     zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ]
+  ++ lib.optionals enableTools [
+    SDL2_image
+    gdk-pixbuf
+  ]
+  ++ lib.optionals enableStudio [
+    freetype
+    gtk3
+    icu
   ];
 
-  configureFlags = [ (lib.enableFeature enableTools "tools") ];
+  configureFlags = [
+    (lib.enableFeature enableTools "tools")
+    (lib.enableFeature enableTools "compiler")
+    (lib.enableFeature enableTools "mods")
+    (lib.enableFeature enableStudio "exult-studio")
+    (lib.enableFeature enableStudio "exult-studio-support")
+    "--enable-midi-sfx"
+  ]
+  ++ lib.optionals enableTools [ "--enable-shp-thumbnailer=ingame" ];
+
+  # mockup check aborts on Darwin
+  doCheck = enableTools && !stdenv.hostPlatform.isDarwin;
+  preCheck = ''
+    export SDL_VIDEODRIVER=dummy
+  '';
+
+  postInstall = ''
+    ln -s ${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2 $out/share/exult/default.sf2
+    cat > $out/share/exult/timidity.cfg <<EOF
+    dir ${freepats}
+    source ${freepats}/freepats.cfg
+    EOF
+  ''
+  + lib.optionalString withAudioPack ''
+    install -Dm644 -t $out/share/exult ${finalAttrs.passthru.audioPack}/*.flx
+    install -Dm644 -t $out/share/exult/music ${finalAttrs.passthru.audioPack}/music/*.ogg
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
+
+  postFixup = lib.optionalString enableStudio ''
+    wrapGApp $out/bin/exult_studio
+  '';
+
+  # only exult_studio uses GTK
+  dontWrapGApps = true;
   enableParallelBuilding = true;
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--use-github-releases"
-      "--version-regex=^v(\\d+\\.\\d+\\.\\d+)$"
-    ];
+  passthru = {
+    audioPack = fetchzip {
+      url = "mirror://sourceforge/exult/exult-data/exult_audio.zip";
+      hash = "sha256-MIbY+6WPpFEvSGQwIX1zzfCy1nI70Ww/ho44oZebXgA=";
+      stripRoot = false;
+    };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--use-github-releases"
+        "--version-regex"
+        "^v(\\d+\\.\\d+\\.\\d+)$"
+      ];
+    };
   };
 
   meta = {
