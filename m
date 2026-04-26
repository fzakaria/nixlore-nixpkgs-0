From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/44] bcompare4: drop
Date: Sun, 26 Apr 2026 12:56:36 +0000
Message-ID: <513691.patch.c180b0dd1c22@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/c180b0dd1c22f6afc0d32453c2836886aa2c4856
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcompare4/package.nix | 127 --------------------------
 pkgs/top-level/aliases.nix            |   1 +
 2 files changed, 1 insertion(+), 127 deletions(-)
 delete mode 100644 pkgs/by-name/bc/bcompare4/package.nix

diff --git a/pkgs/by-name/bc/bcompare4/package.nix b/pkgs/by-name/bc/bcompare4/package.nix
deleted file mode 100644
index 90e805ca7d3b..000000000000
--- a/pkgs/by-name/bc/bcompare4/package.nix
+++ /dev/null
@@ -1,127 +0,0 @@
-{
-  lib,
-  autoPatchelfHook,
-  bzip2,
-  cairo,
-  fetchurl,
-  gdk-pixbuf,
-  glibc,
-  pango,
-  gtk2,
-  libsForQt5,
-  stdenv,
-  runtimeShell,
-  unzip,
-}:
-
-let
-  pname = "bcompare4";
-  version = "4.4.7.28397";
-
-  throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
-
-  srcs = {
-    x86_64-linux = fetchurl {
-      url = "https://www.scootersoftware.com/bcompare-${version}_amd64.deb";
-      sha256 = "sha256-4AWTSoYpVhGmBBxcwHXdg1CGd/04+8yL9pu+gHrsj6U";
-    };
-
-    x86_64-darwin = fetchurl {
-      url = "https://www.scootersoftware.com/BCompareOSX-${version}.zip";
-      sha256 = "sha256-qbpM6hJbv+APo+ed45k3GXrl1HnZRxD1uT2lvaN3oM4=";
-    };
-
-    aarch64-darwin = srcs.x86_64-darwin;
-  };
-
-  src = srcs.${stdenv.hostPlatform.system} or throwSystem;
-
-  linux = stdenv.mkDerivation {
-    inherit
-      pname
-      version
-      src
-      meta
-      ;
-    unpackPhase = ''
-      ar x $src
-      tar xfz data.tar.gz
-    '';
-
-    installPhase = ''
-      mkdir -p $out/{bin,lib,share}
-
-      cp -R usr/{bin,lib,share} $out/
-
-      # Remove library that refuses to be autoPatchelf'ed
-      rm $out/lib/beyondcompare/ext/bcompare_ext_kde.amd64.so
-
-      substituteInPlace $out/bin/bcompare \
-        --replace "/usr/lib/beyondcompare" "$out/lib/beyondcompare" \
-        --replace "ldd" "${glibc.bin}/bin/ldd" \
-        --replace "/bin/bash" "${runtimeShell}"
-
-      # Create symlink bzip2 library
-      ln -s ${bzip2.out}/lib/libbz2.so.1 $out/lib/beyondcompare/libbz2.so.1.0
-    '';
-
-    nativeBuildInputs = [ autoPatchelfHook ];
-
-    buildInputs = [
-      (lib.getLib stdenv.cc.cc)
-      gtk2
-      pango
-      cairo
-      libsForQt5.kio
-      libsForQt5.kservice
-      libsForQt5.ki18n
-      libsForQt5.kcoreaddons
-      gdk-pixbuf
-      bzip2
-    ];
-
-    dontBuild = true;
-    dontConfigure = true;
-    dontWrapQtApps = true;
-
-    __structuredAttrs = true;
-    strictDeps = true;
-  };
-
-  darwin = stdenv.mkDerivation {
-    inherit
-      pname
-      version
-      src
-      meta
-      ;
-    nativeBuildInputs = [ unzip ];
-
-    installPhase = ''
-      mkdir -p $out/Applications/BCompare.app
-      cp -R . $out/Applications/BCompare.app
-    '';
-
-    __structuredAttrs = true;
-    strictDeps = true;
-  };
-
-  meta = {
-    description = "GUI application that allows to quickly and easily compare files and folders";
-    longDescription = ''
-      Beyond Compare is focused. Beyond Compare allows you to quickly and easily compare your files and folders.
-      By using simple, powerful commands you can focus on the differences you're interested in and ignore those you're not.
-      You can then merge the changes, synchronize your files, and generate reports for your records.
-    '';
-    homepage = "https://www.scootersoftware.com";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      ktor
-      arkivm
-    ];
-    platforms = builtins.attrNames srcs;
-    mainProgram = "bcompare";
-  };
-in
-if stdenv.hostPlatform.isDarwin then darwin else linux
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d394df36b439..195bc8c00707 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -365,6 +365,7 @@ mapAliases {
   bazel_6 = throw "bazel_6 has been removed as it will be EOL by the release of Nixpkgs 25.11"; # Added 2025-08-19
   bc-decaf = throw "'bc-decaf' has been moved to 'linphonePackages.bc-decaf'"; # Added 2025-09-20
   bc-soci = throw "'bc-soci' has been moved to 'linphonePackages.bc-soci'"; # Added 2025-09-20
+  bcompare4 = throw "'bcompare4' has been removed due to outdated KF5 dependencies"; # Added 2025-05-01
   bctoolbox = throw "'bctoolbox' has been moved to 'linphonePackages.bctoolbox'"; # Added 2025-09-20
   bcunit = throw "'bcunit' has been moved to 'linphonePackages.bcunit'"; # Added 2025-09-20
   beets-unstable = throw "beets-unstable has been removed in favor of beets since upstream is releasing versions frequently nowadays"; # Added 2025-10-16
