From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpg123: move to by-name/
Date: Fri, 17 Jul 2026 03:35:34 +0000
Message-ID: <542804.patch.31252e5c0816@nixpkgs.nixlore.dev>
In-Reply-To: <542804@nixpkgs.nixlore.dev>
References: <542804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542804/commits/31252e5c081680bb4caa33082c0981659f90a9e5
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mpg123/default.nix | 102 ---------------------
 pkgs/by-name/mp/mpg123/package.nix         | 102 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |   4 -
 3 files changed, 102 insertions(+), 106 deletions(-)
 delete mode 100644 pkgs/applications/audio/mpg123/default.nix
 create mode 100644 pkgs/by-name/mp/mpg123/package.nix

diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
deleted file mode 100644
index ea1663b170e1..000000000000
--- a/pkgs/applications/audio/mpg123/default.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  pkg-config,
-  libOnly ? false, # whether to build only the library
-  withAlsa ? stdenv.hostPlatform.isLinux,
-  alsa-lib,
-  withPulse ? stdenv.hostPlatform.isLinux,
-  libpulseaudio,
-  withCoreAudio ? stdenv.hostPlatform.isDarwin,
-  withJack ? stdenv.hostPlatform.isUnix,
-  jack,
-  withConplay ? !stdenv.hostPlatform.isWindows,
-  perl,
-  writeScript,
-}:
-
-assert withConplay -> !libOnly;
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "${lib.optionalString libOnly "lib"}mpg123";
-  version = "1.33.5";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/mpg123/mpg123-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-DX68jaCv88o4PIxrWmrb5ALuW7JWaFuMVJnzpzn51t0=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-  ]
-  ++ lib.optional withConplay "conplay";
-
-  nativeBuildInputs = lib.optionals (!libOnly) (
-    lib.optionals withConplay [ makeWrapper ] ++ lib.optionals (withPulse || withJack) [ pkg-config ]
-  );
-
-  buildInputs = lib.optionals (!libOnly) (
-    lib.optionals withConplay [ perl ]
-    ++ lib.optionals withAlsa [ alsa-lib ]
-    ++ lib.optionals withPulse [ libpulseaudio ]
-    ++ lib.optionals withCoreAudio [
-    ]
-    ++ lib.optionals withJack [ jack ]
-  );
-
-  configureFlags =
-    lib.optionals (!libOnly) [
-      "--with-audio=${
-        lib.strings.concatStringsSep "," (
-          lib.optional withJack "jack"
-          ++ lib.optional withPulse "pulse"
-          ++ lib.optional withAlsa "alsa"
-          ++ lib.optional withCoreAudio "coreaudio"
-          ++ [ "dummy" ]
-        )
-      }"
-    ]
-    ++ lib.optional (stdenv.hostPlatform ? mpg123) "--with-cpu=${stdenv.hostPlatform.mpg123.cpu}";
-
-  enableParallelBuilding = true;
-
-  postInstall = lib.optionalString withConplay ''
-    mkdir -p $conplay/bin
-    mv scripts/conplay $conplay/bin/
-  '';
-
-  preFixup = lib.optionalString withConplay ''
-    patchShebangs $conplay/bin/conplay
-  '';
-
-  postFixup = lib.optionalString withConplay ''
-    wrapProgram $conplay/bin/conplay \
-      --prefix PATH : $out/bin
-  '';
-
-  passthru = {
-    updateScript = writeScript "update-mpg123" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl pcre common-updater-scripts
-
-      set -eu -o pipefail
-
-      # Expect the text in format of '<a href="download/mpg123-1.32.6.tar.bz2">'
-      new_version="$(curl -s https://mpg123.org/download.shtml |
-          pcregrep -o1 '<a href="download/mpg123-([0-9.]+).tar.bz2">')"
-      update-source-version ${finalAttrs.pname} "$new_version"
-    '';
-  };
-
-  meta = {
-    description = "Fast console MPEG Audio Player and decoder library";
-    homepage = "https://mpg123.org";
-    license = lib.licenses.lgpl21Only;
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/mp/mpg123/package.nix b/pkgs/by-name/mp/mpg123/package.nix
new file mode 100644
index 000000000000..b216a5368895
--- /dev/null
+++ b/pkgs/by-name/mp/mpg123/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  pkg-config,
+  libOnly ? false, # whether to build only the library
+  withAlsa ? stdenv.hostPlatform.isLinux,
+  alsa-lib,
+  withPulse ? stdenv.hostPlatform.isLinux,
+  libpulseaudio,
+  withCoreAudio ? stdenv.hostPlatform.isDarwin,
+  withJack ? stdenv.hostPlatform.isUnix,
+  libjack2,
+  withConplay ? !stdenv.hostPlatform.isWindows,
+  perl,
+  writeScript,
+}:
+
+assert withConplay -> !libOnly;
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "${lib.optionalString libOnly "lib"}mpg123";
+  version = "1.33.5";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/mpg123/mpg123-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-DX68jaCv88o4PIxrWmrb5ALuW7JWaFuMVJnzpzn51t0=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ]
+  ++ lib.optional withConplay "conplay";
+
+  nativeBuildInputs = lib.optionals (!libOnly) (
+    lib.optionals withConplay [ makeWrapper ] ++ lib.optionals (withPulse || withJack) [ pkg-config ]
+  );
+
+  buildInputs = lib.optionals (!libOnly) (
+    lib.optionals withConplay [ perl ]
+    ++ lib.optionals withAlsa [ alsa-lib ]
+    ++ lib.optionals withPulse [ libpulseaudio ]
+    ++ lib.optionals withCoreAudio [
+    ]
+    ++ lib.optionals withJack [ libjack2 ]
+  );
+
+  configureFlags =
+    lib.optionals (!libOnly) [
+      "--with-audio=${
+        lib.strings.concatStringsSep "," (
+          lib.optional withJack "jack"
+          ++ lib.optional withPulse "pulse"
+          ++ lib.optional withAlsa "alsa"
+          ++ lib.optional withCoreAudio "coreaudio"
+          ++ [ "dummy" ]
+        )
+      }"
+    ]
+    ++ lib.optional (stdenv.hostPlatform ? mpg123) "--with-cpu=${stdenv.hostPlatform.mpg123.cpu}";
+
+  enableParallelBuilding = true;
+
+  postInstall = lib.optionalString withConplay ''
+    mkdir -p $conplay/bin
+    mv scripts/conplay $conplay/bin/
+  '';
+
+  preFixup = lib.optionalString withConplay ''
+    patchShebangs $conplay/bin/conplay
+  '';
+
+  postFixup = lib.optionalString withConplay ''
+    wrapProgram $conplay/bin/conplay \
+      --prefix PATH : $out/bin
+  '';
+
+  passthru = {
+    updateScript = writeScript "update-mpg123" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl pcre common-updater-scripts
+
+      set -eu -o pipefail
+
+      # Expect the text in format of '<a href="download/mpg123-1.32.6.tar.bz2">'
+      new_version="$(curl -s https://mpg123.org/download.shtml |
+          pcregrep -o1 '<a href="download/mpg123-([0-9.]+).tar.bz2">')"
+      update-source-version ${finalAttrs.pname} "$new_version"
+    '';
+  };
+
+  meta = {
+    description = "Fast console MPEG Audio Player and decoder library";
+    homepage = "https://mpg123.org";
+    license = lib.licenses.lgpl21Only;
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e00dc626823..e2be794ebde3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9083,10 +9083,6 @@ with pkgs;
     mopidy-ytmusic
     ;
 
-  mpg123 = callPackage ../applications/audio/mpg123 {
-    jack = libjack2;
-  };
-
   libmpg123 = mpg123.override {
     libOnly = true;
     withConplay = false;
