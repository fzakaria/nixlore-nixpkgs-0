From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] intel-oneapi-toolkit: inline build helpers, remove old directory
Date: Mon, 04 May 2026 22:41:58 +0000
Message-ID: <516662.patch.98cfa247f399@nixpkgs.nixlore.dev>
In-Reply-To: <516662@nixpkgs.nixlore.dev>
References: <516662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516662/commits/98cfa247f3993b5a41fbe0c19d68928cb0302f3f
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/intel-oneapi-toolkit/package.nix       | 455 ++++++++++++------
 .../libraries/intel-oneapi/default.nix        | 185 -------
 pkgs/top-level/aliases.nix                    |   4 +
 pkgs/top-level/all-packages.nix               |   9 -
 4 files changed, 312 insertions(+), 341 deletions(-)
 delete mode 100644 pkgs/development/libraries/intel-oneapi/default.nix

diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
index 51770f0e3404..5035e434abfa 100644
--- a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
@@ -1,7 +1,20 @@
 {
   lib,
+  stdenv,
   callPackage,
   fetchurl,
+  ncurses5,
+  bc,
+  bubblewrap,
+  autoPatchelfHook,
+  python3,
+  libgcc,
+  glibc,
+  writableTmpDirAsHomeHook,
+  writeShellApplication,
+  curl,
+  htmlq,
+  common-updater-scripts,
   zlib,
   rdma-core,
   libpsm2,
@@ -32,7 +45,6 @@
   libxkbcommon,
   eudev,
   alsa-lib,
-  ncurses5,
   bzip2,
   gdbm,
   libxcrypt-legacy,
@@ -48,156 +60,305 @@
   # If you want to install all default components plus an extra one, pass [ "default" <your extra components here> ]
   # Note that changing this will also change the `buildInputs` of the derivation.
   components ? [ "default" ],
-  intel-oneapi,
 }:
-intel-oneapi.mkIntelOneApi (finalAttrs: {
-  pname = "intel-oneapi-toolkit";
-
-  src = fetchurl {
-    url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/71180075-e4e3-4c6f-bbbb-19017ed0cf7d/intel-oneapi-toolkit-2026.0.0.198_offline.sh";
-    hash = "sha256-FVpSiWvSQjndxzP0h+zLKvXK2ZV+7R4r/mDOFFNpTls=";
-  };
-
-  versionYear = "2026";
-  versionMajor = "0";
-  versionMinor = "0";
-  versionRel = "198";
-
-  inherit components;
-
-  # Figured out by looking at autoPatchelfHook failure output
-  depsByComponent = rec {
-    advisor = [
-      libdrm
-      zlib
-      gtk2
-      gdk-pixbuf
-      at-spi2-atk
-      glib
-      pango
-      gdk-pixbuf
-      cairo
-      fontconfig
-      glib
-      freetype
-      libx11
-      libxxf86vm
-      libxext
-      libxcb
-      libxcomposite
-      libxdamage
-      libxfixes
-      libxrandr
-      nss
-      dbus
-      cups
-      libgbm
-      expat
-      libxkbcommon
-      eudev
-      alsa-lib
-      ncurses5
-      bzip2
-      libuuid
-      gdbm
-      libxcrypt-legacy
-      sqlite
-      nspr
-    ];
-    dpcpp-cpp-compiler = [
-      zlib
-      level-zero
-    ];
-    dpcpp_dbg = [
-      level-zero
-      zlib
-    ];
-    dpcpp-ct = [ zlib ];
-    mpi = [
-      zlib
-      rdma-core
-      libpsm2
-      ucx
-      libuuid
-      numactl
-      level-zero
-      libffi
-    ];
-    pti = [ level-zero ];
-    vtune = [
-      libdrm
-      elfutils
-      zlib
-      libx11
-      libxext
-      libxcb
-      libxcomposite
-      libxdamage
-      libxfixes
-      libxrandr
-      glib
-      nss
-      dbus
-      at-spi2-atk
-      cups
-      gtk3
-      pango
-      cairo
-      libgbm
-      expat
-      libxkbcommon
-      eudev
-      alsa-lib
-      at-spi2-atk
-      ncurses5
-      bzip2
-      libuuid
-      gdbm
-      libxcrypt-legacy
-      sqlite
-      nspr
-    ];
-    ifort-compiler = [ ];
-    tbb = [ ];
-    mkl = mpi ++ pti;
-  };
-
-  autoPatchelfIgnoreMissingDeps = [
-    # Needs to be dynamically loaded as it depends on the hardware
-    "libcuda.so.1"
-    # All too old, not in nixpkgs anymore
-    "libffi.so.6"
-    "libgdbm.so.4"
-    "libreadline.so.6"
-    # Bundled only as unversioned .so in GTPin; the .so.14 soname isn't present
-    "libopencl-clang.so.14"
-    # 2026 ships libsycl.so.9; some vtune binaries still reference the old .so.8
-    "libsycl.so.8"
-    # GTPin internal, not present in the package
-    "liboutputgenerator.so"
+let
+  shortName = name: builtins.elemAt (lib.splitString "." name) 3;
+
+  mkUpdateScript =
+    {
+      pname,
+      downloadPage,
+      file,
+    }:
+    lib.getExe (writeShellApplication {
+      name = "update-intel-oneapi";
+      runtimeInputs = [
+        curl
+        htmlq
+        common-updater-scripts
+      ];
+      text = ''
+        download_page=${lib.escapeShellArg downloadPage}
+        pname=${lib.escapeShellArg pname}
+        nixpkgs="$(git rev-parse --show-toplevel)"
+        file="$nixpkgs/pkgs/by-name/in/intel-oneapi-toolkit/${lib.escapeShellArg file}"
+
+        echo 'Figuring out the download URL' >&2
+
+        # Intel helpfully gives us a wget command to run so that we can download the toolkit installer, as part of their product page.
+        # This variable will contain that command (wget https://...), we will extract the URL from it.
+        wget_command="$(curl "$download_page" \
+          | htmlq 'code' --text \
+          | grep "wget.*$pname.*sh")"
+
+        # _offline is optional: Intel sometimes only links the online installer, which shares the same UUID and version.
+        regex="wget (https://registrationcenter-download[.]intel[.]com/akdlm/IRC_NAS/([0-9a-z-]+)/$pname.([0-9]+)[.]([0-9]+)[.]([0-9]+)[.]([0-9]+)(_offline)?[.]sh)"
+        if [[ "$wget_command" =~ $regex ]]; then
+            uuid="''${BASH_REMATCH[2]}"
+            versionYear="''${BASH_REMATCH[3]}"
+            versionMajor="''${BASH_REMATCH[4]}"
+            versionMinor="''${BASH_REMATCH[5]}"
+            versionRel="''${BASH_REMATCH[6]}"
+        else
+            echo "'$wget_command' does not match the expected format $regex" >&2
+            exit 1
+        fi
+
+        # Always reconstruct to point at the offline installer
+        url="https://registrationcenter-download.intel.com/akdlm/IRC_NAS/$uuid/$pname-$versionYear.$versionMajor.$versionMinor.''${versionRel}_offline.sh"
+
+        if grep -qF "url = \"$url\"" "$file"; then
+            echo "The URL is the same ($url), skipping update" >&2
+            exit 0
+        fi
+
+        echo "The new download URL is $url, prefetching it to store" >&2
+        hash="$(nix hash convert --hash-algo sha256 "$(nix-prefetch-url --quiet "$url")")"
+
+        sed -i "s|versionYear = \".*\";|versionYear = \"$versionYear\";|" "$file"
+        sed -i "s|versionMajor = \".*\";|versionMajor = \"$versionMajor\";|" "$file"
+        sed -i "s|versionMinor = \".*\";|versionMinor = \"$versionMinor\";|" "$file"
+        sed -i "s|versionRel = \".*\";|versionRel = \"$versionRel\";|" "$file"
+        sed -i "s|url = \".*\";|url = \"$url\";|" "$file"
+        sed -i "s|hash = \".*\";|hash = \"$hash\";|" "$file"
+      '';
+    });
+in
+(lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+
+  excludeDrvArgNames = [
+    "depsByComponent"
+    "components"
   ];
 
-  passthru.updateScript = intel-oneapi.mkUpdateScript {
-    inherit (finalAttrs) pname;
-    file = "package.nix";
-    downloadPage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/oneapi-toolkit-download.html";
-  };
+  extendDrvArgs =
+    finalAttrs:
+    {
+      pname,
+      versionYear,
+      versionMajor,
+      versionMinor,
+      versionRel,
+      src,
+      meta,
+      depsByComponent ? { },
+      postInstall ? "",
+      components ? [ "default" ],
+      ...
+    }:
+    {
+      version = "${finalAttrs.versionYear}.${finalAttrs.versionMajor}.${finalAttrs.versionMinor}.${finalAttrs.versionRel}";
 
-  passthru.stdenv = callPackage ./stdenv.nix { kit = finalAttrs.finalPackage; };
+      nativeBuildInputs = [
+        ncurses5
+        bc
+        bubblewrap
+        autoPatchelfHook
+        writableTmpDirAsHomeHook
+      ];
 
-  passthru.tests = callPackage ./tests.nix { kit = finalAttrs.finalPackage; };
+      buildInputs = [
+        python3
+      ]
+      ++ lib.concatMap (
+        comp:
+        if comp == "all" || comp == "default" then
+          lib.concatLists (builtins.attrValues depsByComponent)
+        else
+          depsByComponent.${shortName comp} or [ ]
+      ) components;
 
-  meta = {
-    description = "Intel oneAPI Toolkit";
-    homepage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/oneapi-toolkit.html";
-    license = with lib.licenses; [
-      intel-eula
-      issl
-      asl20
-    ];
-    maintainers = with lib.maintainers; [
-      balsoft
-    ];
-    platforms = [ "x86_64-linux" ];
-  };
+      dontUnpack = true;
+
+      # See https://software.intel.com/content/www/us/en/develop/documentation/installation-guide-for-intel-oneapi-toolkits-linux/top/installation/install-with-command-line.html
+      installPhase = ''
+        runHook preInstall
+        mkdir -p "$out"
+
+        export LD_LIBRARY_PATH="${lib.makeLibraryPath [ libgcc.lib ]}"
+
+        # The installer is an insane four-stage rube goldberg machine:
+        # 1. Our $src (bash script) unpacks install.sh (bash script)
+        # 2. install.sh unpacks bootstrapper (dylinked binary with hardcoded interpreter in /lib)
+        # 3. bootstrapper unpacks installer (dylinked binary with hardcoded interpreter and libraries in /lib)
+        # 4. installer installs the actual components we need
+        #
+        # While stage 1 allows to "only extract", other stages always try running the next executable down, and remove stuff if they fail.
+        # I'm afraid this is the cleanest solution for now.
+        mkdir -p fhs-root/{lib,lib64}
+        ln -s "${glibc}/lib/"* fhs-root/lib/
+        ln -s "${glibc}/lib/"* fhs-root/lib64/
+        bwrap \
+          --bind fhs-root / \
+          --bind /nix /nix \
+          --ro-bind /bin /bin \
+          --dev /dev \
+          --proc /proc \
+          bash "$src" \
+            -a \
+            --silent \
+            --eula accept \
+            --install-dir "$out" \
+            --components ${lib.concatStringsSep ":" components}
+
+        rm -rf "$out"/logs
+        rm -rf "$out"/.toolkit_linking_tool
+
+        ln -s "$out/$versionYear.$versionMajor"/{lib,etc,bin,share,opt} "$out"
+
+        runHook postInstall
+      '';
+    };
 })
+  (finalAttrs: {
+    pname = "intel-oneapi-toolkit";
+
+    src = fetchurl {
+      url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/71180075-e4e3-4c6f-bbbb-19017ed0cf7d/intel-oneapi-toolkit-2026.0.0.198_offline.sh";
+      hash = "sha256-FVpSiWvSQjndxzP0h+zLKvXK2ZV+7R4r/mDOFFNpTls=";
+    };
+
+    versionYear = "2026";
+    versionMajor = "0";
+    versionMinor = "0";
+    versionRel = "198";
+
+    inherit components;
+
+    # Figured out by looking at autoPatchelfHook failure output
+    depsByComponent = rec {
+      advisor = [
+        libdrm
+        zlib
+        gtk2
+        gdk-pixbuf
+        at-spi2-atk
+        glib
+        pango
+        gdk-pixbuf
+        cairo
+        fontconfig
+        glib
+        freetype
+        libx11
+        libxxf86vm
+        libxext
+        libxcb
+        libxcomposite
+        libxdamage
+        libxfixes
+        libxrandr
+        nss
+        dbus
+        cups
+        libgbm
+        expat
+        libxkbcommon
+        eudev
+        alsa-lib
+        ncurses5
+        bzip2
+        libuuid
+        gdbm
+        libxcrypt-legacy
+        sqlite
+        nspr
+      ];
+      dpcpp-cpp-compiler = [
+        zlib
+        level-zero
+      ];
+      dpcpp_dbg = [
+        level-zero
+        zlib
+      ];
+      dpcpp-ct = [ zlib ];
+      mpi = [
+        zlib
+        rdma-core
+        libpsm2
+        ucx
+        libuuid
+        numactl
+        level-zero
+        libffi
+      ];
+      pti = [ level-zero ];
+      vtune = [
+        libdrm
+        elfutils
+        zlib
+        libx11
+        libxext
+        libxcb
+        libxcomposite
+        libxdamage
+        libxfixes
+        libxrandr
+        glib
+        nss
+        dbus
+        at-spi2-atk
+        cups
+        gtk3
+        pango
+        cairo
+        libgbm
+        expat
+        libxkbcommon
+        eudev
+        alsa-lib
+        at-spi2-atk
+        ncurses5
+        bzip2
+        libuuid
+        gdbm
+        libxcrypt-legacy
+        sqlite
+        nspr
+      ];
+      ifort-compiler = [ ];
+      tbb = [ ];
+      mkl = mpi ++ pti;
+    };
+
+    autoPatchelfIgnoreMissingDeps = [
+      # Needs to be dynamically loaded as it depends on the hardware
+      "libcuda.so.1"
+      # All too old, not in nixpkgs anymore
+      "libffi.so.6"
+      "libgdbm.so.4"
+      "libreadline.so.6"
+      # Bundled only as unversioned .so in GTPin; the .so.14 soname isn't present
+      "libopencl-clang.so.14"
+      # 2026 ships libsycl.so.9; some vtune binaries still reference the old .so.8
+      "libsycl.so.8"
+      # GTPin internal, not present in the package
+      "liboutputgenerator.so"
+    ];
+
+    passthru.updateScript = mkUpdateScript {
+      inherit (finalAttrs) pname;
+      file = "package.nix";
+      downloadPage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/oneapi-toolkit-download.html";
+    };
+
+    passthru.stdenv = callPackage ./stdenv.nix { kit = finalAttrs.finalPackage; };
+
+    passthru.tests = callPackage ./tests.nix { kit = finalAttrs.finalPackage; };
+
+    meta = {
+      description = "Intel oneAPI Toolkit";
+      homepage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/oneapi-toolkit.html";
+      license = with lib.licenses; [
+        intel-eula
+        issl
+        asl20
+      ];
+      maintainers = with lib.maintainers; [
+        balsoft
+      ];
+      platforms = [ "x86_64-linux" ];
+    };
+  })
diff --git a/pkgs/development/libraries/intel-oneapi/default.nix b/pkgs/development/libraries/intel-oneapi/default.nix
deleted file mode 100644
index bc3797e1cec1..000000000000
--- a/pkgs/development/libraries/intel-oneapi/default.nix
+++ /dev/null
@@ -1,185 +0,0 @@
-{
-  lib,
-  stdenv,
-  ncurses5,
-  bc,
-  bubblewrap,
-  autoPatchelfHook,
-  python3,
-  libgcc,
-  glibc,
-  writeShellScript,
-  writeText,
-  writeTextFile,
-
-  # For the updater script
-  writeShellApplication,
-  curl,
-  htmlq,
-  common-updater-scripts,
-  writableTmpDirAsHomeHook,
-}:
-
-{
-  mkIntelOneApi = lib.extendMkDerivation {
-    constructDrv = stdenv.mkDerivation;
-
-    excludeDrvArgNames = [
-      "depsByComponent"
-      "components"
-    ];
-
-    extendDrvArgs =
-      finalAttrs:
-      {
-        pname,
-        versionYear,
-        versionMajor,
-        versionMinor,
-        versionRel,
-        src,
-        meta,
-        depsByComponent ? { },
-        postInstall ? "",
-        components ? [ "default" ],
-        ...
-      }@args:
-      let
-        shortName = name: builtins.elemAt (lib.splitString "." name) 3;
-      in
-      {
-        version = "${finalAttrs.versionYear}.${finalAttrs.versionMajor}.${finalAttrs.versionMinor}.${finalAttrs.versionRel}";
-
-        nativeBuildInputs = [
-          # Installer wants tput
-          ncurses5
-          # Used to check if there's enough disk space
-          bc
-          bubblewrap
-
-          autoPatchelfHook
-          writableTmpDirAsHomeHook
-        ];
-
-        buildInputs = [
-          # For patchShebangs
-          python3
-        ]
-        # autoPatchelfHook will add these libraries to RPATH as required
-        ++ lib.concatMap (
-          comp:
-          if comp == "all" || comp == "default" then
-            lib.concatLists (builtins.attrValues depsByComponent)
-          else
-            depsByComponent.${shortName comp} or [ ]
-        ) components;
-
-        dontUnpack = true;
-
-        # See https://software.intel.com/content/www/us/en/develop/documentation/installation-guide-for-intel-oneapi-toolkits-linux/top/installation/install-with-command-line.html
-        installPhase = ''
-          runHook preInstall
-          # The installer expects that the installation directory is already present
-          mkdir -p "$out"
-
-          # Required for the installer to find libstdc++
-          export LD_LIBRARY_PATH="${lib.makeLibraryPath [ libgcc.lib ]}"
-
-          # The installer is an insane four-stage rube goldberg machine:
-          # 1. Our $src (bash script) unpacks install.sh (bash script)
-          # 2. install.sh unpacks bootstrapper (dylinked binary with hardcoded interpreter in /lib)
-          # 3. bootstrapper unpacks installer (dylinked binary with hardcoded interpreter and libraries in /lib)
-          # 4. installer installs the actual components we need
-          #
-          # While stage 1 allows to "only extract", other stages always try running the next executable down, and remove stuff if they fail.
-          # I'm afraid this is the cleanest solution for now.
-          mkdir -p fhs-root/{lib,lib64}
-          ln -s "${glibc}/lib/"* fhs-root/lib/
-          ln -s "${glibc}/lib/"* fhs-root/lib64/
-          bwrap \
-            --bind fhs-root / \
-            --bind /nix /nix \
-            --ro-bind /bin /bin \
-            --dev /dev \
-            --proc /proc \
-            bash "$src" \
-              -a \
-              --silent \
-              --eula accept \
-              --install-dir "$out" \
-              --components ${lib.concatStringsSep ":" components}
-
-          # Non-reproducible
-          rm -rf "$out"/logs
-          # This contains broken symlinks and doesn't seem to be useful
-          rm -rf "$out"/.toolkit_linking_tool
-
-          ln -s "$out/$versionYear.$versionMajor"/{lib,etc,bin,share,opt} "$out"
-
-          runHook postInstall
-        '';
-      };
-  };
-
-  mkUpdateScript =
-    {
-      pname,
-      downloadPage,
-      file,
-    }:
-    lib.getExe (writeShellApplication {
-      name = "update-intel-oneapi";
-      runtimeInputs = [
-        curl
-        htmlq
-        common-updater-scripts
-      ];
-      text = ''
-        download_page=${lib.escapeShellArg downloadPage}
-        pname=${lib.escapeShellArg pname}
-        nixpkgs="$(git rev-parse --show-toplevel)"
-        packageDir="$nixpkgs/pkgs/development/libraries/intel-oneapi"
-        file="$packageDir"/${lib.escapeShellArg file}
-
-        echo 'Figuring out the download URL' >&2
-
-        # Intel helpfully gives us a wget command to run so that we can download the toolkit installer, as part of their product page.
-        # This variable will contain that command (wget https://...), we will extract the URL from it.
-        wget_command="$(curl "$download_page" \
-          | htmlq 'code' --text \
-          | grep "wget.*$pname.*sh")"
-
-        # _offline is optional: Intel sometimes only links the online installer, which shares the same UUID and version.
-        regex="wget (https://registrationcenter-download[.]intel[.]com/akdlm/IRC_NAS/([0-9a-z-]+)/$pname.([0-9]+)[.]([0-9]+)[.]([0-9]+)[.]([0-9]+)(_offline)?[.]sh)"
-        if [[ "$wget_command" =~ $regex ]]; then
-            uuid="''${BASH_REMATCH[2]}"
-            versionYear="''${BASH_REMATCH[3]}"
-            versionMajor="''${BASH_REMATCH[4]}"
-            versionMinor="''${BASH_REMATCH[5]}"
-            versionRel="''${BASH_REMATCH[6]}"
-        else
-            echo "'$wget_command' does not match the expected format $regex" >&2
-            exit 1
-        fi
-
-        # Always reconstruct to point at the offline installer
-        url="https://registrationcenter-download.intel.com/akdlm/IRC_NAS/$uuid/$pname-$versionYear.$versionMajor.$versionMinor.''${versionRel}_offline.sh"
-
-        if grep -qF "url = \"$url\"" "$file"; then
-            echo "The URL is the same ($url), skipping update" >&2
-            exit 0
-        fi
-
-        echo "The new download URL is $url, prefetching it to store" >&2
-        hash="$(nix hash convert --hash-algo sha256 "$(nix-prefetch-url --quiet "$url")")"
-
-        sed -i "s|versionYear = \".*\";|versionYear = \"$versionYear\";|" "$file"
-        sed -i "s|versionMajor = \".*\";|versionMajor = \"$versionMajor\";|" "$file"
-        sed -i "s|versionMinor = \".*\";|versionMinor = \"$versionMinor\";|" "$file"
-        sed -i "s|versionRel = \".*\";|versionRel = \"$versionRel\";|" "$file"
-        sed -i "s|url = \".*\";|url = \"$url\";|" "$file"
-        sed -i "s|hash = \".*\";|hash = \"$hash\";|" "$file"
-      '';
-    });
-
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9c834c5feb27..59f078d1d8c9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -975,6 +975,10 @@ mapAliases {
   inotifyTools = throw "'inotifyTools' has been renamed to/replaced by 'inotify-tools'"; # Converted to throw 2025-10-27
   insync-emblem-icons = throw "'insync-emblem-icons' has been removed, use 'insync-nautilus' instead"; # Added 2025-05-14
   intel2200BGFirmware = warnAlias "'intel2200BGFirmware' has been renamed to 'ipw2200-firmware'" ipw2200-firmware; # Added 2026-02-08
+  intel-oneapi = {
+    base = warnAlias "'intel-oneapi.base' and 'intel-oneapi.hpc' have been merged upstream into a single package. Please switch to 'intel-oneapi-toolkit'" intel-oneapi-toolkit;
+    hpc = warnAlias "'intel-oneapi.base' and 'intel-oneapi.hpc' have been merged upstream into a single package. Please switch to 'intel-oneapi-toolkit'" intel-oneapi-toolkit;
+  }; # Added 2026-05-04
   invalidateFetcherByDrvHash = throw "'invalidateFetcherByDrvHash' has been renamed to/replaced by 'testers.invalidateFetcherByDrvHash'"; # Converted to throw 2025-10-27
   ioccheck = throw "ioccheck was dropped since it was unmaintained."; # Added 2025-07-06
   ion3 = throw "ion3 was dropped since it was unmaintained."; # Added 2026-02-18
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a91d94416170..6aebc6eae849 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1642,15 +1642,6 @@ with pkgs;
 
   coreboot-configurator = libsForQt5.callPackage ../tools/misc/coreboot-configurator { };
 
-  intel-oneapi = recurseIntoAttrs (
-    (callPackage ../development/libraries/intel-oneapi { })
-    // {
-      # Intel merged the Base and HPC Toolkits into intel-oneapi-toolkit with the 2026.0 release.
-      base = lib.warn "'intel-oneapi.base' and 'intel-oneapi.hpc' have been merged upstream into a single package. Please switch to 'intel-oneapi-toolkit'" intel-oneapi-toolkit;
-      hpc = lib.warn "'intel-oneapi.base' and 'intel-oneapi.hpc' have been merged upstream into a single package. Please switch to 'intel-oneapi-toolkit'" intel-oneapi-toolkit;
-    }
-  );
-
   intelLlvmStdenv = intel-llvm.stdenv;
 
   cambrinary = python3Packages.callPackage ../applications/misc/cambrinary { };
