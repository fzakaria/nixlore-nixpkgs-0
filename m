From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wargus: don't require game assets directly in derivation
Date: Tue, 16 Jun 2026 21:25:18 +0000
Message-ID: <532473.patch.16a9232556c8@nixpkgs.nixlore.dev>
In-Reply-To: <532473@nixpkgs.nixlore.dev>
References: <532473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532473/commits/16a9232556c8005e5d677614e52c769d5989ba19
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Matthew Donoughe <mdonoughe@pm.me>
---
 pkgs/by-name/wa/wargus/copy.patch    | 29 ++++++++++++++++
 pkgs/by-name/wa/wargus/package.nix   | 52 ++++++++--------------------
 pkgs/by-name/wa/wargus/stratagus.nix | 10 ++++++
 3 files changed, 54 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/wa/wargus/copy.patch

diff --git a/pkgs/by-name/wa/wargus/copy.patch b/pkgs/by-name/wa/wargus/copy.patch
new file mode 100644
index 000000000000..69451ffe6a2a
--- /dev/null
+++ b/pkgs/by-name/wa/wargus/copy.patch
@@ -0,0 +1,29 @@
+diff --git a/gameheaders/stratagus-gameutils.h b/gameheaders/stratagus-gameutils.h
+index 042564b19..b62d99d9f 100644
+--- a/gameheaders/stratagus-gameutils.h
++++ b/gameheaders/stratagus-gameutils.h
+@@ -141,12 +141,19 @@ void copy_dir(fs::path source_folder, fs::path target_folder)
+ 		}
+ 		// first delete the target_folder, if it exists, to ensure clean slate
+ 		fs::remove_all(target_folder);
+-	} else {
+-		// make the parentdir of the target folder
+-		fs::create_directories(target_folder.parent_path());
+ 	}
+-	// now copy the new folder in its place
+-	fs::copy(source_folder, target_folder, fs::copy_options::recursive | fs::copy_options::overwrite_existing);
++	// make the target folder
++	fs::create_directories(target_folder);
++	// now copy the folder content
++	for (const auto& entry : fs::recursive_directory_iterator(source_folder)) {
++		auto relative_path = fs::relative(entry.path(), source_folder);
++		auto target_path = target_folder / relative_path;
++		if (entry.is_directory()) {
++			fs::create_directory(target_path);
++		} else {
++			fs::copy(entry.path(), target_path, fs::copy_options::overwrite_existing);
++		}
++	}
+ }
+ 
+ #ifdef WIN32
diff --git a/pkgs/by-name/wa/wargus/package.nix b/pkgs/by-name/wa/wargus/package.nix
index 0a9d4c0deb6c..f5a6f46f1130 100644
--- a/pkgs/by-name/wa/wargus/package.nix
+++ b/pkgs/by-name/wa/wargus/package.nix
@@ -3,12 +3,7 @@
   lib,
   callPackage,
   fetchFromGitHub,
-  fetchurl,
   fetchpatch,
-  runCommand,
-  unzip,
-  bchunk,
-  p7zip,
   cmake,
   pkg-config,
   makeWrapper,
@@ -16,35 +11,12 @@
   bzip2,
   libpng,
   ffmpeg,
+  innoextract,
+  cdparanoia,
+  kdePackages,
 }:
-
 let
   stratagus = callPackage ./stratagus.nix { };
-
-  dataDownload = fetchurl {
-    url = "https://archive.org/download/warcraft-ii-tides-of-darkness_202105/Warcess.zip";
-    sha256 = "0yxgvf8xpv1w2bjmny4a38pa3xcdgqckk9abj21ilkc5zqzqmm9b";
-  };
-
-  data =
-    runCommand "warcraft2"
-      {
-        buildInputs = [
-          unzip
-          bchunk
-          p7zip
-        ];
-        meta.license = lib.licenses.unfree;
-      }
-      ''
-        unzip ${dataDownload} "Warcraft.II.Tides.of.Darkness/Warcraft II - Tides of Darkness (1995)/games/WarcrafD/cd/"{WC2BTDP.img,WC2BTDP.cue}
-        bchunk "Warcraft.II.Tides.of.Darkness/Warcraft II - Tides of Darkness (1995)/games/WarcrafD/cd/"{WC2BTDP.img,WC2BTDP.cue} WC2BTDP
-        rm -r Warcraft.II.Tides.of.Darkness
-        7z x WC2BTDP01.iso
-        rm WC2BTDP*.{iso,cdr}
-        cp -r DATA $out
-      '';
-
 in
 stdenv.mkDerivation rec {
   pname = "wargus";
@@ -68,25 +40,31 @@ stdenv.mkDerivation rec {
     cmake
     pkg-config
     makeWrapper
-    ffmpeg
   ];
+
   buildInputs = [
     zlib
     bzip2
     libpng
   ];
+
   cmakeFlags = [
     "-DSTRATAGUS=${stratagus}/games/stratagus"
-    "-DSTRATAGUS_INCLUDE_DIR=${stratagus.src}/gameheaders"
+    "-DSTRATAGUS_INCLUDE_DIR=${stratagus}/include/stratagus/gameheaders"
   ];
   postInstall = ''
     makeWrapper $out/games/wargus $out/bin/wargus \
-      --prefix PATH : ${lib.makeBinPath [ "$out" ]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          "$out"
+          cdparanoia
+          ffmpeg
+          innoextract
+          kdePackages.kdialog
+        ]
+      }
     substituteInPlace $out/share/applications/wargus.desktop \
       --replace $out/games/wargus $out/bin/wargus
-
-    $out/bin/wartool -v -r ${data} $out/share/games/stratagus/wargus
-    ln -s $out/share/games/stratagus/wargus/{contrib/black_title.png,graphics/ui/black_title.png}
   '';
 
   meta = {
diff --git a/pkgs/by-name/wa/wargus/stratagus.nix b/pkgs/by-name/wa/wargus/stratagus.nix
index e27cb8721ffa..30457131ab2f 100644
--- a/pkgs/by-name/wa/wargus/stratagus.nix
+++ b/pkgs/by-name/wa/wargus/stratagus.nix
@@ -26,11 +26,21 @@ stdenv.mkDerivation rec {
     tag = "v${version}";
     sha256 = "sha256-VzTBd+59tGDdgp1ykdqXuBpT2pVHTnR71bb9/EVyW5Q=";
   };
+
+  patches = [
+    ./copy.patch
+  ];
+
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail "cmake_minimum_required(VERSION 2.9)" "cmake_minimum_required(VERSION 3.25)"
   '';
 
+  postInstall = ''
+    mkdir -p $out/include/stratagus
+    cp -r /build/source/gameheaders $out/include/stratagus/gameheaders
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
