From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squashfs-tools: rename from squashfsTools, enable structuredAttrs
Date: Thu, 12 Feb 2026 04:17:45 +0000
Message-ID: <489654.patch.93a668bc54ed@nixpkgs.nixlore.dev>
In-Reply-To: <489654@nixpkgs.nixlore.dev>
References: <489654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489654/commits/93a668bc54ed2020362756e9aa347ec1d5037f6b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream package is called squashfs-tools and other distros also call the package this way https://repology.org/project/squashfs-tools
---
 .../images/portableservice.section.md         |  2 +-
 nixos/lib/make-iso9660-image.nix              |  2 +-
 nixos/lib/make-squashfs.nix                   |  4 +-
 nixos/modules/image/repart-image.nix          |  4 +-
 nixos/modules/virtualisation/incus.nix        |  2 +-
 nixos/tests/non-default-filesystems.nix       |  2 +-
 nixos/tests/rauc.nix                          |  2 +-
 .../virtualization/singularity/generic.nix    |  6 +-
 pkgs/build-support/appimage/default.nix       |  4 +-
 .../portable-service/default.nix              |  2 +-
 pkgs/by-name/bl/bluemail/package.nix          |  4 +-
 pkgs/by-name/ca/cargo-bundle/package.nix      |  4 +-
 pkgs/by-name/di/diffoscope/package.nix        |  4 +-
 pkgs/by-name/di/distrobuilder/package.nix     |  4 +-
 pkgs/by-name/dr/dracut/package.nix            |  4 +-
 pkgs/by-name/du/dumpyara/package.nix          |  4 +-
 pkgs/by-name/ge/gearlever/package.nix         |  4 +-
 pkgs/by-name/he/hey-mail/package.nix          |  4 +-
 pkgs/by-name/no/nordpass/package.nix          |  4 +-
 pkgs/by-name/pl/plex-desktop/package.nix      |  4 +-
 pkgs/by-name/pl/plex-htpc/package.nix         |  4 +-
 pkgs/by-name/sp/spotify/linux.nix             |  4 +-
 pkgs/by-name/sq/squashfs-tools/package.nix    | 80 +++++++++++++++++++
 pkgs/by-name/sq/squashfsTools/package.nix     | 78 ------------------
 pkgs/by-name/te/termius/package.nix           |  4 +-
 pkgs/by-name/tk/tk-safe/package.nix           |  4 +-
 pkgs/by-name/tr/tradingview/package.nix       |  4 +-
 .../vi/vivaldi-ffmpeg-codecs/package.nix      |  4 +-
 .../vi/vivaldi-ffmpeg-codecs/update.sh        |  2 +-
 .../by-name/wi/widevine-cdm/aarch64-linux.nix |  4 +-
 pkgs/by-name/xa/xapp-thumbnailers/package.nix |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 32 files changed, 133 insertions(+), 130 deletions(-)
 create mode 100644 pkgs/by-name/sq/squashfs-tools/package.nix
 delete mode 100644 pkgs/by-name/sq/squashfsTools/package.nix

diff --git a/doc/build-helpers/images/portableservice.section.md b/doc/build-helpers/images/portableservice.section.md
index 43e44fe33aec..276950af4b82 100644
--- a/doc/build-helpers/images/portableservice.section.md
+++ b/doc/build-helpers/images/portableservice.section.md
@@ -68,7 +68,7 @@ See [](#ex-portableService-hello) to understand how to use the output of `portab
 
 : Allows you to override the package that provides {manpage}`mksquashfs(1)`, which is used internally by `portableService`.
 
-  _Default value:_ `pkgs.squashfsTools`.
+  _Default value:_ `pkgs.squashfs-tools`.
 
 `squash-compression` (String; _optional_)
 
diff --git a/nixos/lib/make-iso9660-image.nix b/nixos/lib/make-iso9660-image.nix
index 7c961d795087..8a9d89e5dacc 100644
--- a/nixos/lib/make-iso9660-image.nix
+++ b/nixos/lib/make-iso9660-image.nix
@@ -6,7 +6,7 @@
   xorriso,
   syslinux,
   libossp_uuid,
-  squashfsTools,
+  squashfs-tools,
 
   # The file name of the resulting ISO image.
   isoName ? "cd.iso",
diff --git a/nixos/lib/make-squashfs.nix b/nixos/lib/make-squashfs.nix
index 84adb5793502..cb861acbc373 100644
--- a/nixos/lib/make-squashfs.nix
+++ b/nixos/lib/make-squashfs.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  squashfsTools,
+  squashfs-tools,
   closureInfo,
 
   fileName ? "squashfs",
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
   # to the closure that was used to build it
   unsafeDiscardReferences.out = true;
 
-  nativeBuildInputs = [ squashfsTools ];
+  nativeBuildInputs = [ squashfs-tools ];
 
   buildCommand = ''
     closureInfo=${closureInfo { rootPaths = storeContents; }}
diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
index 129aad48d2f8..3a01a6dc80f1 100644
--- a/nixos/modules/image/repart-image.nix
+++ b/nixos/modules/image/repart-image.nix
@@ -17,7 +17,7 @@
   dosfstools,
   mtools,
   e2fsprogs,
-  squashfsTools,
+  squashfs-tools,
   erofs-utils,
   btrfs-progs,
   xfsprogs,
@@ -104,7 +104,7 @@ let
       mtools
     ];
     "ext4" = [ e2fsprogs.bin ];
-    "squashfs" = [ squashfsTools ];
+    "squashfs" = [ squashfs-tools ];
     "erofs" = [ erofs-utils ];
     "btrfs" = [ btrfs-progs ];
     "xfs" = [ xfsprogs ];
diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index ce414b8896f7..fae12c3714d2 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -61,7 +61,7 @@ let
       rsync
       skopeo
       squashfs-tools-ng
-      squashfsTools
+      squashfs-tools
       sshfs
       swtpm
       systemd
diff --git a/nixos/tests/non-default-filesystems.nix b/nixos/tests/non-default-filesystems.nix
index efa066dde3b3..c00d44755457 100644
--- a/nixos/tests/non-default-filesystems.nix
+++ b/nixos/tests/non-default-filesystems.nix
@@ -179,7 +179,7 @@ with pkgs.lib;
           f.write("squashfs")
 
         subprocess.run([
-          "${pkgs.squashfsTools}/bin/mksquashfs",
+          "${pkgs.squashfs-tools}/bin/mksquashfs",
           "filesystem",
           "${fsImage}",
         ])
diff --git a/nixos/tests/rauc.nix b/nixos/tests/rauc.nix
index 0c650fd3c48b..b5db80d2d29a 100644
--- a/nixos/tests/rauc.nix
+++ b/nixos/tests/rauc.nix
@@ -44,7 +44,7 @@
         runtimeInputs = with pkgs; [
           config.services.rauc.package
           e2fsprogs
-          squashfsTools
+          squashfs-tools
         ];
 
         text = ''
diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index e2804889ebcf..11792fd131c1 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -41,7 +41,7 @@
   # This is for nvidia-container-cli
   nvidia-docker,
   openssl,
-  squashfsTools,
+  squashfs-tools,
   squashfuse,
   # Test dependencies
   singularity-tools,
@@ -143,7 +143,7 @@ in
     gpgme
     libuuid
     openssl
-    squashfsTools # Required at build time by SingularityCE
+    squashfs-tools # Required at build time by SingularityCE
   ]
   # Optional dependencies.
   # Formatting: Optional dependencies are likely to increase.
@@ -179,7 +179,7 @@ in
     fuse2fs # Mount ext3 filesystems
     go
     mount # mount
-    squashfsTools # mksquashfs unsquashfs # Make / unpack squashfs image
+    squashfs-tools # mksquashfs unsquashfs # Make / unpack squashfs image
     squashfuse # squashfuse_ll squashfuse # Mount (without unpacking) a squashfs image without privileges
   ]
   ++ lib.optional enableNvidiaContainerCli nvidia-docker;
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 27c63ff0262d..f62ee9a08f30 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -6,7 +6,7 @@
   gawk,
   libarchive,
   pv,
-  squashfsTools,
+  squashfs-tools,
   buildFHSEnv,
   replaceVarsWith,
   runtimeShell,
@@ -27,7 +27,7 @@ rec {
         gawk
         libarchive
         pv
-        squashfsTools
+        squashfs-tools
       ];
     };
   };
diff --git a/pkgs/build-support/portable-service/default.nix b/pkgs/build-support/portable-service/default.nix
index c0baecb7b767..218e460ef015 100644
--- a/pkgs/build-support/portable-service/default.nix
+++ b/pkgs/build-support/portable-service/default.nix
@@ -38,7 +38,7 @@
   contents ? [ ],
 
   # mksquashfs options
-  squashfsTools ? pkgs.squashfsTools,
+  squashfsTools ? pkgs.squashfs-tools,
   squash-compression ? "xz -Xdict-size 100%",
   squash-block-size ? "1M",
 }:
diff --git a/pkgs/by-name/bl/bluemail/package.nix b/pkgs/by-name/bl/bluemail/package.nix
index 6e48420afe4d..0013c4ce23bc 100644
--- a/pkgs/by-name/bl/bluemail/package.nix
+++ b/pkgs/by-name/bl/bluemail/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchurl,
-  squashfsTools,
+  squashfs-tools,
   autoPatchelfHook,
   copyDesktopItems,
   pango,
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     autoPatchelfHook
     copyDesktopItems
     makeWrapper
-    squashfsTools
+    squashfs-tools
     wrapGAppsHook3
   ];
 
diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
index 40ef02df4a62..8da4593b1dd3 100644
--- a/pkgs/by-name/ca/cargo-bundle/package.nix
+++ b/pkgs/by-name/ca/cargo-bundle/package.nix
@@ -7,7 +7,7 @@
   libxkbcommon,
   wayland,
   openssl,
-  squashfsTools,
+  squashfs-tools,
   makeBinaryWrapper,
   versionCheckHook,
   nix-update-script,
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # squashfs tools are needed to build appimages for Linux
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     wrapProgram $out/bin/cargo-bundle \
-      --prefix PATH : ${lib.makeBinPath [ squashfsTools ]}
+      --prefix PATH : ${lib.makeBinPath [ squashfs-tools ]}
   '';
 
   doInstallCheck = true;
diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index fcbaad8ddf6c..f4b67f67e7e1 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -66,7 +66,7 @@
   R,
   sng,
   sqlite,
-  squashfsTools,
+  squashfs-tools,
   systemdUkify,
   tcpdump,
   ubootTools,
@@ -188,7 +188,7 @@ python.pkgs.buildPythonApplication rec {
       pgpdump
       sng
       sqlite
-      squashfsTools
+      squashfs-tools
       unzip
       xxd
       xz
diff --git a/pkgs/by-name/di/distrobuilder/package.nix b/pkgs/by-name/di/distrobuilder/package.nix
index 676a891d4e84..f0b242a5c4c5 100644
--- a/pkgs/by-name/di/distrobuilder/package.nix
+++ b/pkgs/by-name/di/distrobuilder/package.nix
@@ -13,7 +13,7 @@
   nix-update-script,
   nixosTests,
   pkg-config,
-  squashfsTools,
+  squashfs-tools,
   stdenv,
   wimlib,
 }:
@@ -24,7 +24,7 @@ let
     debootstrap
     gnupg
     gnutar
-    squashfsTools
+    squashfs-tools
   ]
   ++ lib.optionals stdenv.hostPlatform.isx86_64 [
     # repack-windows deps
diff --git a/pkgs/by-name/dr/dracut/package.nix b/pkgs/by-name/dr/dracut/package.nix
index c083b549b618..57f85726ecc6 100644
--- a/pkgs/by-name/dr/dracut/package.nix
+++ b/pkgs/by-name/dr/dracut/package.nix
@@ -22,7 +22,7 @@
   gzip,
   lz4,
   lzop,
-  squashfsTools,
+  squashfs-tools,
   util-linux,
   xz,
   zstd,
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
         gzip
         lz4
         lzop
-        squashfsTools
+        squashfs-tools
         util-linux
         xz
         zstd
diff --git a/pkgs/by-name/du/dumpyara/package.nix b/pkgs/by-name/du/dumpyara/package.nix
index 3ace3aafdc9d..e767ee2548f2 100644
--- a/pkgs/by-name/du/dumpyara/package.nix
+++ b/pkgs/by-name/du/dumpyara/package.nix
@@ -10,7 +10,7 @@
   cpio,
   dumpyara,
   erofs-utils,
-  squashfsTools,
+  squashfs-tools,
   zip,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -56,7 +56,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
           nativeBuildInputs = [
             android-tools
             dumpyara
-            squashfsTools
+            squashfs-tools
             zip
           ];
         }
diff --git a/pkgs/by-name/ge/gearlever/package.nix b/pkgs/by-name/ge/gearlever/package.nix
index f85e3a87d257..4363793b3d49 100644
--- a/pkgs/by-name/ge/gearlever/package.nix
+++ b/pkgs/by-name/ge/gearlever/package.nix
@@ -18,7 +18,7 @@
   bintools,
   libnotify,
   dwarfs,
-  squashfsTools,
+  squashfs-tools,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -86,7 +86,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
         bintools # readelf
         libnotify # notify-send
         dwarfs # dwarfsextract, dwarfsck
-        squashfsTools # unsquashfs
+        squashfs-tools # unsquashfs
       ]
     }"
   ];
diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
index b27c53b9cdbd..2868f511efb3 100644
--- a/pkgs/by-name/he/hey-mail/package.nix
+++ b/pkgs/by-name/he/hey-mail/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  squashfsTools,
+  squashfs-tools,
   makeWrapper,
   autoPatchelfHook,
   c-ares,
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    squashfsTools
+    squashfs-tools
     makeWrapper
     autoPatchelfHook
     wrapGAppsHook3
diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index 86ae3ad11a0e..0d8bdc15894c 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -2,7 +2,7 @@
   fetchurl,
   lib,
   stdenv,
-  squashfsTools,
+  squashfs-tools,
   libxtst,
   libxscrnsaver,
   libxrender,
@@ -112,7 +112,7 @@ let
       hash = "sha256-t78kbKVI9WAhL1+1qZ4tJWXUoXhXUCuUYobbbm09peA=";
     };
 
-    nativeBuildInputs = [ squashfsTools ];
+    nativeBuildInputs = [ squashfs-tools ];
 
     dontStrip = true;
     dontPatchELF = true;
diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 223a5f394320..15418372c9f6 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -18,7 +18,7 @@
   makeShellWrapper,
   minizip,
   nss,
-  squashfsTools,
+  squashfs-tools,
   stdenv,
   writeShellScript,
   xkeyboard_config,
@@ -73,7 +73,7 @@ let
     nativeBuildInputs = [
       autoPatchelfHook
       makeShellWrapper
-      squashfsTools
+      squashfs-tools
     ];
 
     buildInputs = [
diff --git a/pkgs/by-name/pl/plex-htpc/package.nix b/pkgs/by-name/pl/plex-htpc/package.nix
index a6b568ec99e1..98b8ab1159b6 100644
--- a/pkgs/by-name/pl/plex-htpc/package.nix
+++ b/pkgs/by-name/pl/plex-htpc/package.nix
@@ -16,7 +16,7 @@
   makeShellWrapper,
   minizip,
   nss,
-  squashfsTools,
+  squashfs-tools,
   stdenv,
   writeShellScript,
   xkeyboard_config,
@@ -62,7 +62,7 @@ let
     nativeBuildInputs = [
       autoPatchelfHook
       makeShellWrapper
-      squashfsTools
+      squashfs-tools
     ];
 
     buildInputs = [
diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index 14fd578d31a7..c2e69c902d9e 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -2,7 +2,7 @@
   fetchurl,
   lib,
   stdenv,
-  squashfsTools,
+  squashfs-tools,
   libxtst,
   libxscrnsaver,
   libxrender,
@@ -150,7 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     wrapGAppsHook3
     makeShellWrapper
-    squashfsTools
+    squashfs-tools
   ];
 
   dontStrip = true;
diff --git a/pkgs/by-name/sq/squashfs-tools/package.nix b/pkgs/by-name/sq/squashfs-tools/package.nix
new file mode 100644
index 000000000000..4dee7fd21cc0
--- /dev/null
+++ b/pkgs/by-name/sq/squashfs-tools/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  help2man,
+  lz4,
+  lzo,
+  nixosTests,
+  which,
+  xz,
+  zlib,
+  zstd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "squashfs-tools";
+  version = "4.7.5";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "plougher";
+    repo = "squashfs-tools";
+    rev = finalAttrs.version;
+    hash = "sha256-rQ69sXvi6wY8yRyuQzcJZ6MvVGBbIw7vG+kYVHvfQQ8=";
+  };
+
+  patches = [
+    # Fix for Darwin: struct stat uses st_atimespec instead of st_atim.
+    (fetchpatch {
+      url = "https://github.com/plougher/squashfs-tools/commit/f88f4a659d6ab432a57e90fe2f6191149c6b343f.patch";
+      hash = "sha256-XRDV6qtd5jVwt2jbIlLDYKiI1tbVcuij5/vaPj9SN5w=";
+    })
+  ];
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    which
+  ]
+  # when cross-compiling help2man cannot run the cross-compiled binary
+  ++ lib.optionals (stdenv.hostPlatform == stdenv.buildPlatform) [ help2man ];
+  buildInputs = [
+    zlib
+    xz
+    zstd
+    lz4
+    lzo
+  ];
+
+  preBuild = ''
+    cd squashfs-tools
+  '';
+
+  installFlags = [
+    "INSTALL_DIR=${placeholder "out"}/bin"
+    "INSTALL_MANPAGES_DIR=${placeholder "out"}/share/man/man1"
+  ];
+
+  makeFlags = [
+    "XZ_SUPPORT=1"
+    "ZSTD_SUPPORT=1"
+    "LZ4_SUPPORT=1"
+    "LZMA_XZ_SUPPORT=1"
+    "LZO_SUPPORT=1"
+  ];
+
+  passthru.tests = {
+    nixos-iso-boots-and-verifies = nixosTests.boot.biosCdrom;
+  };
+
+  meta = {
+    homepage = "https://github.com/plougher/squashfs-tools";
+    description = "Tool for creating and unpacking squashfs filesystems";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ruuda ];
+    mainProgram = "mksquashfs";
+  };
+})
diff --git a/pkgs/by-name/sq/squashfsTools/package.nix b/pkgs/by-name/sq/squashfsTools/package.nix
deleted file mode 100644
index 5312431c58ba..000000000000
--- a/pkgs/by-name/sq/squashfsTools/package.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  help2man,
-  lz4,
-  lzo,
-  nixosTests,
-  which,
-  xz,
-  zlib,
-  zstd,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "squashfs";
-  version = "4.7.5";
-
-  src = fetchFromGitHub {
-    owner = "plougher";
-    repo = "squashfs-tools";
-    rev = finalAttrs.version;
-    hash = "sha256-rQ69sXvi6wY8yRyuQzcJZ6MvVGBbIw7vG+kYVHvfQQ8=";
-  };
-
-  patches = [
-    # Fix for Darwin: struct stat uses st_atimespec instead of st_atim.
-    (fetchpatch {
-      url = "https://github.com/plougher/squashfs-tools/commit/f88f4a659d6ab432a57e90fe2f6191149c6b343f.patch";
-      hash = "sha256-XRDV6qtd5jVwt2jbIlLDYKiI1tbVcuij5/vaPj9SN5w=";
-    })
-  ];
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    which
-  ]
-  # when cross-compiling help2man cannot run the cross-compiled binary
-  ++ lib.optionals (stdenv.hostPlatform == stdenv.buildPlatform) [ help2man ];
-  buildInputs = [
-    zlib
-    xz
-    zstd
-    lz4
-    lzo
-  ];
-
-  preBuild = ''
-    cd squashfs-tools
-  '';
-
-  installFlags = [
-    "INSTALL_DIR=${placeholder "out"}/bin"
-    "INSTALL_MANPAGES_DIR=${placeholder "out"}/share/man/man1"
-  ];
-
-  makeFlags = [
-    "XZ_SUPPORT=1"
-    "ZSTD_SUPPORT=1"
-    "LZ4_SUPPORT=1"
-    "LZMA_XZ_SUPPORT=1"
-    "LZO_SUPPORT=1"
-  ];
-
-  passthru.tests = {
-    nixos-iso-boots-and-verifies = nixosTests.boot.biosCdrom;
-  };
-
-  meta = {
-    homepage = "https://github.com/plougher/squashfs-tools";
-    description = "Tool for creating and unpacking squashfs filesystems";
-    platforms = lib.platforms.unix;
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ruuda ];
-    mainProgram = "mksquashfs";
-  };
-})
diff --git a/pkgs/by-name/te/termius/package.nix b/pkgs/by-name/te/termius/package.nix
index 5b3728543295..18fdcffa539a 100644
--- a/pkgs/by-name/te/termius/package.nix
+++ b/pkgs/by-name/te/termius/package.nix
@@ -1,6 +1,6 @@
 {
   autoPatchelfHook,
-  squashfsTools,
+  squashfs-tools,
   alsa-lib,
   fetchurl,
   makeDesktopItem,
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
   # TODO: migrate off autoPatchelfHook and use nixpkgs' electron
   nativeBuildInputs = [
     autoPatchelfHook
-    squashfsTools
+    squashfs-tools
     makeWrapper
     wrapGAppsHook3
   ];
diff --git a/pkgs/by-name/tk/tk-safe/package.nix b/pkgs/by-name/tk/tk-safe/package.nix
index e1d734158d4f..b265e2acb01e 100644
--- a/pkgs/by-name/tk/tk-safe/package.nix
+++ b/pkgs/by-name/tk/tk-safe/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchurl,
-  squashfsTools,
+  squashfs-tools,
   autoPatchelfHook,
   copyDesktopItems,
   alsa-lib,
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     autoPatchelfHook
     copyDesktopItems
     makeWrapper
-    squashfsTools
+    squashfs-tools
     wrapGAppsHook3
   ];
 
diff --git a/pkgs/by-name/tr/tradingview/package.nix b/pkgs/by-name/tr/tradingview/package.nix
index 577b894661dd..5ab0c31cc2cf 100644
--- a/pkgs/by-name/tr/tradingview/package.nix
+++ b/pkgs/by-name/tr/tradingview/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   autoPatchelfHook,
-  squashfsTools,
+  squashfs-tools,
   makeBinaryWrapper,
   alsa-lib,
   atk,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoPatchelfHook
     makeBinaryWrapper
-    squashfsTools
+    squashfs-tools
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
index 73d7350c7414..40d3028ac533 100644
--- a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
+++ b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
@@ -1,7 +1,7 @@
 {
   fetchurl,
   lib,
-  squashfsTools,
+  squashfs-tools,
   stdenv,
 }:
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = sources."${stdenv.hostPlatform.system}";
 
-  buildInputs = [ squashfsTools ];
+  buildInputs = [ squashfs-tools ];
 
   unpackPhase = ''
     unsquashfs -dest . $src
diff --git a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/update.sh b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/update.sh
index 9e5041c4ca7e..763a462487f6 100755
--- a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/update.sh
+++ b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p gawk common-updater-scripts coreutils jq squashfsTools
+#!nix-shell -i bash -p gawk common-updater-scripts coreutils jq squashfs-tools
 
 set -eu -o pipefail
 
diff --git a/pkgs/by-name/wi/widevine-cdm/aarch64-linux.nix b/pkgs/by-name/wi/widevine-cdm/aarch64-linux.nix
index 80aa1ae08ff6..57d66e73a592 100644
--- a/pkgs/by-name/wi/widevine-cdm/aarch64-linux.nix
+++ b/pkgs/by-name/wi/widevine-cdm/aarch64-linux.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   fetchFromGitHub,
-  squashfsTools,
+  squashfs-tools,
   python3,
 }:
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    squashfsTools
+    squashfs-tools
     python3
   ];
 
diff --git a/pkgs/by-name/xa/xapp-thumbnailers/package.nix b/pkgs/by-name/xa/xapp-thumbnailers/package.nix
index 4df32d86ac33..93c42e44ac38 100644
--- a/pkgs/by-name/xa/xapp-thumbnailers/package.nix
+++ b/pkgs/by-name/xa/xapp-thumbnailers/package.nix
@@ -12,7 +12,7 @@
   dcraw,
   gimp,
   libjxl,
-  squashfsTools,
+  squashfs-tools,
 
   # Exclude "raw" for now because dcraw is vulnerable.
   enabledThumbnailers ? [
@@ -95,7 +95,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   preFixup =
     let
       runtimeBinPackages =
-        lib.optional (builtins.elem "appimage" enabledThumbnailers) squashfsTools
+        lib.optional (builtins.elem "appimage" enabledThumbnailers) squashfs-tools
         ++ lib.optional (builtins.elem "gimp" enabledThumbnailers) gimp
         ++ lib.optional (builtins.elem "jxl" enabledThumbnailers) libjxl
         ++ lib.optional (builtins.elem "raw" enabledThumbnailers) dcraw;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0b508d886d88..3a6039e5f2cf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2318,6 +2318,7 @@ mapAliases {
   springLobby = throw "springLobby has been removed, as it had been broken since 2023"; # Added 2025-09-16
   sqlar = throw "'sqlar' has been removed, as it is umaintained upstream, and depends on fuse2. Consider using the sqlite builtin VACUUM";
   sqlbag = throw "sqlbag has been removed because it has been marked as broken since May 2024."; # Added 2025-10-11
+  squashfsTools = squashfs-tools; # Added 2026-07-05
   squirreldisk = throw "'squirreldisk' has been removed as it depended on webkitgtk 4.0"; # Added 2026-06-07
   src = throw "The \"src\" package has been renamed to \"simple-revision-control\". If you encounter this error and did not intend to use that package you may have a falsely constructed overlay."; # Added 2025-11-19
   ssh-ashkpass-fullscreen = throw "'ssh-askpass-fullscreen' has been removed as it depended on the deprecated GTK2 engine."; # Added 2026-08-03
