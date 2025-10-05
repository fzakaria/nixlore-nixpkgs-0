From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: migrate to by-name
Date: Sun, 05 Oct 2025 17:22:07 +0000
Message-ID: <448908.patch.b26d919c4a5b@nixpkgs.nixlore.dev>
In-Reply-To: <448908@nixpkgs.nixlore.dev>
References: <448908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448908/commits/b26d919c4a5b19695f2dd768cd9f2925f567b0f1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kjv/default.nix        | 53 -----------
 .../misc/kjv/lukesmithxyz-kjv.nix             | 31 -------
 pkgs/by-name/ad/adb-sync/package.nix          | 58 ++++++++++++
 pkgs/by-name/br/brasero-unwrapped/package.nix | 89 +++++++++++++++++++
 .../remove-symlink-check.patch                | 29 ++++++
 pkgs/by-name/br/brasero/package.nix           | 26 ++++++
 pkgs/by-name/go/gomobile/package.nix          | 77 ++++++++++++++++
 pkgs/by-name/kj/kjv/package.nix               | 53 +++++++++++
 .../lu/lukesmithxyz-bible-kjv/package.nix     | 31 +++++++
 pkgs/development/mobile/adb-sync/default.nix  | 58 ------------
 pkgs/development/mobile/gomobile/default.nix  | 77 ----------------
 pkgs/tools/cd-dvd/brasero/default.nix         | 89 -------------------
 .../cd-dvd/brasero/remove-symlink-check.patch | 29 ------
 pkgs/tools/cd-dvd/brasero/wrapper.nix         | 26 ------
 pkgs/top-level/all-packages.nix               | 14 ---
 15 files changed, 363 insertions(+), 377 deletions(-)
 delete mode 100644 pkgs/applications/misc/kjv/default.nix
 delete mode 100644 pkgs/applications/misc/kjv/lukesmithxyz-kjv.nix
 create mode 100644 pkgs/by-name/ad/adb-sync/package.nix
 create mode 100644 pkgs/by-name/br/brasero-unwrapped/package.nix
 create mode 100644 pkgs/by-name/br/brasero-unwrapped/remove-symlink-check.patch
 create mode 100644 pkgs/by-name/br/brasero/package.nix
 create mode 100644 pkgs/by-name/go/gomobile/package.nix
 create mode 100644 pkgs/by-name/kj/kjv/package.nix
 create mode 100644 pkgs/by-name/lu/lukesmithxyz-bible-kjv/package.nix
 delete mode 100644 pkgs/development/mobile/adb-sync/default.nix
 delete mode 100644 pkgs/development/mobile/gomobile/default.nix
 delete mode 100644 pkgs/tools/cd-dvd/brasero/default.nix
 delete mode 100644 pkgs/tools/cd-dvd/brasero/remove-symlink-check.patch
 delete mode 100644 pkgs/tools/cd-dvd/brasero/wrapper.nix

diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
deleted file mode 100644
index 0bd8f52d0a3b..000000000000
--- a/pkgs/applications/misc/kjv/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  readline,
-}:
-
-let
-  patchPrefix = "https://web.archive.org/web/20220422205751/https://github.com/samuelgrf/kjv/commit/";
-
-  add-apocrypha = fetchpatch {
-    url = patchPrefix + "0856fa0d37b45de0d6b47d163b5ea9a0b7f2c061.patch";
-    sha256 = "1jkajdg4wvpbbwc5mn37i4c8nfis4z0pv5rl7gqs0laj0gpj7jn8";
-  };
-
-  add-install-target = fetchpatch {
-    url = patchPrefix + "50a83256ee45430fb06b7aea1945dd91c6813bc3.patch";
-    sha256 = "0bv9yma67jdj496a6vn6y007c9gwjpg3rzld1i9m9y9xmlzq4yzv";
-  };
-in
-
-stdenv.mkDerivation {
-  pname = "kjv";
-  version = "unstable-2021-03-11";
-
-  src = fetchFromGitHub {
-    owner = "bontibon";
-    repo = "kjv";
-    rev = "108595dcbb9bb12d40e0309f029b6fb3ccd81309";
-    hash = "sha256-Z6myd9Xn23pYizG+IZVDrP988pYU06QIcpqXtWTcPiw=";
-  };
-
-  patches = [
-    add-apocrypha
-    add-install-target
-  ];
-
-  buildInputs = [ readline ];
-
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-
-  meta = with lib; {
-    description = "Bible, King James Version";
-    homepage = "https://github.com/bontibon/kjv";
-    license = licenses.unlicense;
-    maintainers = with maintainers; [
-      jtobin
-      cafkafk
-    ];
-    mainProgram = "kjv";
-  };
-}
diff --git a/pkgs/applications/misc/kjv/lukesmithxyz-kjv.nix b/pkgs/applications/misc/kjv/lukesmithxyz-kjv.nix
deleted file mode 100644
index e9cd5c80b002..000000000000
--- a/pkgs/applications/misc/kjv/lukesmithxyz-kjv.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  gawk,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation {
-  pname = "lukesmithxyz-bible-kjv";
-  version = "unstable-2022-06-01";
-
-  src = fetchFromGitHub {
-    owner = "lukesmithxyz";
-    repo = "kjv";
-    rev = "1b675c0396806a2a3d134c51fd11d9fed8ea3dc5";
-    hash = "sha256-ii5SGZmO99VYbKdebfEbN3rL7LLSSQ0jm5mGqX2G3o0=";
-  };
-
-  buildInputs = [ gawk ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  meta = with lib; {
-    description = "Read the Word of God from your terminal + Apocrypha";
-    mainProgram = "kjv";
-    homepage = "https://lukesmith.xyz/articles/command-line-bibles";
-    license = licenses.unlicense;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.wesleyjrz ];
-  };
-}
diff --git a/pkgs/by-name/ad/adb-sync/package.nix b/pkgs/by-name/ad/adb-sync/package.nix
new file mode 100644
index 000000000000..2f96ee0c5f45
--- /dev/null
+++ b/pkgs/by-name/ad/adb-sync/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+  makeWrapper,
+  socat,
+  go-mtpfs,
+  adbfs-rootless,
+  androidenv,
+}:
+
+stdenv.mkDerivation {
+  pname = "adb-sync-unstable";
+  version = "2019-01-01";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "adb-sync";
+    rev = "fb7c549753de7a5579ed3400dd9f8ac71f7bf1b1";
+    sha256 = "1kfpdqs8lmnh144jcm1qmfnmigzrbrz5lvwvqqb7021b2jlf69cl";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ python3 ];
+
+  dontBuild = true;
+
+  installPhase =
+    let
+      dependencies = lib.makeBinPath [
+        androidenv.androidPkgs.platform-tools
+        socat
+        go-mtpfs
+        adbfs-rootless
+      ];
+    in
+    ''
+      runHook preInstall
+
+      mkdir -p $out/bin
+      cp adb-{sync,channel} $out/bin
+
+      wrapProgram $out/bin/adb-sync --suffix PATH : "${dependencies}"
+      wrapProgram $out/bin/adb-channel --suffix PATH : "${dependencies}"
+
+      runHook postInstall
+    '';
+
+  meta = with lib; {
+    description = "Tool to synchronise files between a PC and an Android devices using ADB (Android Debug Bridge)";
+    homepage = "https://github.com/google/adb-sync";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    hydraPlatforms = [ ];
+    maintainers = with maintainers; [ scolobb ];
+  };
+}
diff --git a/pkgs/by-name/br/brasero-unwrapped/package.nix b/pkgs/by-name/br/brasero-unwrapped/package.nix
new file mode 100644
index 000000000000..508a588041da
--- /dev/null
+++ b/pkgs/by-name/br/brasero-unwrapped/package.nix
@@ -0,0 +1,89 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  gtk3,
+  itstool,
+  gst_all_1,
+  libxml2,
+  libnotify,
+  libcanberra-gtk3,
+  intltool,
+  dvdauthor,
+  libburn,
+  libisofs,
+  vcdimager,
+  wrapGAppsHook3,
+  hicolor-icon-theme,
+}:
+
+let
+  major = "3.12";
+  minor = "3";
+  binpath = lib.makeBinPath [
+    dvdauthor
+    vcdimager
+  ];
+
+in
+stdenv.mkDerivation rec {
+  version = "${major}.${minor}";
+  pname = "brasero";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/brasero/${major}/${pname}-${version}.tar.xz";
+    hash = "sha256-h3SerjOhQSB9GwC+IzttgEWYLtMkntS5ja4fOpdf6hU=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    itstool
+    intltool
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    libxml2
+    libnotify
+    libcanberra-gtk3
+    libburn
+    libisofs
+    hicolor-icon-theme
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    gst_all_1.gst-libav
+  ];
+
+  # brasero checks that the applications it uses aren't symlinks, but this
+  # will obviously not work on nix
+  patches = [ ./remove-symlink-check.patch ];
+
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    "--with-girdir=$out/share/gir-1.0"
+    "--with-typelibdir=$out/lib/girepository-1.0"
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix PATH : "${binpath}")
+  '';
+
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+  };
+
+  meta = with lib; {
+    description = "Gnome CD/DVD Burner";
+    homepage = "https://gitlab.gnome.org/GNOME/brasero";
+    maintainers = [ maintainers.bdimcheff ];
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    mainProgram = "brasero";
+  };
+}
diff --git a/pkgs/by-name/br/brasero-unwrapped/remove-symlink-check.patch b/pkgs/by-name/br/brasero-unwrapped/remove-symlink-check.patch
new file mode 100644
index 000000000000..028ac12c4a03
--- /dev/null
+++ b/pkgs/by-name/br/brasero-unwrapped/remove-symlink-check.patch
@@ -0,0 +1,29 @@
+diff --git a/libbrasero-burn/burn-plugin.c b/libbrasero-burn/burn-plugin.c
+index f97bc5f..88e9d35 100644
+--- a/libbrasero-burn/burn-plugin.c
++++ b/libbrasero-burn/burn-plugin.c
+@@ -221,21 +221,10 @@ brasero_plugin_test_app (BraseroPlugin *plugin,
+ 		return;
+ 	}
+ 
+-	/* make sure that's not a symlink pointing to something with another
+-	 * name like wodim.
+-	 * NOTE: we used to test the target and see if it had the same name as
+-	 * the symlink with GIO. The problem is, when the symlink pointed to
+-	 * another symlink, then GIO didn't follow that other symlink. And in
+-	 * the end it didn't work. So forbid all symlink. */
+-	if (g_file_test (prog_path, G_FILE_TEST_IS_SYMLINK)) {
+-		brasero_plugin_add_error (plugin,
+-		                          BRASERO_PLUGIN_ERROR_SYMBOLIC_LINK_APP,
+-		                          name);
+-		g_free (prog_path);
+-		return;
+-	}
++	/* disable symlink check on nixos */
++
+ 	/* Make sure it's a regular file */
+-	else if (!g_file_test (prog_path, G_FILE_TEST_IS_REGULAR)) {
++	if (!g_file_test (prog_path, G_FILE_TEST_IS_REGULAR)) {
+ 		brasero_plugin_add_error (plugin,
+ 		                          BRASERO_PLUGIN_ERROR_MISSING_APP,
+ 		                          name);
diff --git a/pkgs/by-name/br/brasero/package.nix b/pkgs/by-name/br/brasero/package.nix
new file mode 100644
index 000000000000..2747bc994796
--- /dev/null
+++ b/pkgs/by-name/br/brasero/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  symlinkJoin,
+  brasero-unwrapped,
+  cdrtools,
+  libdvdcss,
+  makeWrapper,
+}:
+
+let
+  binPath = lib.makeBinPath [ cdrtools ];
+in
+symlinkJoin {
+  name = "brasero-${brasero-unwrapped.version}";
+
+  paths = [ brasero-unwrapped ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    wrapProgram $out/bin/brasero \
+      --prefix PATH ':' ${binPath} \
+      --prefix LD_PRELOAD : ${lib.makeLibraryPath [ libdvdcss ]}/libdvdcss.so
+  '';
+
+  inherit (brasero-unwrapped) meta;
+}
diff --git a/pkgs/by-name/go/gomobile/package.nix b/pkgs/by-name/go/gomobile/package.nix
new file mode 100644
index 000000000000..4b00da7f414b
--- /dev/null
+++ b/pkgs/by-name/go/gomobile/package.nix
@@ -0,0 +1,77 @@
+{
+  stdenv,
+  lib,
+  fetchgit,
+  buildGoModule,
+  zlib,
+  makeWrapper,
+  xcodeenv,
+  androidenv,
+  xcodeWrapperArgs ? { },
+  xcodeWrapper ? xcodeenv.composeXcodeWrapper xcodeWrapperArgs,
+  withAndroidPkgs ? true,
+  androidPkgs ? (
+    androidenv.composeAndroidPackages {
+      includeNDK = true;
+    }
+  ),
+}:
+buildGoModule {
+  pname = "gomobile";
+  version = "0-unstable-2024-12-13";
+
+  src = fetchgit {
+    name = "gomobile";
+    url = "https://go.googlesource.com/mobile";
+    rev = "a87c1cf6cf463f0d4476cfe0fcf67c2953d76e7c";
+    hash = "sha256-7j4rdmCZMC8tn4vAsC9x/mMNkom/+Tl7uAY+5gkSvfY=";
+  };
+
+  vendorHash = "sha256-6ycxEDEE0/i6Lxo0gb8wq3U2U7Q49AJj+PdzSl57wwI=";
+
+  subPackages = [
+    "bind"
+    "cmd/gobind"
+    "cmd/gomobile"
+  ];
+
+  # Fails with: go: cannot find GOROOT directory
+  doCheck = false;
+
+  nativeBuildInputs = [ makeWrapper ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcodeWrapper ];
+
+  # Prevent a non-deterministic temporary directory from polluting the resulting object files
+  postPatch = ''
+    substituteInPlace cmd/gomobile/env.go --replace \
+      'tmpdir, err = ioutil.TempDir("", "gomobile-work-")' \
+      'tmpdir = filepath.Join(os.Getenv("NIX_BUILD_TOP"), "gomobile-work")'
+    substituteInPlace cmd/gomobile/init.go --replace \
+      'tmpdir, err = ioutil.TempDir(gomobilepath, "work-")' \
+      'tmpdir = filepath.Join(os.Getenv("NIX_BUILD_TOP"), "work")'
+  '';
+
+  # Necessary for GOPATH when using gomobile.
+  postInstall = ''
+    mkdir -p $out/src/golang.org/x
+    ln -s $src $out/src/golang.org/x/mobile
+  '';
+
+  postFixup = ''
+    for prog in gomobile gobind; do
+      wrapProgram $out/bin/$prog \
+        --suffix GOPATH : $out \
+        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ zlib ]}" \
+        ${lib.optionalString withAndroidPkgs ''
+          --prefix PATH : "${androidPkgs.androidsdk}/bin" \
+          --set-default ANDROID_HOME "${androidPkgs.androidsdk}/libexec/android-sdk"
+        ''}
+    done
+  '';
+
+  meta = {
+    description = "Tool for building and running mobile apps written in Go";
+    homepage = "https://pkg.go.dev/golang.org/x/mobile/cmd/gomobile";
+    license = with lib.licenses; [ bsd3 ];
+    maintainers = with lib.maintainers; [ jakubgs ];
+  };
+}
diff --git a/pkgs/by-name/kj/kjv/package.nix b/pkgs/by-name/kj/kjv/package.nix
new file mode 100644
index 000000000000..0bd8f52d0a3b
--- /dev/null
+++ b/pkgs/by-name/kj/kjv/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  readline,
+}:
+
+let
+  patchPrefix = "https://web.archive.org/web/20220422205751/https://github.com/samuelgrf/kjv/commit/";
+
+  add-apocrypha = fetchpatch {
+    url = patchPrefix + "0856fa0d37b45de0d6b47d163b5ea9a0b7f2c061.patch";
+    sha256 = "1jkajdg4wvpbbwc5mn37i4c8nfis4z0pv5rl7gqs0laj0gpj7jn8";
+  };
+
+  add-install-target = fetchpatch {
+    url = patchPrefix + "50a83256ee45430fb06b7aea1945dd91c6813bc3.patch";
+    sha256 = "0bv9yma67jdj496a6vn6y007c9gwjpg3rzld1i9m9y9xmlzq4yzv";
+  };
+in
+
+stdenv.mkDerivation {
+  pname = "kjv";
+  version = "unstable-2021-03-11";
+
+  src = fetchFromGitHub {
+    owner = "bontibon";
+    repo = "kjv";
+    rev = "108595dcbb9bb12d40e0309f029b6fb3ccd81309";
+    hash = "sha256-Z6myd9Xn23pYizG+IZVDrP988pYU06QIcpqXtWTcPiw=";
+  };
+
+  patches = [
+    add-apocrypha
+    add-install-target
+  ];
+
+  buildInputs = [ readline ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = with lib; {
+    description = "Bible, King James Version";
+    homepage = "https://github.com/bontibon/kjv";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [
+      jtobin
+      cafkafk
+    ];
+    mainProgram = "kjv";
+  };
+}
diff --git a/pkgs/by-name/lu/lukesmithxyz-bible-kjv/package.nix b/pkgs/by-name/lu/lukesmithxyz-bible-kjv/package.nix
new file mode 100644
index 000000000000..e9cd5c80b002
--- /dev/null
+++ b/pkgs/by-name/lu/lukesmithxyz-bible-kjv/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  gawk,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "lukesmithxyz-bible-kjv";
+  version = "unstable-2022-06-01";
+
+  src = fetchFromGitHub {
+    owner = "lukesmithxyz";
+    repo = "kjv";
+    rev = "1b675c0396806a2a3d134c51fd11d9fed8ea3dc5";
+    hash = "sha256-ii5SGZmO99VYbKdebfEbN3rL7LLSSQ0jm5mGqX2G3o0=";
+  };
+
+  buildInputs = [ gawk ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    description = "Read the Word of God from your terminal + Apocrypha";
+    mainProgram = "kjv";
+    homepage = "https://lukesmith.xyz/articles/command-line-bibles";
+    license = licenses.unlicense;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.wesleyjrz ];
+  };
+}
diff --git a/pkgs/development/mobile/adb-sync/default.nix b/pkgs/development/mobile/adb-sync/default.nix
deleted file mode 100644
index d254c7e2a5e1..000000000000
--- a/pkgs/development/mobile/adb-sync/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python3,
-  platform-tools,
-  makeWrapper,
-  socat,
-  go-mtpfs,
-  adbfs-rootless,
-}:
-
-stdenv.mkDerivation {
-  pname = "adb-sync-unstable";
-  version = "2019-01-01";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "adb-sync";
-    rev = "fb7c549753de7a5579ed3400dd9f8ac71f7bf1b1";
-    sha256 = "1kfpdqs8lmnh144jcm1qmfnmigzrbrz5lvwvqqb7021b2jlf69cl";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ python3 ];
-
-  dontBuild = true;
-
-  installPhase =
-    let
-      dependencies = lib.makeBinPath [
-        platform-tools
-        socat
-        go-mtpfs
-        adbfs-rootless
-      ];
-    in
-    ''
-      runHook preInstall
-
-      mkdir -p $out/bin
-      cp adb-{sync,channel} $out/bin
-
-      wrapProgram $out/bin/adb-sync --suffix PATH : "${dependencies}"
-      wrapProgram $out/bin/adb-channel --suffix PATH : "${dependencies}"
-
-      runHook postInstall
-    '';
-
-  meta = with lib; {
-    description = "Tool to synchronise files between a PC and an Android devices using ADB (Android Debug Bridge)";
-    homepage = "https://github.com/google/adb-sync";
-    license = licenses.asl20;
-    platforms = platforms.unix;
-    hydraPlatforms = [ ];
-    maintainers = with maintainers; [ scolobb ];
-  };
-}
diff --git a/pkgs/development/mobile/gomobile/default.nix b/pkgs/development/mobile/gomobile/default.nix
deleted file mode 100644
index 4b00da7f414b..000000000000
--- a/pkgs/development/mobile/gomobile/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchgit,
-  buildGoModule,
-  zlib,
-  makeWrapper,
-  xcodeenv,
-  androidenv,
-  xcodeWrapperArgs ? { },
-  xcodeWrapper ? xcodeenv.composeXcodeWrapper xcodeWrapperArgs,
-  withAndroidPkgs ? true,
-  androidPkgs ? (
-    androidenv.composeAndroidPackages {
-      includeNDK = true;
-    }
-  ),
-}:
-buildGoModule {
-  pname = "gomobile";
-  version = "0-unstable-2024-12-13";
-
-  src = fetchgit {
-    name = "gomobile";
-    url = "https://go.googlesource.com/mobile";
-    rev = "a87c1cf6cf463f0d4476cfe0fcf67c2953d76e7c";
-    hash = "sha256-7j4rdmCZMC8tn4vAsC9x/mMNkom/+Tl7uAY+5gkSvfY=";
-  };
-
-  vendorHash = "sha256-6ycxEDEE0/i6Lxo0gb8wq3U2U7Q49AJj+PdzSl57wwI=";
-
-  subPackages = [
-    "bind"
-    "cmd/gobind"
-    "cmd/gomobile"
-  ];
-
-  # Fails with: go: cannot find GOROOT directory
-  doCheck = false;
-
-  nativeBuildInputs = [ makeWrapper ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcodeWrapper ];
-
-  # Prevent a non-deterministic temporary directory from polluting the resulting object files
-  postPatch = ''
-    substituteInPlace cmd/gomobile/env.go --replace \
-      'tmpdir, err = ioutil.TempDir("", "gomobile-work-")' \
-      'tmpdir = filepath.Join(os.Getenv("NIX_BUILD_TOP"), "gomobile-work")'
-    substituteInPlace cmd/gomobile/init.go --replace \
-      'tmpdir, err = ioutil.TempDir(gomobilepath, "work-")' \
-      'tmpdir = filepath.Join(os.Getenv("NIX_BUILD_TOP"), "work")'
-  '';
-
-  # Necessary for GOPATH when using gomobile.
-  postInstall = ''
-    mkdir -p $out/src/golang.org/x
-    ln -s $src $out/src/golang.org/x/mobile
-  '';
-
-  postFixup = ''
-    for prog in gomobile gobind; do
-      wrapProgram $out/bin/$prog \
-        --suffix GOPATH : $out \
-        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ zlib ]}" \
-        ${lib.optionalString withAndroidPkgs ''
-          --prefix PATH : "${androidPkgs.androidsdk}/bin" \
-          --set-default ANDROID_HOME "${androidPkgs.androidsdk}/libexec/android-sdk"
-        ''}
-    done
-  '';
-
-  meta = {
-    description = "Tool for building and running mobile apps written in Go";
-    homepage = "https://pkg.go.dev/golang.org/x/mobile/cmd/gomobile";
-    license = with lib.licenses; [ bsd3 ];
-    maintainers = with lib.maintainers; [ jakubgs ];
-  };
-}
diff --git a/pkgs/tools/cd-dvd/brasero/default.nix b/pkgs/tools/cd-dvd/brasero/default.nix
deleted file mode 100644
index 508a588041da..000000000000
--- a/pkgs/tools/cd-dvd/brasero/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  pkg-config,
-  gtk3,
-  itstool,
-  gst_all_1,
-  libxml2,
-  libnotify,
-  libcanberra-gtk3,
-  intltool,
-  dvdauthor,
-  libburn,
-  libisofs,
-  vcdimager,
-  wrapGAppsHook3,
-  hicolor-icon-theme,
-}:
-
-let
-  major = "3.12";
-  minor = "3";
-  binpath = lib.makeBinPath [
-    dvdauthor
-    vcdimager
-  ];
-
-in
-stdenv.mkDerivation rec {
-  version = "${major}.${minor}";
-  pname = "brasero";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/brasero/${major}/${pname}-${version}.tar.xz";
-    hash = "sha256-h3SerjOhQSB9GwC+IzttgEWYLtMkntS5ja4fOpdf6hU=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    itstool
-    intltool
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    libxml2
-    libnotify
-    libcanberra-gtk3
-    libburn
-    libisofs
-    hicolor-icon-theme
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-libav
-  ];
-
-  # brasero checks that the applications it uses aren't symlinks, but this
-  # will obviously not work on nix
-  patches = [ ./remove-symlink-check.patch ];
-
-  enableParallelBuilding = true;
-
-  configureFlags = [
-    "--with-girdir=$out/share/gir-1.0"
-    "--with-typelibdir=$out/lib/girepository-1.0"
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(--prefix PATH : "${binpath}")
-  '';
-
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-  };
-
-  meta = with lib; {
-    description = "Gnome CD/DVD Burner";
-    homepage = "https://gitlab.gnome.org/GNOME/brasero";
-    maintainers = [ maintainers.bdimcheff ];
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    mainProgram = "brasero";
-  };
-}
diff --git a/pkgs/tools/cd-dvd/brasero/remove-symlink-check.patch b/pkgs/tools/cd-dvd/brasero/remove-symlink-check.patch
deleted file mode 100644
index 028ac12c4a03..000000000000
--- a/pkgs/tools/cd-dvd/brasero/remove-symlink-check.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/libbrasero-burn/burn-plugin.c b/libbrasero-burn/burn-plugin.c
-index f97bc5f..88e9d35 100644
---- a/libbrasero-burn/burn-plugin.c
-+++ b/libbrasero-burn/burn-plugin.c
-@@ -221,21 +221,10 @@ brasero_plugin_test_app (BraseroPlugin *plugin,
- 		return;
- 	}
- 
--	/* make sure that's not a symlink pointing to something with another
--	 * name like wodim.
--	 * NOTE: we used to test the target and see if it had the same name as
--	 * the symlink with GIO. The problem is, when the symlink pointed to
--	 * another symlink, then GIO didn't follow that other symlink. And in
--	 * the end it didn't work. So forbid all symlink. */
--	if (g_file_test (prog_path, G_FILE_TEST_IS_SYMLINK)) {
--		brasero_plugin_add_error (plugin,
--		                          BRASERO_PLUGIN_ERROR_SYMBOLIC_LINK_APP,
--		                          name);
--		g_free (prog_path);
--		return;
--	}
-+	/* disable symlink check on nixos */
-+
- 	/* Make sure it's a regular file */
--	else if (!g_file_test (prog_path, G_FILE_TEST_IS_REGULAR)) {
-+	if (!g_file_test (prog_path, G_FILE_TEST_IS_REGULAR)) {
- 		brasero_plugin_add_error (plugin,
- 		                          BRASERO_PLUGIN_ERROR_MISSING_APP,
- 		                          name);
diff --git a/pkgs/tools/cd-dvd/brasero/wrapper.nix b/pkgs/tools/cd-dvd/brasero/wrapper.nix
deleted file mode 100644
index 2747bc994796..000000000000
--- a/pkgs/tools/cd-dvd/brasero/wrapper.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  symlinkJoin,
-  brasero-unwrapped,
-  cdrtools,
-  libdvdcss,
-  makeWrapper,
-}:
-
-let
-  binPath = lib.makeBinPath [ cdrtools ];
-in
-symlinkJoin {
-  name = "brasero-${brasero-unwrapped.version}";
-
-  paths = [ brasero-unwrapped ];
-  nativeBuildInputs = [ makeWrapper ];
-
-  postBuild = ''
-    wrapProgram $out/bin/brasero \
-      --prefix PATH ':' ${binPath} \
-      --prefix LD_PRELOAD : ${lib.makeLibraryPath [ libdvdcss ]}/libdvdcss.so
-  '';
-
-  inherit (brasero-unwrapped) meta;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba932e007ef6..1cf07ca6e30b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1706,10 +1706,6 @@ with pkgs;
     stdenv = clangStdenv;
   };
 
-  kjv = callPackage ../applications/misc/kjv { };
-
-  lukesmithxyz-bible-kjv = callPackage ../applications/misc/kjv/lukesmithxyz-kjv.nix { };
-
   plausible = callPackage ../by-name/pl/plausible/package.nix {
     elixir = elixir_1_18;
     beamPackages = beamPackages.extend (self: super: { elixir = elixir_1_18; });
@@ -1719,12 +1715,6 @@ with pkgs;
 
   xcodeenv = callPackage ../development/mobile/xcodeenv { };
 
-  gomobile = callPackage ../development/mobile/gomobile { };
-
-  adb-sync = callPackage ../development/mobile/adb-sync {
-    inherit (androidenv.androidPkgs) platform-tools;
-  };
-
   androidenv = callPackage ../development/mobile/androidenv { };
 
   androidndkPkgs = androidndkPkgs_27;
@@ -1808,10 +1798,6 @@ with pkgs;
 
   bozohttpd-minimal = bozohttpd.override { minimal = true; };
 
-  brasero-unwrapped = callPackage ../tools/cd-dvd/brasero { };
-
-  brasero = callPackage ../tools/cd-dvd/brasero/wrapper.nix { };
-
   bsh = fetchurl {
     url = "http://www.beanshell.org/bsh-2.0b5.jar";
     hash = "sha256-YjIZlWOAc1SzvLWs6z3BNlAvAixrDvdDmHqD9m/uWlw=";
