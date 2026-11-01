From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quake3*: move to by-name
Date: Sun, 01 Nov 2026 09:39:35 +0000
Message-ID: <581692.patch.0ac67e13a487@nixpkgs.nixlore.dev>
In-Reply-To: <581692@nixpkgs.nixlore.dev>
References: <581692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581692/commits/0ac67e13a4871c7d8c4d82b925bf92580fc42ddb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move pkgs/games/quake3 to pkgs/by-name:

- the content packages quake3arenadata, quake3demodata,
  quake3pointrelease and quake3hires each get their own directory,
  unchanged;
- quake3arena, quake3arena-hires, quake3demo and quake3demo-hires each
  get a package.nix calling quake3wrapper with the same paks as before;
- quake3wrapper is a function, not a package, so it stays in
  all-packages.nix, now calling pkgs/by-name/qu/quake3arena/wrapper.nix.

No rebuilds: all eight derivations and nixosTests.quake3 are unchanged.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/qu/quake3arena-hires/package.nix | 15 ++++
 pkgs/by-name/qu/quake3arena/package.nix       | 13 ++++
 pkgs/by-name/qu/quake3arena/wrapper.nix       | 77 +++++++++++++++++++
 pkgs/by-name/qu/quake3arenadata/package.nix   | 65 ++++++++++++++++
 pkgs/by-name/qu/quake3demo-hires/package.nix  | 15 ++++
 pkgs/by-name/qu/quake3demo/package.nix        | 13 ++++
 pkgs/by-name/qu/quake3demodata/package.nix    | 46 +++++++++++
 pkgs/by-name/qu/quake3hires/package.nix       | 74 ++++++++++++++++++
 .../by-name/qu/quake3pointrelease/package.nix | 34 ++++++++
 pkgs/games/quake3/content/arena.nix           | 65 ----------------
 pkgs/games/quake3/content/demo.nix            | 46 -----------
 pkgs/games/quake3/content/hires.nix           | 74 ------------------
 pkgs/games/quake3/content/pointrelease.nix    | 34 --------
 pkgs/games/quake3/default.nix                 | 46 -----------
 pkgs/games/quake3/wrapper/default.nix         | 77 -------------------
 pkgs/top-level/all-packages.nix               | 12 +--
 16 files changed, 353 insertions(+), 353 deletions(-)
 create mode 100644 pkgs/by-name/qu/quake3arena-hires/package.nix
 create mode 100644 pkgs/by-name/qu/quake3arena/package.nix
 create mode 100644 pkgs/by-name/qu/quake3arena/wrapper.nix
 create mode 100644 pkgs/by-name/qu/quake3arenadata/package.nix
 create mode 100644 pkgs/by-name/qu/quake3demo-hires/package.nix
 create mode 100644 pkgs/by-name/qu/quake3demo/package.nix
 create mode 100644 pkgs/by-name/qu/quake3demodata/package.nix
 create mode 100644 pkgs/by-name/qu/quake3hires/package.nix
 create mode 100644 pkgs/by-name/qu/quake3pointrelease/package.nix
 delete mode 100644 pkgs/games/quake3/content/arena.nix
 delete mode 100644 pkgs/games/quake3/content/demo.nix
 delete mode 100644 pkgs/games/quake3/content/hires.nix
 delete mode 100644 pkgs/games/quake3/content/pointrelease.nix
 delete mode 100644 pkgs/games/quake3/default.nix
 delete mode 100644 pkgs/games/quake3/wrapper/default.nix

diff --git a/pkgs/by-name/qu/quake3arena-hires/package.nix b/pkgs/by-name/qu/quake3arena-hires/package.nix
new file mode 100644
index 000000000000..b053d7b6dbbc
--- /dev/null
+++ b/pkgs/by-name/qu/quake3arena-hires/package.nix
@@ -0,0 +1,15 @@
+{
+  quake3wrapper,
+  quake3arenadata,
+  quake3pointrelease,
+  quake3hires,
+}:
+
+quake3wrapper {
+  pname = "quake3";
+  paks = [
+    quake3arenadata
+    quake3pointrelease
+    quake3hires
+  ];
+}
diff --git a/pkgs/by-name/qu/quake3arena/package.nix b/pkgs/by-name/qu/quake3arena/package.nix
new file mode 100644
index 000000000000..8f78ce8866e3
--- /dev/null
+++ b/pkgs/by-name/qu/quake3arena/package.nix
@@ -0,0 +1,13 @@
+{
+  quake3wrapper,
+  quake3arenadata,
+  quake3pointrelease,
+}:
+
+quake3wrapper {
+  pname = "quake3";
+  paks = [
+    quake3arenadata
+    quake3pointrelease
+  ];
+}
diff --git a/pkgs/by-name/qu/quake3arena/wrapper.nix b/pkgs/by-name/qu/quake3arena/wrapper.nix
new file mode 100644
index 000000000000..0a69a3ce39dc
--- /dev/null
+++ b/pkgs/by-name/qu/quake3arena/wrapper.nix
@@ -0,0 +1,77 @@
+{
+  stdenv,
+  buildEnv,
+  lib,
+  libGL,
+  ioquake3,
+  makeWrapper,
+}:
+
+{
+  paks,
+  pname ? (lib.head paks).pname,
+  version ? (lib.head paks).version,
+  description ? "",
+}:
+
+let
+  libPath = lib.makeLibraryPath [
+    libGL
+    stdenv.cc.cc
+  ];
+  env = buildEnv {
+    name = "quake3-env";
+    paths = [ ioquake3 ] ++ paks;
+  };
+
+in
+stdenv.mkDerivation {
+  pname = "${pname}-${ioquake3.name}";
+  inherit version;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildCommand =
+    let
+      setBasepath = "+set fs_basepath ${env}";
+    in
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      mkdir -p $out/bin
+
+      # We add Mesa to the end of $LD_LIBRARY_PATH to provide fallback
+      # software rendering. GCC is needed so that libgcc_s.so can be found
+      # when Mesa is used.
+      makeWrapper ${env}/bin/ioquake3 $out/bin/${pname} \
+        --suffix-each LD_LIBRARY_PATH ':' "${libPath}" \
+        --add-flags "${setBasepath} +set r_allowSoftwareGL 1"
+
+      makeWrapper ${env}/bin/ioq3ded $out/bin/${pname}-server \
+        --add-flags "${setBasepath}"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications $out/bin
+      makeWrapper ${env}/bin/ioquake3 $out/bin/${pname} \
+        --add-flags "${setBasepath}"
+      makeWrapper ${env}/bin/ioq3ded $out/bin/${pname}-server \
+        --add-flags "${setBasepath}"
+
+      cp -RL ${env}/Applications/ioquake3.app/ $out/Applications/${pname}.app
+      chmod -R +w $out/Applications/
+
+      wrapProgram $out/Applications/${pname}.app/Contents/MacOS/ioquake3 \
+        --add-flags "${setBasepath}"
+      wrapProgram $out/Applications/${pname}.app/Contents/MacOS/ioq3ded \
+        --add-flags "${setBasepath}"
+    '';
+
+  meta = {
+    mainProgram = "${pname}";
+    inherit ((lib.head paks).meta)
+      description
+      longDescription
+      homepage
+      license
+      ;
+    inherit (ioquake3.meta) platforms;
+  };
+}
diff --git a/pkgs/by-name/qu/quake3arenadata/package.nix b/pkgs/by-name/qu/quake3arenadata/package.nix
new file mode 100644
index 000000000000..cb215cd263af
--- /dev/null
+++ b/pkgs/by-name/qu/quake3arenadata/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  requireFile,
+}:
+
+let
+  version = "1.32c";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "quake3arenadata";
+  inherit version;
+
+  src = requireFile rec {
+    name = "pak0.pk3";
+    hash = "sha256-fOizkQYgzVCgnk8RAPQm6MYYD2iJXVifgOa9la9UvK4=";
+    message = ''
+      Quake 3 Arena requires the original ${name} file, from any legal source of the game.
+
+      This could be an old CD-ROM you have lying around or you can try to buy the game.
+
+      To my knowledge the Steam Quake-Collection-Package, is about the last legal way to get it.
+
+      Please note, there are plenty of versions of this file online like:
+
+      - https://github.com/nrempel/q3-server/raw/master/baseq3/pak0.pk3
+      - https://archive.org/details/quake-3-arena
+
+      However, none of these have the blessing of ID-Software and thus do not qualify.
+
+      Once you download a version or checked your old CD-ROM, locate the ${name} file
+      inside the baseq3 folder and then run the following command on it:
+
+      nix-prefetch-url file:///path/to/baseq3/${name}
+    '';
+  };
+
+  buildCommand = ''
+    mkdir -p $out/baseq3
+    echo 'wwwwwwwwwwwwwwww' > $out/baseq3/q3key
+    ln -s $src $out/baseq3/pak0.pk3
+  '';
+
+  preferLocalBuild = true;
+
+  meta = {
+    description = "Quake 3 Arena content";
+    longDescription = ''
+      Quake III Arena and it's demo don't offer current wide screen resolutions in the menu.
+
+      To switch to such a resolution, you will have to enter something like this in the quake console (invoke with ~ by default)
+
+      r_mode -1; r_customwidth 2560; r_customheight 1440; r_fullscreen 1; vid_restart
+
+      Or call the quake commandline with these parameters
+
+      $ quake3 +set r_mode -1 +set r_customwidth 2560 +set r_customheight 1440 +set r_fullscreen 1
+    '';
+    homepage = "https://www.idsoftware.com/";
+    license = lib.licenses.unfreeRedistributable;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/by-name/qu/quake3demo-hires/package.nix b/pkgs/by-name/qu/quake3demo-hires/package.nix
new file mode 100644
index 000000000000..ad39e332b431
--- /dev/null
+++ b/pkgs/by-name/qu/quake3demo-hires/package.nix
@@ -0,0 +1,15 @@
+{
+  quake3wrapper,
+  quake3demodata,
+  quake3pointrelease,
+  quake3hires,
+}:
+
+quake3wrapper {
+  pname = "quake3-demo";
+  paks = [
+    quake3demodata
+    quake3pointrelease
+    quake3hires
+  ];
+}
diff --git a/pkgs/by-name/qu/quake3demo/package.nix b/pkgs/by-name/qu/quake3demo/package.nix
new file mode 100644
index 000000000000..cd4705ccef43
--- /dev/null
+++ b/pkgs/by-name/qu/quake3demo/package.nix
@@ -0,0 +1,13 @@
+{
+  quake3wrapper,
+  quake3demodata,
+  quake3pointrelease,
+}:
+
+quake3wrapper {
+  pname = "quake3-demo";
+  paks = [
+    quake3demodata
+    quake3pointrelease
+  ];
+}
diff --git a/pkgs/by-name/qu/quake3demodata/package.nix b/pkgs/by-name/qu/quake3demodata/package.nix
new file mode 100644
index 000000000000..dfcbbced56c0
--- /dev/null
+++ b/pkgs/by-name/qu/quake3demodata/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+let
+  version = "1.11-6";
+in
+stdenv.mkDerivation {
+  pname = "quake3-demodata";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://ftp.gwdg.de/pub/misc/ftp.idsoftware.com/idstuff/quake3/linux/linuxq3ademo-${version}.x86.gz.sh";
+    sha256 = "1v54a1hx1bczk9hgn9qhx8vixsy7xn7wj2pylhfjsybfkgvf7pk4";
+  };
+
+  buildCommand = ''
+    tail -n +165 $src | tar xfz -
+
+    mkdir -p $out/baseq3
+    cp demoq3/*.pk3 $out/baseq3
+  '';
+
+  preferLocalBuild = true;
+
+  meta = {
+    description = "Demo of Quake 3 Arena, a classic first-person shooter";
+    longDescription = ''
+      Quake III Arena and it's demo don't offer current wide screen resolutions in the menu.
+
+      To switch to such a resolution, you will have to enter something like this in the quake console (invoke with ~ by default)
+
+      r_mode -1; r_customwidth 2560; r_customheight 1440; r_fullscreen 1; vid_restart
+
+      Or call the quake commandline with these parameters
+
+      $ quake3 +set r_mode -1 +set r_customwidth 2560 +set r_customheight 1440 +set r_fullscreen 1
+    '';
+    homepage = "https://www.idsoftware.com/";
+    license = lib.licenses.unfreeRedistributable;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/qu/quake3hires/package.nix b/pkgs/by-name/qu/quake3hires/package.nix
new file mode 100644
index 000000000000..0ccc738ed7e0
--- /dev/null
+++ b/pkgs/by-name/qu/quake3hires/package.nix
@@ -0,0 +1,74 @@
+{
+  stdenv,
+  lib,
+  fetchzip,
+  fetchurl,
+  fetchFromGitHub,
+  libarchive,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "quake3hires";
+  version = "unstable-2020-01-20"; # Unknown version, used the date of web.archive.org capture.
+
+  nativeBuildInputs = [
+    libarchive
+  ];
+
+  src = fetchzip {
+    url = "https://web.archive.org/web/20200120024216/http://ioquake3.org/files/xcsv_hires.zip";
+    sha256 = "09vhrray8mh1ic2qgcwv0zlmsnz789y32dkkvrz1vdki4yqkf717";
+    stripRoot = false;
+  };
+
+  # https://www.moddb.com/mods/high-quality-quake
+  # TODO check if that file needs renaming to something that starts with z_* so it actually overrides anything in pak0.pk3
+  extra-pack-resolution = fetchurl {
+    url = "https://web.archive.org/web/20250310093216/https://fmt3.dl.dbolical.com/dl/2018/11/06/q3a-hqq-v37.zip?st=0XzNnNvOYWrJAi_6AB3mKw==&e=1741602736";
+    hash = "sha256-0nAXkrf4ahlct75TgO18PjuT9IkH8fpDhtTflJfPpPM=";
+  };
+  # https://www.moddb.com/mods/cz45modbundle/addons/cz45-q3a-weapon-model-remake-v10
+  # https://www.moddb.com/downloads/mirror/255463/130/9de70b5dc7ebb1baa44acf91458b04f9/
+  # this is only part of the mod, only the weapons skins
+  # url = "https://github.com/diegoulloao/ioquake3-mac-install/raw/master/extras/hd-weapons.pk3";
+  hd-weapons = fetchurl {
+    name = "czq3hdweaprem_v10.zip";
+    url = "https://web.archive.org/web/20250310101737/https://fmt1.dl.dbolical.com/dl/2023/08/13/czq3hdweaprem_v10.zip?st=XBoRCpVmvTYtc60xxi36VQ==&e=1741605457";
+    hash = "sha256-pL7MsEFsKJV+a+z45Ns16SPdQB3i2D6T3x7tBqWtm1s=";
+  };
+
+  # According to the @diegoulloao (see https://github.com/diegoulloao/ioquake3-mac-install/issues/23#issuecomment-2817031996)
+  # quake3-live-sounds.pk3 is likely a custom repack from https://www.moddb.com/addons/quake-live-announcers-pack
+  # zpack-weapons.pk3 is an amalgamation of multiple mods, where he can't recall which ones he used exactly.
+  # It still makes him the authoritative source for these file.
+  ioquake3_mac = fetchFromGitHub {
+    owner = "diegoulloao";
+    repo = "ioquake3-mac-install";
+    rev = "3a767ff0131742ec517fd5f13ddca16dee91927d";
+    hash = "sha256-uY3pybCnQ7lZatP3s9AiT779/4xj8N3R4qx8V6991aM=";
+  };
+
+  buildCommand = ''
+    mkdir -p $out/baseq3
+    install -Dm444 $src/xcsv_bq3hi-res.pk3 $out/baseq3/xcsv_bq3hi-res.pk3
+    install -Dm444 ${finalAttrs.extra-pack-resolution} $out/baseq3/pak9hqq37test20181106.pk3
+
+    bsdunzip ${finalAttrs.hd-weapons}
+    install -Dm444 zzczhdwr1.pk3 $out/baseq3/zzczhdwr1.pk3
+    # https://github.com/diegoulloao/ioquake3-mac-install takes only the first file, following his lead for now
+    # install -Dm444 zzczhdwr2.pk3 $out/baseq3/zzczhdwr2.pk3
+    # install -Dm444 zzczhdwr3.pk3 $out/baseq3/zzczhdwr3.pk3
+
+    install -Dm444 ${finalAttrs.ioquake3_mac}/extras/quake3-live-sounds.pk3 $out/baseq3/quake3-live-sounds.pk3
+    install -Dm444 ${finalAttrs.ioquake3_mac}/extras/zpack-weapons.pk3 $out/baseq3/zpack-weapons.pk3
+  '';
+
+  preferLocalBuild = true;
+
+  meta = {
+    description = "Quake 3 high-resolution textures";
+    license = lib.licenses.cc0;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ rvolosatovs ];
+  };
+})
diff --git a/pkgs/by-name/qu/quake3pointrelease/package.nix b/pkgs/by-name/qu/quake3pointrelease/package.nix
new file mode 100644
index 000000000000..47790a738fce
--- /dev/null
+++ b/pkgs/by-name/qu/quake3pointrelease/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+let
+  version = "1.32b-3";
+in
+stdenv.mkDerivation {
+  pname = "quake3-pointrelease";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://ftp.gwdg.de/pub/misc/ftp.idsoftware.com/idstuff/quake3/linux/linuxq3apoint-${version}.x86.run";
+    sha256 = "11piyksfqyxwl9mpgbc71w9sacsh4d3cdsgia0cy0dbbap2k4qf3";
+  };
+
+  buildCommand = ''
+    sh $src --tar xf
+
+    mkdir -p $out/baseq3
+    cp baseq3/*.pk3 $out/baseq3
+  '';
+
+  preferLocalBuild = true;
+
+  meta = {
+    description = "Quake 3 Arena point release";
+    license = lib.licenses.unfreeRedistributable;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/games/quake3/content/arena.nix b/pkgs/games/quake3/content/arena.nix
deleted file mode 100644
index cb215cd263af..000000000000
--- a/pkgs/games/quake3/content/arena.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  requireFile,
-}:
-
-let
-  version = "1.32c";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "quake3arenadata";
-  inherit version;
-
-  src = requireFile rec {
-    name = "pak0.pk3";
-    hash = "sha256-fOizkQYgzVCgnk8RAPQm6MYYD2iJXVifgOa9la9UvK4=";
-    message = ''
-      Quake 3 Arena requires the original ${name} file, from any legal source of the game.
-
-      This could be an old CD-ROM you have lying around or you can try to buy the game.
-
-      To my knowledge the Steam Quake-Collection-Package, is about the last legal way to get it.
-
-      Please note, there are plenty of versions of this file online like:
-
-      - https://github.com/nrempel/q3-server/raw/master/baseq3/pak0.pk3
-      - https://archive.org/details/quake-3-arena
-
-      However, none of these have the blessing of ID-Software and thus do not qualify.
-
-      Once you download a version or checked your old CD-ROM, locate the ${name} file
-      inside the baseq3 folder and then run the following command on it:
-
-      nix-prefetch-url file:///path/to/baseq3/${name}
-    '';
-  };
-
-  buildCommand = ''
-    mkdir -p $out/baseq3
-    echo 'wwwwwwwwwwwwwwww' > $out/baseq3/q3key
-    ln -s $src $out/baseq3/pak0.pk3
-  '';
-
-  preferLocalBuild = true;
-
-  meta = {
-    description = "Quake 3 Arena content";
-    longDescription = ''
-      Quake III Arena and it's demo don't offer current wide screen resolutions in the menu.
-
-      To switch to such a resolution, you will have to enter something like this in the quake console (invoke with ~ by default)
-
-      r_mode -1; r_customwidth 2560; r_customheight 1440; r_fullscreen 1; vid_restart
-
-      Or call the quake commandline with these parameters
-
-      $ quake3 +set r_mode -1 +set r_customwidth 2560 +set r_customheight 1440 +set r_fullscreen 1
-    '';
-    homepage = "https://www.idsoftware.com/";
-    license = lib.licenses.unfreeRedistributable;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/games/quake3/content/demo.nix b/pkgs/games/quake3/content/demo.nix
deleted file mode 100644
index dfcbbced56c0..000000000000
--- a/pkgs/games/quake3/content/demo.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-let
-  version = "1.11-6";
-in
-stdenv.mkDerivation {
-  pname = "quake3-demodata";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://ftp.gwdg.de/pub/misc/ftp.idsoftware.com/idstuff/quake3/linux/linuxq3ademo-${version}.x86.gz.sh";
-    sha256 = "1v54a1hx1bczk9hgn9qhx8vixsy7xn7wj2pylhfjsybfkgvf7pk4";
-  };
-
-  buildCommand = ''
-    tail -n +165 $src | tar xfz -
-
-    mkdir -p $out/baseq3
-    cp demoq3/*.pk3 $out/baseq3
-  '';
-
-  preferLocalBuild = true;
-
-  meta = {
-    description = "Demo of Quake 3 Arena, a classic first-person shooter";
-    longDescription = ''
-      Quake III Arena and it's demo don't offer current wide screen resolutions in the menu.
-
-      To switch to such a resolution, you will have to enter something like this in the quake console (invoke with ~ by default)
-
-      r_mode -1; r_customwidth 2560; r_customheight 1440; r_fullscreen 1; vid_restart
-
-      Or call the quake commandline with these parameters
-
-      $ quake3 +set r_mode -1 +set r_customwidth 2560 +set r_customheight 1440 +set r_fullscreen 1
-    '';
-    homepage = "https://www.idsoftware.com/";
-    license = lib.licenses.unfreeRedistributable;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/games/quake3/content/hires.nix b/pkgs/games/quake3/content/hires.nix
deleted file mode 100644
index 0ccc738ed7e0..000000000000
--- a/pkgs/games/quake3/content/hires.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchzip,
-  fetchurl,
-  fetchFromGitHub,
-  libarchive,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "quake3hires";
-  version = "unstable-2020-01-20"; # Unknown version, used the date of web.archive.org capture.
-
-  nativeBuildInputs = [
-    libarchive
-  ];
-
-  src = fetchzip {
-    url = "https://web.archive.org/web/20200120024216/http://ioquake3.org/files/xcsv_hires.zip";
-    sha256 = "09vhrray8mh1ic2qgcwv0zlmsnz789y32dkkvrz1vdki4yqkf717";
-    stripRoot = false;
-  };
-
-  # https://www.moddb.com/mods/high-quality-quake
-  # TODO check if that file needs renaming to something that starts with z_* so it actually overrides anything in pak0.pk3
-  extra-pack-resolution = fetchurl {
-    url = "https://web.archive.org/web/20250310093216/https://fmt3.dl.dbolical.com/dl/2018/11/06/q3a-hqq-v37.zip?st=0XzNnNvOYWrJAi_6AB3mKw==&e=1741602736";
-    hash = "sha256-0nAXkrf4ahlct75TgO18PjuT9IkH8fpDhtTflJfPpPM=";
-  };
-  # https://www.moddb.com/mods/cz45modbundle/addons/cz45-q3a-weapon-model-remake-v10
-  # https://www.moddb.com/downloads/mirror/255463/130/9de70b5dc7ebb1baa44acf91458b04f9/
-  # this is only part of the mod, only the weapons skins
-  # url = "https://github.com/diegoulloao/ioquake3-mac-install/raw/master/extras/hd-weapons.pk3";
-  hd-weapons = fetchurl {
-    name = "czq3hdweaprem_v10.zip";
-    url = "https://web.archive.org/web/20250310101737/https://fmt1.dl.dbolical.com/dl/2023/08/13/czq3hdweaprem_v10.zip?st=XBoRCpVmvTYtc60xxi36VQ==&e=1741605457";
-    hash = "sha256-pL7MsEFsKJV+a+z45Ns16SPdQB3i2D6T3x7tBqWtm1s=";
-  };
-
-  # According to the @diegoulloao (see https://github.com/diegoulloao/ioquake3-mac-install/issues/23#issuecomment-2817031996)
-  # quake3-live-sounds.pk3 is likely a custom repack from https://www.moddb.com/addons/quake-live-announcers-pack
-  # zpack-weapons.pk3 is an amalgamation of multiple mods, where he can't recall which ones he used exactly.
-  # It still makes him the authoritative source for these file.
-  ioquake3_mac = fetchFromGitHub {
-    owner = "diegoulloao";
-    repo = "ioquake3-mac-install";
-    rev = "3a767ff0131742ec517fd5f13ddca16dee91927d";
-    hash = "sha256-uY3pybCnQ7lZatP3s9AiT779/4xj8N3R4qx8V6991aM=";
-  };
-
-  buildCommand = ''
-    mkdir -p $out/baseq3
-    install -Dm444 $src/xcsv_bq3hi-res.pk3 $out/baseq3/xcsv_bq3hi-res.pk3
-    install -Dm444 ${finalAttrs.extra-pack-resolution} $out/baseq3/pak9hqq37test20181106.pk3
-
-    bsdunzip ${finalAttrs.hd-weapons}
-    install -Dm444 zzczhdwr1.pk3 $out/baseq3/zzczhdwr1.pk3
-    # https://github.com/diegoulloao/ioquake3-mac-install takes only the first file, following his lead for now
-    # install -Dm444 zzczhdwr2.pk3 $out/baseq3/zzczhdwr2.pk3
-    # install -Dm444 zzczhdwr3.pk3 $out/baseq3/zzczhdwr3.pk3
-
-    install -Dm444 ${finalAttrs.ioquake3_mac}/extras/quake3-live-sounds.pk3 $out/baseq3/quake3-live-sounds.pk3
-    install -Dm444 ${finalAttrs.ioquake3_mac}/extras/zpack-weapons.pk3 $out/baseq3/zpack-weapons.pk3
-  '';
-
-  preferLocalBuild = true;
-
-  meta = {
-    description = "Quake 3 high-resolution textures";
-    license = lib.licenses.cc0;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ rvolosatovs ];
-  };
-})
diff --git a/pkgs/games/quake3/content/pointrelease.nix b/pkgs/games/quake3/content/pointrelease.nix
deleted file mode 100644
index 47790a738fce..000000000000
--- a/pkgs/games/quake3/content/pointrelease.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-let
-  version = "1.32b-3";
-in
-stdenv.mkDerivation {
-  pname = "quake3-pointrelease";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://ftp.gwdg.de/pub/misc/ftp.idsoftware.com/idstuff/quake3/linux/linuxq3apoint-${version}.x86.run";
-    sha256 = "11piyksfqyxwl9mpgbc71w9sacsh4d3cdsgia0cy0dbbap2k4qf3";
-  };
-
-  buildCommand = ''
-    sh $src --tar xf
-
-    mkdir -p $out/baseq3
-    cp baseq3/*.pk3 $out/baseq3
-  '';
-
-  preferLocalBuild = true;
-
-  meta = {
-    description = "Quake 3 Arena point release";
-    license = lib.licenses.unfreeRedistributable;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/games/quake3/default.nix b/pkgs/games/quake3/default.nix
deleted file mode 100644
index 62f1dc055678..000000000000
--- a/pkgs/games/quake3/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-callPackage: rec {
-  # main entry point to create a runnable quake3
-  quake3wrapper = callPackage ./wrapper { };
-
-  # data files
-  quake3arenadata = callPackage ./content/arena.nix { };
-  quake3demodata = callPackage ./content/demo.nix { };
-  quake3pointrelease = callPackage ./content/pointrelease.nix { };
-  quake3hires = callPackage ./content/hires.nix { };
-
-  # runnable quakes with different configurations / mods
-
-  quake3arena = quake3wrapper {
-    pname = "quake3";
-    paks = [
-      quake3arenadata
-      quake3pointrelease
-    ];
-  };
-
-  quake3arena-hires = quake3wrapper {
-    pname = "quake3";
-    paks = [
-      quake3arenadata
-      quake3pointrelease
-      quake3hires
-    ];
-  };
-
-  quake3demo = quake3wrapper {
-    pname = "quake3-demo";
-    paks = [
-      quake3demodata
-      quake3pointrelease
-    ];
-  };
-
-  quake3demo-hires = quake3wrapper {
-    pname = "quake3-demo";
-    paks = [
-      quake3demodata
-      quake3pointrelease
-      quake3hires
-    ];
-  };
-}
diff --git a/pkgs/games/quake3/wrapper/default.nix b/pkgs/games/quake3/wrapper/default.nix
deleted file mode 100644
index 0a69a3ce39dc..000000000000
--- a/pkgs/games/quake3/wrapper/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  stdenv,
-  buildEnv,
-  lib,
-  libGL,
-  ioquake3,
-  makeWrapper,
-}:
-
-{
-  paks,
-  pname ? (lib.head paks).pname,
-  version ? (lib.head paks).version,
-  description ? "",
-}:
-
-let
-  libPath = lib.makeLibraryPath [
-    libGL
-    stdenv.cc.cc
-  ];
-  env = buildEnv {
-    name = "quake3-env";
-    paths = [ ioquake3 ] ++ paks;
-  };
-
-in
-stdenv.mkDerivation {
-  pname = "${pname}-${ioquake3.name}";
-  inherit version;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildCommand =
-    let
-      setBasepath = "+set fs_basepath ${env}";
-    in
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      mkdir -p $out/bin
-
-      # We add Mesa to the end of $LD_LIBRARY_PATH to provide fallback
-      # software rendering. GCC is needed so that libgcc_s.so can be found
-      # when Mesa is used.
-      makeWrapper ${env}/bin/ioquake3 $out/bin/${pname} \
-        --suffix-each LD_LIBRARY_PATH ':' "${libPath}" \
-        --add-flags "${setBasepath} +set r_allowSoftwareGL 1"
-
-      makeWrapper ${env}/bin/ioq3ded $out/bin/${pname}-server \
-        --add-flags "${setBasepath}"
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p $out/Applications $out/bin
-      makeWrapper ${env}/bin/ioquake3 $out/bin/${pname} \
-        --add-flags "${setBasepath}"
-      makeWrapper ${env}/bin/ioq3ded $out/bin/${pname}-server \
-        --add-flags "${setBasepath}"
-
-      cp -RL ${env}/Applications/ioquake3.app/ $out/Applications/${pname}.app
-      chmod -R +w $out/Applications/
-
-      wrapProgram $out/Applications/${pname}.app/Contents/MacOS/ioquake3 \
-        --add-flags "${setBasepath}"
-      wrapProgram $out/Applications/${pname}.app/Contents/MacOS/ioq3ded \
-        --add-flags "${setBasepath}"
-    '';
-
-  meta = {
-    mainProgram = "${pname}";
-    inherit ((lib.head paks).meta)
-      description
-      longDescription
-      homepage
-      license
-      ;
-    inherit (ioquake3.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a01f39b8827..d829baa6c119 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9437,17 +9437,7 @@ with pkgs;
 
   pokerth-server = pokerth.override { target = "server"; };
 
-  inherit (import ../games/quake3 pkgs.callPackage)
-    quake3wrapper
-    quake3arenadata
-    quake3demodata
-    quake3pointrelease
-    quake3arena
-    quake3arena-hires
-    quake3demo
-    quake3demo-hires
-    quake3hires
-    ;
+  quake3wrapper = callPackage ../by-name/qu/quake3arena/wrapper.nix { };
 
   inherit (callPackage ../by-name/sc/scummvm/games.nix { })
     beneath-a-steel-sky
