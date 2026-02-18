From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] plex{,Raw}: move to pkgs/by-name
Date: Wed, 18 Feb 2026 23:03:50 +0000
Message-ID: <491903.patch.79b853930abd@nixpkgs.nixlore.dev>
In-Reply-To: <491903@nixpkgs.nixlore.dev>
References: <491903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491903/commits/79b853930abd617308693f119a516d35d4a6f30b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/pl/plex/package.nix    | 140 ++++++++++++++++++++++++++++
 pkgs/by-name/pl/plexRaw/package.nix | 109 ++++++++++++++++++++++
 pkgs/servers/plex/default.nix       | 140 ----------------------------
 pkgs/servers/plex/raw.nix           | 109 ----------------------
 pkgs/top-level/all-packages.nix     |   4 -
 5 files changed, 249 insertions(+), 253 deletions(-)
 create mode 100644 pkgs/by-name/pl/plex/package.nix
 create mode 100644 pkgs/by-name/pl/plexRaw/package.nix
 delete mode 100644 pkgs/servers/plex/default.nix
 delete mode 100644 pkgs/servers/plex/raw.nix

diff --git a/pkgs/by-name/pl/plex/package.nix b/pkgs/by-name/pl/plex/package.nix
new file mode 100644
index 000000000000..fac5f199bfd6
--- /dev/null
+++ b/pkgs/by-name/pl/plex/package.nix
@@ -0,0 +1,140 @@
+# The actual Plex package that we run is a FHS userenv of the "raw" package.
+{
+  stdenv,
+  buildFHSEnv,
+  writeScript,
+  plexRaw,
+
+  # Old argument for overriding the Plex data directory; not used for this
+  # version of Plex, but still around for backwards-compatibility.
+  dataDir ? "/var/lib/plex",
+}:
+
+buildFHSEnv {
+  pname = "plexmediaserver";
+
+  inherit (plexRaw) version meta;
+
+  # Plex does some magic to detect if it is already running.
+  # The separate PID namespace somehow breaks this and Plex is thinking it's already
+  # running and refuses to start.
+  unsharePid = false;
+
+  # This script is run when we start our Plex binary
+  runScript = writeScript "plex-run-script" ''
+    #!${stdenv.shell}
+
+    set -eu
+
+    # The root path to our Plex installation
+    root=${plexRaw}/lib/plexmediaserver
+
+    # Path to where we're storing our Plex data files. We default to storing
+    # them in the user's home directory under the XDG-compatible location, but
+    # allow overriding with an environment variable so the location can be
+    # configured in our NixOS module.
+    #
+    # NOTE: the old version of Plex used /var/lib/plex as the default location,
+    # but this package shouldn't assume that we're going to run Plex with the
+    # ability to write to /var/lib, so using a subdirectory of $HOME when none
+    # is specified feels less likely to have permission errors.
+    if [[ -z "''${PLEX_DATADIR:-}" ]]; then
+      PLEX_DATADIR="$HOME/.local/share/plex"
+    fi
+    if [[ ! -d "$PLEX_DATADIR" ]]; then
+      echo "Creating Plex data directory: $PLEX_DATADIR"
+      mkdir -p "$PLEX_DATADIR"
+    fi
+
+    # The database is stored under the given directory
+    db="$PLEX_DATADIR/.skeleton/com.plexapp.plugins.library.db"
+
+    # If we don't have a database in the expected path, then create one by
+    # copying our base database to that location.
+    if ! test -f "$db"; then
+      echo "Copying base database file to: $db"
+      mkdir -p "$(dirname "$db")"
+      cat "${plexRaw.basedb}" > "$db"
+    fi
+
+    # Set up symbolic link at '/db', which is linked to by our Plex package
+    # (see the 'plexRaw' package).
+    ln -s "$db" /db
+
+    # If we have a plugin list (set by our NixOS module), we create plugins in
+    # the data directory as expected. This is a colon-separated list of paths.
+    if [[ -n "''${PLEX_PLUGINS:-}" ]]; then
+      echo "Preparing plugin directory"
+
+      pluginDir="$PLEX_DATADIR/Plex Media Server/Plug-ins"
+      test -d "$pluginDir" || mkdir -p "$pluginDir"
+
+      # First, remove all of the symlinks in the plugins directory.
+      while IFS= read -r -d $'\0' f; do
+        echo "Removing plugin symlink: $f"
+        rm "$f"
+      done < <(find "$pluginDir" -type l -print0)
+
+      echo "Symlinking plugins"
+      IFS=':' read -ra pluginsArray <<< "$PLEX_PLUGINS"
+      for path in "''${pluginsArray[@]}"; do
+        dest="$pluginDir/$(basename "$path")"
+
+        if [[ ! -d "$path" ]]; then
+          echo "Error symlinking plugin from $path: no such directory"
+        elif [[ -d "$dest" || -L "$dest" ]]; then
+          echo "Error symlinking plugin from $path to $dest: file or directory already exists"
+        else
+          echo "Symlinking plugin at: $path"
+          ln -s "$path" "$dest"
+        fi
+      done
+    fi
+
+    if [[ -n "''${PLEX_SCANNERS:-}" ]]; then
+      for scannerType in Common Movies Music Series; do
+        echo "Preparing $scannerType scanners directory"
+
+        scannerDir="$PLEX_DATADIR/Plex Media Server/Scanners/$scannerType"
+        test -d "$scannerDir" || mkdir -p "$scannerDir"
+
+        # First, remove all of the symlinks in the scanners directory.
+        echo "Removing old symlinks"
+        while IFS= read -r -d $'\0' f; do
+          echo "Removing scanner symlink: $f"
+          rm "$f"
+        done < <(find "$scannerDir" -type l -print0)
+
+        echo "Symlinking scanners"
+        IFS=':' read -ra scannersArray <<< "$PLEX_SCANNERS"
+        for path in "''${scannersArray[@]}"; do
+          # The provided source should contain a 'Scanners' directory; symlink
+          # from inside that.
+          subpath="$path/Scanners/$scannerType"
+          while IFS= read -r -d $'\0' file; do
+            dest="$scannerDir/$(basename "$file")"
+
+            if [[ -f "$dest" || -L "$dest" ]]; then
+              echo "Error symlinking scanner from $file to $dest: file or directory already exists"
+            else
+              echo "Symlinking scanner at: $file"
+              ln -s "$file" "$dest"
+            fi
+          done < <(find "$subpath" -type f -print0)
+        done
+      done
+    fi
+
+    # Tell Plex to use the data directory as the "Application Support"
+    # directory, otherwise it tries to write things into the user's home
+    # directory.
+    export PLEX_MEDIA_SERVER_APPLICATION_SUPPORT_DIR="$PLEX_DATADIR"
+
+    # Tell Plex where the 'home' directory for itself is.
+    export PLEX_MEDIA_SERVER_HOME="${plexRaw}/lib/plexmediaserver"
+
+    # Actually run Plex, prepending LD_LIBRARY_PATH with the libraries from
+    # the Plex package.
+    LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}$root exec "$root/Plex Media Server"
+  '';
+}
diff --git a/pkgs/by-name/pl/plexRaw/package.nix b/pkgs/by-name/pl/plexRaw/package.nix
new file mode 100644
index 000000000000..7ebe1e58deac
--- /dev/null
+++ b/pkgs/by-name/pl/plexRaw/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  writeScript,
+  curl,
+  jq,
+  common-updater-scripts,
+}:
+
+# The raw package that fetches and extracts the Plex RPM. Override the source
+# and version of this derivation if you want to use a Plex Pass version of the
+# server, and the FHS userenv and corresponding NixOS module should
+# automatically pick up the changes.
+stdenv.mkDerivation rec {
+  version = "1.42.2.10156-f737b826c";
+  pname = "plexmediaserver";
+
+  # Fetch the source
+  src =
+    if stdenv.hostPlatform.system == "aarch64-linux" then
+      fetchurl {
+        url = "https://downloads.plex.tv/plex-media-server-new/${version}/debian/plexmediaserver_${version}_arm64.deb";
+        sha256 = "sha256-Vm38oO+zhFyHBy6fDuMphDlaqM43BIdLniQ7VJDMAQU=";
+      }
+    else
+      fetchurl {
+        url = "https://downloads.plex.tv/plex-media-server-new/${version}/debian/plexmediaserver_${version}_amd64.deb";
+        sha256 = "sha256-1ieh7qc1UBTorqQTKUQgKzM96EtaKZZ8HYq9ILf+X3M=";
+      };
+  outputs = [
+    "out"
+    "basedb"
+  ];
+
+  nativeBuildInputs = [ dpkg ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/lib"
+    cp -dr --no-preserve='ownership' usr/lib/plexmediaserver $out/lib/
+
+    # Location of the initial Plex plugins database
+    f=$out/lib/plexmediaserver/Resources/com.plexapp.plugins.library.db
+
+    # Store the base database in the 'basedb' output
+    cat $f > $basedb
+
+    # Overwrite the base database in the Plex package with an absolute symlink
+    # to the '/db' file; we create this path in the FHS userenv (see the "plex"
+    # package).
+    ln -fs /db $f
+    runHook postInstall
+  '';
+
+  # We're running in a FHS userenv; don't patch anything
+  dontPatchShebangs = true;
+  dontStrip = true;
+  dontPatchELF = true;
+  dontAutoPatchelf = true;
+
+  passthru.updateScript = writeScript "${pname}-updater" ''
+    #!${stdenv.shell}
+    set -eu -o pipefail
+    PATH=${
+      lib.makeBinPath [
+        curl
+        jq
+        common-updater-scripts
+      ]
+    }:$PATH
+
+    plexApiJson=$(curl -sS https://plex.tv/api/downloads/5.json)
+    latestVersion="$(echo $plexApiJson | jq .computer.Linux.version | tr -d '"\n')"
+
+    for platform in ${lib.concatStringsSep " " meta.platforms}; do
+      arch=$(echo $platform | cut -d '-' -f1)
+      dlUrl="$(echo $plexApiJson | jq --arg arch "$arch" -c '.computer.Linux.releases[] | select(.distro == "debian") | select(.build | contains($arch)) .url' | tr -d '"\n')"
+
+      latestSha="$(nix-prefetch-url $dlUrl)"
+
+      update-source-version plexRaw "$latestVersion" "$latestSha" --system=$platform --ignore-same-version
+    done
+  '';
+
+  meta = {
+    homepage = "https://plex.tv/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = with lib.maintainers; [
+      badmutex
+      forkk
+      lnl7
+      pjones
+      thoughtpolice
+      MayNiklas
+    ];
+    description = "Media library streaming server";
+    longDescription = ''
+      Plex is a media server which allows you to store your media and play it
+      back across many different devices.
+    '';
+  };
+}
diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
deleted file mode 100644
index fac5f199bfd6..000000000000
--- a/pkgs/servers/plex/default.nix
+++ /dev/null
@@ -1,140 +0,0 @@
-# The actual Plex package that we run is a FHS userenv of the "raw" package.
-{
-  stdenv,
-  buildFHSEnv,
-  writeScript,
-  plexRaw,
-
-  # Old argument for overriding the Plex data directory; not used for this
-  # version of Plex, but still around for backwards-compatibility.
-  dataDir ? "/var/lib/plex",
-}:
-
-buildFHSEnv {
-  pname = "plexmediaserver";
-
-  inherit (plexRaw) version meta;
-
-  # Plex does some magic to detect if it is already running.
-  # The separate PID namespace somehow breaks this and Plex is thinking it's already
-  # running and refuses to start.
-  unsharePid = false;
-
-  # This script is run when we start our Plex binary
-  runScript = writeScript "plex-run-script" ''
-    #!${stdenv.shell}
-
-    set -eu
-
-    # The root path to our Plex installation
-    root=${plexRaw}/lib/plexmediaserver
-
-    # Path to where we're storing our Plex data files. We default to storing
-    # them in the user's home directory under the XDG-compatible location, but
-    # allow overriding with an environment variable so the location can be
-    # configured in our NixOS module.
-    #
-    # NOTE: the old version of Plex used /var/lib/plex as the default location,
-    # but this package shouldn't assume that we're going to run Plex with the
-    # ability to write to /var/lib, so using a subdirectory of $HOME when none
-    # is specified feels less likely to have permission errors.
-    if [[ -z "''${PLEX_DATADIR:-}" ]]; then
-      PLEX_DATADIR="$HOME/.local/share/plex"
-    fi
-    if [[ ! -d "$PLEX_DATADIR" ]]; then
-      echo "Creating Plex data directory: $PLEX_DATADIR"
-      mkdir -p "$PLEX_DATADIR"
-    fi
-
-    # The database is stored under the given directory
-    db="$PLEX_DATADIR/.skeleton/com.plexapp.plugins.library.db"
-
-    # If we don't have a database in the expected path, then create one by
-    # copying our base database to that location.
-    if ! test -f "$db"; then
-      echo "Copying base database file to: $db"
-      mkdir -p "$(dirname "$db")"
-      cat "${plexRaw.basedb}" > "$db"
-    fi
-
-    # Set up symbolic link at '/db', which is linked to by our Plex package
-    # (see the 'plexRaw' package).
-    ln -s "$db" /db
-
-    # If we have a plugin list (set by our NixOS module), we create plugins in
-    # the data directory as expected. This is a colon-separated list of paths.
-    if [[ -n "''${PLEX_PLUGINS:-}" ]]; then
-      echo "Preparing plugin directory"
-
-      pluginDir="$PLEX_DATADIR/Plex Media Server/Plug-ins"
-      test -d "$pluginDir" || mkdir -p "$pluginDir"
-
-      # First, remove all of the symlinks in the plugins directory.
-      while IFS= read -r -d $'\0' f; do
-        echo "Removing plugin symlink: $f"
-        rm "$f"
-      done < <(find "$pluginDir" -type l -print0)
-
-      echo "Symlinking plugins"
-      IFS=':' read -ra pluginsArray <<< "$PLEX_PLUGINS"
-      for path in "''${pluginsArray[@]}"; do
-        dest="$pluginDir/$(basename "$path")"
-
-        if [[ ! -d "$path" ]]; then
-          echo "Error symlinking plugin from $path: no such directory"
-        elif [[ -d "$dest" || -L "$dest" ]]; then
-          echo "Error symlinking plugin from $path to $dest: file or directory already exists"
-        else
-          echo "Symlinking plugin at: $path"
-          ln -s "$path" "$dest"
-        fi
-      done
-    fi
-
-    if [[ -n "''${PLEX_SCANNERS:-}" ]]; then
-      for scannerType in Common Movies Music Series; do
-        echo "Preparing $scannerType scanners directory"
-
-        scannerDir="$PLEX_DATADIR/Plex Media Server/Scanners/$scannerType"
-        test -d "$scannerDir" || mkdir -p "$scannerDir"
-
-        # First, remove all of the symlinks in the scanners directory.
-        echo "Removing old symlinks"
-        while IFS= read -r -d $'\0' f; do
-          echo "Removing scanner symlink: $f"
-          rm "$f"
-        done < <(find "$scannerDir" -type l -print0)
-
-        echo "Symlinking scanners"
-        IFS=':' read -ra scannersArray <<< "$PLEX_SCANNERS"
-        for path in "''${scannersArray[@]}"; do
-          # The provided source should contain a 'Scanners' directory; symlink
-          # from inside that.
-          subpath="$path/Scanners/$scannerType"
-          while IFS= read -r -d $'\0' file; do
-            dest="$scannerDir/$(basename "$file")"
-
-            if [[ -f "$dest" || -L "$dest" ]]; then
-              echo "Error symlinking scanner from $file to $dest: file or directory already exists"
-            else
-              echo "Symlinking scanner at: $file"
-              ln -s "$file" "$dest"
-            fi
-          done < <(find "$subpath" -type f -print0)
-        done
-      done
-    fi
-
-    # Tell Plex to use the data directory as the "Application Support"
-    # directory, otherwise it tries to write things into the user's home
-    # directory.
-    export PLEX_MEDIA_SERVER_APPLICATION_SUPPORT_DIR="$PLEX_DATADIR"
-
-    # Tell Plex where the 'home' directory for itself is.
-    export PLEX_MEDIA_SERVER_HOME="${plexRaw}/lib/plexmediaserver"
-
-    # Actually run Plex, prepending LD_LIBRARY_PATH with the libraries from
-    # the Plex package.
-    LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}$root exec "$root/Plex Media Server"
-  '';
-}
diff --git a/pkgs/servers/plex/raw.nix b/pkgs/servers/plex/raw.nix
deleted file mode 100644
index 7ebe1e58deac..000000000000
--- a/pkgs/servers/plex/raw.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  dpkg,
-  writeScript,
-  curl,
-  jq,
-  common-updater-scripts,
-}:
-
-# The raw package that fetches and extracts the Plex RPM. Override the source
-# and version of this derivation if you want to use a Plex Pass version of the
-# server, and the FHS userenv and corresponding NixOS module should
-# automatically pick up the changes.
-stdenv.mkDerivation rec {
-  version = "1.42.2.10156-f737b826c";
-  pname = "plexmediaserver";
-
-  # Fetch the source
-  src =
-    if stdenv.hostPlatform.system == "aarch64-linux" then
-      fetchurl {
-        url = "https://downloads.plex.tv/plex-media-server-new/${version}/debian/plexmediaserver_${version}_arm64.deb";
-        sha256 = "sha256-Vm38oO+zhFyHBy6fDuMphDlaqM43BIdLniQ7VJDMAQU=";
-      }
-    else
-      fetchurl {
-        url = "https://downloads.plex.tv/plex-media-server-new/${version}/debian/plexmediaserver_${version}_amd64.deb";
-        sha256 = "sha256-1ieh7qc1UBTorqQTKUQgKzM96EtaKZZ8HYq9ILf+X3M=";
-      };
-  outputs = [
-    "out"
-    "basedb"
-  ];
-
-  nativeBuildInputs = [ dpkg ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p "$out/lib"
-    cp -dr --no-preserve='ownership' usr/lib/plexmediaserver $out/lib/
-
-    # Location of the initial Plex plugins database
-    f=$out/lib/plexmediaserver/Resources/com.plexapp.plugins.library.db
-
-    # Store the base database in the 'basedb' output
-    cat $f > $basedb
-
-    # Overwrite the base database in the Plex package with an absolute symlink
-    # to the '/db' file; we create this path in the FHS userenv (see the "plex"
-    # package).
-    ln -fs /db $f
-    runHook postInstall
-  '';
-
-  # We're running in a FHS userenv; don't patch anything
-  dontPatchShebangs = true;
-  dontStrip = true;
-  dontPatchELF = true;
-  dontAutoPatchelf = true;
-
-  passthru.updateScript = writeScript "${pname}-updater" ''
-    #!${stdenv.shell}
-    set -eu -o pipefail
-    PATH=${
-      lib.makeBinPath [
-        curl
-        jq
-        common-updater-scripts
-      ]
-    }:$PATH
-
-    plexApiJson=$(curl -sS https://plex.tv/api/downloads/5.json)
-    latestVersion="$(echo $plexApiJson | jq .computer.Linux.version | tr -d '"\n')"
-
-    for platform in ${lib.concatStringsSep " " meta.platforms}; do
-      arch=$(echo $platform | cut -d '-' -f1)
-      dlUrl="$(echo $plexApiJson | jq --arg arch "$arch" -c '.computer.Linux.releases[] | select(.distro == "debian") | select(.build | contains($arch)) .url' | tr -d '"\n')"
-
-      latestSha="$(nix-prefetch-url $dlUrl)"
-
-      update-source-version plexRaw "$latestVersion" "$latestSha" --system=$platform --ignore-same-version
-    done
-  '';
-
-  meta = {
-    homepage = "https://plex.tv/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-    maintainers = with lib.maintainers; [
-      badmutex
-      forkk
-      lnl7
-      pjones
-      thoughtpolice
-      MayNiklas
-    ];
-    description = "Media library streaming server";
-    longDescription = ''
-      Plex is a media server which allows you to store your media and play it
-      back across many different devices.
-    '';
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ebf46bed3ca2..7ea7a2dfd595 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3255,10 +3255,6 @@ with pkgs;
   playwright-driver = (callPackage ../development/web/playwright/driver.nix { }).playwright-core;
   playwright-test = (callPackage ../development/web/playwright/driver.nix { }).playwright-test;
 
-  plex = callPackage ../servers/plex { };
-
-  plexRaw = callPackage ../servers/plex/raw.nix { };
-
   tabview = with python3Packages; toPythonApplication tabview;
 
   inherit (callPackage ../development/tools/pnpm { })
