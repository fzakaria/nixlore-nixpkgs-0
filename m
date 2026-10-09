From: "mdonoughe" <mdonoughe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wargus: provide interface for supplying game assets
Date: Fri, 09 Oct 2026 15:10:01 +0000
Message-ID: <532473.c6083657967@nixpkgs.nixlore.dev>
In-Reply-To: <532473@nixpkgs.nixlore.dev>
References: <532473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532473#issuecomment-6083657967
X-GitHub-Login: mdonoughe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the assets to `propagatedBuildInputs` causes them to be added as dependencies, but I don't know if that's the right thing to do. This PR is clearly better than what's there now, but I've been thinking more and more the right thing to do would be to have a different design that leaves running wartool up to the user.

wartool is run with the `-r` option to rip the audio tracks. This works with Battle.Net Edition, which is what I have, but apparently if it's not Battle.Net Edition the music is CD audio tracks and wartool expects to be reading from a real CD drive. Real CD drives cannot be nix store paths, or at least they shouldn't be.

If you're not using the Battle.Net Edition, I assume you need to run wartool twice if you want to load Beyond the Dark Portal? I haven't seen any documentation. Users don't normally run wartool. When you run wargus without having the game files installed, it asks where to get them from, and at the end it asks you if you want to load additional files from an expansion CD.

If this package doesn't call wartool, it can be built in Hydra and downloaded from the cache instead of needing to be built from source for every user.

Unfortunately, there's a bug in the C++ standard library where when you ask it to recursively copy a read-only directory it makes the target directory read-only before trying to copy the contents of the directory, and Stratagus uses the C++ standard library to copy parts of itself into the data directory it is creating.

copy.patch (std recursive copy replacement)
```patch
diff --git a/gameheaders/stratagus-gameutils.h b/gameheaders/stratagus-gameutils.h
index 042564b19..b62d99d9f 100644
--- a/gameheaders/stratagus-gameutils.h
+++ b/gameheaders/stratagus-gameutils.h
@@ -141,12 +141,19 @@ void copy_dir(fs::path source_folder, fs::path target_folder)
 		}
 		// first delete the target_folder, if it exists, to ensure clean slate
 		fs::remove_all(target_folder);
-	} else {
-		// make the parentdir of the target folder
-		fs::create_directories(target_folder.parent_path());
 	}
-	// now copy the new folder in its place
-	fs::copy(source_folder, target_folder, fs::copy_options::recursive | fs::copy_options::overwrite_existing);
+	// make the target folder
+	fs::create_directories(target_folder);
+	// now copy the folder content
+	for (const auto& entry : fs::recursive_directory_iterator(source_folder)) {
+		auto relative_path = fs::relative(entry.path(), source_folder);
+		auto target_path = target_folder / relative_path;
+		if (entry.is_directory()) {
+			fs::create_directory(target_path);
+		} else {
+			fs::copy(entry.path(), target_path, fs::copy_options::overwrite_existing);
+		}
+	}
 }
 
 #ifdef WIN32
```
stratagus.nix patch to include copy.patch
```patch
diff --git a/pkgs/wargus/stratagus.nix b/pkgs/wargus/stratagus.nix
index e27cb87..844b68d 100644
--- a/pkgs/wargus/stratagus.nix
+++ b/pkgs/wargus/stratagus.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation rec {
     tag = "v${version}";
     sha256 = "sha256-VzTBd+59tGDdgp1ykdqXuBpT2pVHTnR71bb9/EVyW5Q=";
   };
+  patches = [
+    ./copy.patch
+  ];
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail "cmake_minimum_required(VERSION 2.9)" "cmake_minimum_required(VERSION 3.25)"
@@ -51,6 +54,11 @@ stdenv.mkDerivation rec {
     "-DCMAKE_CXX_FLAGS=-Wno-error=format-overflow"
   ];
 
+  postInstall = ''
+    mkdir -p $out/include/stratagus
+    cp -r /build/source/gameheaders $out/include/stratagus/gameheaders
+  '';
+
   meta = {
     description = "Strategy game engine";
     homepage = "https://wargus.github.io/stratagus.html";

```
wargus patch
```patch
diff --git a/pkgs/wargus/default.nix b/pkgs/wargus/default.nix
index 5b5a553..02193be 100644
--- a/pkgs/wargus/default.nix
+++ b/pkgs/wargus/default.nix
@@ -11,51 +11,12 @@
   bzip2,
   libpng,
   ffmpeg,
-  requireFile,
-  gameAssets ? null,
+  innoextract,
+  cdparanoia,
+  kdePackages,
 }:
 let
   stratagus = callPackage ./stratagus.nix { };
-  gameAssets' =
-    if gameAssets != null then
-      gameAssets
-    else
-      requireFile {
-        name = "wargus-assets";
-        hash = lib.fakeHash;
-        message = ''
-          No game assets were provided to wargus! Use an override to provide a 'runCommand' to unpack them.
-
-          Your override will look something like this:
-
-          wargus.override {
-            gameAssets =
-              let
-                assetsSrc = requireFile {
-                  name = "...";
-                  hash = "...";
-                };
-              in
-              runCommand "warcraft2"
-                {
-                  buildInputs = [
-                    unzip
-                    bchunk
-                    p7zip
-                  ];
-                  meta.license = lib.licenses.unfree;
-                }
-                \'\'
-                  unzip ''${assetsSrc} "Warcraft.II.Tides.of.Darkness/Warcraft II - Tides of Darkness (1995)/games/WarcrafD/cd/"{WC2BTDP.img,WC2BTDP.cue}
-                  bchunk "Warcraft.II.Tides.of.Darkness/Warcraft II - Tides of Darkness (1995)/games/WarcrafD/cd/"{WC2BTDP.img,WC2BTDP.cue} WC2BTDP
-                  rm -r Warcraft.II.Tides.of.Darkness
-                  7z x WC2BTDP01.iso
-                  rm WC2BTDP*.{iso,cdr}
-                  cp -r DATA $out
-                \'\';
-          }
-        '';
-      };
 in
 stdenv.mkDerivation rec {
   pname = "wargus";
@@ -79,7 +40,6 @@ stdenv.mkDerivation rec {
     cmake
     pkg-config
     makeWrapper
-    ffmpeg
   ];
   buildInputs = [
     zlib
@@ -88,16 +48,13 @@ stdenv.mkDerivation rec {
   ];
   cmakeFlags = [
     "-DSTRATAGUS=${stratagus}/games/stratagus"
-    "-DSTRATAGUS_INCLUDE_DIR=${stratagus.src}/gameheaders"
+    "-DSTRATAGUS_INCLUDE_DIR=${stratagus}/include/stratagus/gameheaders"
   ];
   postInstall = ''
     makeWrapper $out/games/wargus $out/bin/wargus \
-      --prefix PATH : ${lib.makeBinPath [ "$out" ]}
+      --prefix PATH : ${lib.makeBinPath [ "$out" cdparanoia ffmpeg innoextract kdePackages.kdialog ]}
     substituteInPlace $out/share/applications/wargus.desktop \
       --replace $out/games/wargus $out/bin/wargus
-
-    $out/bin/wartool -v -r ${gameAssets'} $out/share/games/stratagus/wargus
-    ln -s $out/share/games/stratagus/wargus/{contrib/black_title.png,graphics/ui/black_title.png}
   '';
 
   meta = {
```
`gameAssets` is removed again. When you run wargus without the game files bundled, it will ask where the game files are and install into ~/.stratagus/data.Wargus. If you're wanting to preinstall, you can probably add that folder to your nix store and use Home Manager and requireFile to symlink it there, but I think because of the way Wargus works you will need to occasionally reinstall and that's going to be more complicated if Home Manager is trying to make it a link to a store path. I think the reinstalls should be once per Wargus release, and Wargus hasn't made a new release in years.

cdparanoia, innoextract, ffmpeg, and kdialog are added because wargus will call these programs by name when it imports the game files.

kdialog is one of many potential dialog options supported by Stratagus. Stratagus is looking for kdialog, zenity, matedialog, shellementary, qarma, yad, python with tkinter, or dialog. It will use the first one it finds. kdialog works for me, but it'd probably be annoying for a Gnome user if installing wargus started installing parts of KDE. This should probably be an option that defaults to kdialog or something lightweight. Unfortunately, without another patch to Stratagus, if you were to set the option to use zenity instead of kdialog, but you did have kdialog in $PATH, it would use kdialog anyway, which could be confusing.

I don't know what black_title.png was about. Maybe this was a workaround related to using wartool directly? I have this file in ~/.stratagus/data.Wargus without any manual steps. If it was a workaround, I would guess there would be other files missing because there are other PNGs in that directory.
