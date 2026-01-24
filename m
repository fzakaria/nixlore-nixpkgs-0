From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] by-name/{_0:a-}: modernize, sha256 -> hash
Date: Sat, 24 Jan 2026 19:38:15 +0000
Message-ID: <483445.patch.617ff5bc3b8b@nixpkgs.nixlore.dev>
In-Reply-To: <483445@nixpkgs.nixlore.dev>
References: <483445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483445/commits/617ff5bc3b8b5122d855026a52f9e92fd41fd380
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_0/_010editor/package.nix         |  1 -
 pkgs/by-name/_0/_0xffff/package.nix            |  2 --
 pkgs/by-name/_0/_0xpropo/package.nix           | 10 +++++-----
 pkgs/by-name/_0/_0xproto/package.nix           |  8 ++++----
 pkgs/by-name/_1/_1fps/package.nix              |  7 +++----
 pkgs/by-name/_1/_1oom/package.nix              |  3 ---
 pkgs/by-name/_2/_2048-in-terminal/package.nix  | 10 ++++------
 pkgs/by-name/_2/_20kly/package.nix             | 10 +++++-----
 pkgs/by-name/_2/_2ship2harkinian/package.nix   |  2 --
 pkgs/by-name/_3/_3270font/package.nix          | 10 +++++-----
 pkgs/by-name/_3/_389-ds-base/package.nix       |  3 +--
 pkgs/by-name/_3/_3cpio/package.nix             |  8 +++-----
 pkgs/by-name/_3/_3mux/package.nix              |  8 ++++----
 pkgs/by-name/_6/_64gram/package.nix            |  6 +++---
 pkgs/by-name/_6/_6tunnel/package.nix           | 10 +++++-----
 pkgs/by-name/_7/_7z2hashcat/package.nix        |  2 +-
 pkgs/by-name/_7/_7zz/package.nix               |  4 +---
 pkgs/by-name/_9/_90secondportraits/package.nix |  9 ++++-----
 pkgs/by-name/_9/_915resolution/package.nix     |  8 ++++----
 pkgs/by-name/_9/_9base/package.nix             |  4 +---
 pkgs/by-name/_9/_9pfs/package.nix              | 11 +++++------
 pkgs/by-name/_9/_9ptls/package.nix             |  4 +---
 22 files changed, 59 insertions(+), 81 deletions(-)

diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
index 3884de5b4c22..f9b92f60402b 100644
--- a/pkgs/by-name/_0/_010editor/package.nix
+++ b/pkgs/by-name/_0/_010editor/package.nix
@@ -20,7 +20,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = ".";
 
-  strictDeps = true;
   dontBuild = true;
   dontConfigure = true;
 
diff --git a/pkgs/by-name/_0/_0xffff/package.nix b/pkgs/by-name/_0/_0xffff/package.nix
index b30e4a273375..8c7aff84953c 100644
--- a/pkgs/by-name/_0/_0xffff/package.nix
+++ b/pkgs/by-name/_0/_0xffff/package.nix
@@ -17,8 +17,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-RTpiH6OpC1hRbhLW5Em01oDQdpAZ/mfggCDLSUzOC9s=";
   };
 
-  strictDeps = true;
-
   buildInputs = [ libusb-compat-0_1 ];
 
   installFlags = [
diff --git a/pkgs/by-name/_0/_0xpropo/package.nix b/pkgs/by-name/_0/_0xpropo/package.nix
index 66840e21f966..ba4e24f51aa6 100644
--- a/pkgs/by-name/_0/_0xpropo/package.nix
+++ b/pkgs/by-name/_0/_0xpropo/package.nix
@@ -3,16 +3,16 @@
   stdenvNoCC,
   fetchzip,
 }:
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "0xpropo";
   version = "1.100";
 
   src =
     let
-      underscoreVersion = builtins.replaceStrings [ "." ] [ "_" ] version;
+      underscoreVersion = builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version;
     in
     fetchzip {
-      url = "https://github.com/0xType/0xPropo/releases/download/${version}/0xPropo_${underscoreVersion}.zip";
+      url = "https://github.com/0xType/0xPropo/releases/download/${finalAttrs.version}/0xPropo_${underscoreVersion}.zip";
       hash = "sha256-ZlZNvn9xiOxS+dfGI1rGbh6XlXo3/puAm2vhKh63sK4=";
     };
 
@@ -26,9 +26,9 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     description = "Proportional version of the 0xProto font";
     homepage = "https://github.com/0xType/0xPropo";
-    changelog = "https://github.com/0xType/0xPropo/releases/tag/${version}";
+    changelog = "https://github.com/0xType/0xPropo/releases/tag/${finalAttrs.version}";
     license = lib.licenses.ofl;
     maintainers = with lib.maintainers; [ vinnymeller ];
     platforms = lib.platforms.all;
   };
-}
+})
diff --git a/pkgs/by-name/_0/_0xproto/package.nix b/pkgs/by-name/_0/_0xproto/package.nix
index bbf00e1d4d59..43a5d2c6ae9c 100644
--- a/pkgs/by-name/_0/_0xproto/package.nix
+++ b/pkgs/by-name/_0/_0xproto/package.nix
@@ -4,16 +4,16 @@
   fetchzip,
   nix-update-script,
 }:
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "0xproto";
   version = "2.502";
 
   src =
     let
-      underscoreVersion = builtins.replaceStrings [ "." ] [ "_" ] version;
+      underscoreVersion = builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version;
     in
     fetchzip {
-      url = "https://github.com/0xType/0xProto/releases/download/${version}/0xProto_${underscoreVersion}.zip";
+      url = "https://github.com/0xType/0xProto/releases/download/${finalAttrs.version}/0xProto_${underscoreVersion}.zip";
       hash = "sha256-ffYvfEGMoIJKVEcs2XzhDrq++SkTbQOVvb6X9q+uyu8=";
       stripRoot = false;
     };
@@ -38,4 +38,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = with lib.maintainers; [ edswordsmith ];
     platforms = lib.platforms.all;
   };
-}
+})
diff --git a/pkgs/by-name/_1/_1fps/package.nix b/pkgs/by-name/_1/_1fps/package.nix
index bd2dda9dd807..a1e8c78b7ba4 100644
--- a/pkgs/by-name/_1/_1fps/package.nix
+++ b/pkgs/by-name/_1/_1fps/package.nix
@@ -5,16 +5,15 @@
   libxtst,
   libxi,
   libx11,
-  stdenv,
 }:
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "1fps";
   version = "0.1.17";
 
   src = fetchFromGitHub {
     owner = "1fpsvideo";
     repo = "1fps";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-8dtcW/niwmhVXB2kZdR/RjNg2ArSClL1w4nGI5rP3+Y=";
   };
 
@@ -35,4 +34,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ renesat ];
     mainProgram = "1fps";
   };
-}
+})
diff --git a/pkgs/by-name/_1/_1oom/package.nix b/pkgs/by-name/_1/_1oom/package.nix
index 6a49d1a9525d..b994260de8ec 100644
--- a/pkgs/by-name/_1/_1oom/package.nix
+++ b/pkgs/by-name/_1/_1oom/package.nix
@@ -41,9 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     readline
   ];
 
-  strictDeps = true;
-  enableParallelBuilding = true;
-
   postInstall = ''
     install -d $doc/share/doc/1oom
     install -t $doc/share/doc/1oom \
diff --git a/pkgs/by-name/_2/_2048-in-terminal/package.nix b/pkgs/by-name/_2/_2048-in-terminal/package.nix
index 3ebc6259edbb..5cca59014fa1 100644
--- a/pkgs/by-name/_2/_2048-in-terminal/package.nix
+++ b/pkgs/by-name/_2/_2048-in-terminal/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "2048-in-terminal";
   version = "0-unstable-2022-06-13";
 
@@ -14,24 +14,22 @@ stdenv.mkDerivation rec {
     owner = "alewmoose";
     repo = "2048-in-terminal";
     rev = "bf22f868a2e0e572f22153468585ec0226a4b8b2";
-    sha256 = "sha256-Y5ZQYWOiG3QZZsr+d7olUDGAQ1LhRG9X2hBNQDx+Ztw=";
+    hash = "sha256-Y5ZQYWOiG3QZZsr+d7olUDGAQ1LhRG9X2hBNQDx+Ztw=";
   };
 
   buildInputs = [ ncurses ];
   nativeBuildInputs = [ pkg-config ];
 
-  enableParallelBuilding = true;
-
   preInstall = ''
     mkdir -p $out/bin
   '';
   installFlags = [ "PREFIX=$(out)" ];
 
   meta = {
-    inherit (src.meta) homepage;
+    inherit (finalAttrs.src.meta) homepage;
     description = "Animated console version of the 2048 game";
     mainProgram = "2048-in-terminal";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/by-name/_2/_20kly/package.nix b/pkgs/by-name/_2/_20kly/package.nix
index 6060ce58d784..8114cd582bc7 100644
--- a/pkgs/by-name/_2/_20kly/package.nix
+++ b/pkgs/by-name/_2/_20kly/package.nix
@@ -4,7 +4,7 @@
   python3Packages,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "20kly";
   version = "1.5.0";
 
@@ -13,13 +13,13 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "20kly";
     repo = "20kly";
-    tag = "v${version}";
-    sha256 = "1zxsxg49a02k7zidx3kgk2maa0vv0n1f9wrl5vch07sq3ghvpphx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Hd674RtYHwDZLjTz5IIFewOlqphvjt7iP1MAlcjruv8=";
   };
 
   patchPhase = ''
     substituteInPlace lightyears \
-      --replace \
+      --replace-fail \
         "LIGHTYEARS_DIR = \".\"" \
         "LIGHTYEARS_DIR = \"$out/share\""
   '';
@@ -45,4 +45,4 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ fgaz ];
   };
-}
+})
diff --git a/pkgs/by-name/_2/_2ship2harkinian/package.nix b/pkgs/by-name/_2/_2ship2harkinian/package.nix
index ee4ffc8d32ef..b868d33de3c0 100644
--- a/pkgs/by-name/_2/_2ship2harkinian/package.nix
+++ b/pkgs/by-name/_2/_2ship2harkinian/package.nix
@@ -171,8 +171,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "OPUSFILE_INCLUDE_DIR" "${lib.getDev opusfile}/include/opus")
   ];
 
-  strictDeps = true;
-
   dontAddPrefix = true;
 
   # Linking fails without this
diff --git a/pkgs/by-name/_3/_3270font/package.nix b/pkgs/by-name/_3/_3270font/package.nix
index c11e106136f4..4730af22f215 100644
--- a/pkgs/by-name/_3/_3270font/package.nix
+++ b/pkgs/by-name/_3/_3270font/package.nix
@@ -4,13 +4,13 @@
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "3270font";
   version = "3.0.1";
 
   src = fetchzip {
-    url = "https://github.com/rbanffy/3270font/releases/download/v${version}/3270_fonts_d916271.zip";
-    sha256 = "sha256-Zi6Lp5+sqfjIaHmnaaemaw3i+hXq9mqIsK/81lTkwfM=";
+    url = "https://github.com/rbanffy/3270font/releases/download/v${finalAttrs.version}/3270_fonts_d916271.zip";
+    hash = "sha256-Zi6Lp5+sqfjIaHmnaaemaw3i+hXq9mqIsK/81lTkwfM=";
     stripRoot = false;
   };
 
@@ -32,7 +32,7 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     description = "Monospaced font based on IBM 3270 terminals";
     homepage = "https://github.com/rbanffy/3270font";
-    changelog = "https://github.com/rbanffy/3270font/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/rbanffy/3270font/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = [
       lib.licenses.bsd3
       lib.licenses.ofl
@@ -40,4 +40,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-}
+})
diff --git a/pkgs/by-name/_3/_389-ds-base/package.nix b/pkgs/by-name/_3/_389-ds-base/package.nix
index 8bc62e9394a0..966f0508e70c 100644
--- a/pkgs/by-name/_3/_389-ds-base/package.nix
+++ b/pkgs/by-name/_3/_389-ds-base/package.nix
@@ -139,8 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-debug"
   ];
 
-  enableParallelBuilding = true;
-  # Disable parallel builds as those lack some dependencies:
+  # Disable parallel installation as those lack some dependencies:
   #   ld: cannot find -lslapd: No such file or directory
   # https://hydra.nixos.org/log/h38bj77gav0r6jbi4bgzy1lfjq22k2wy-389-ds-base-2.3.1.drv
   enableParallelInstalling = false;
diff --git a/pkgs/by-name/_3/_3cpio/package.nix b/pkgs/by-name/_3/_3cpio/package.nix
index 41b1672176c9..f5bde29d0522 100644
--- a/pkgs/by-name/_3/_3cpio/package.nix
+++ b/pkgs/by-name/_3/_3cpio/package.nix
@@ -1,21 +1,19 @@
 {
   fetchFromGitHub,
   lib,
-  lz4,
-  lzop,
   nix-update-script,
   rustPlatform,
   stdenv,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "3cpio";
   version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "bdrung";
     repo = "3cpio";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-4ERSH5Kz/e2MuIIgi3XQVnhW0csBPDIvdmEw05OdREA=";
   };
 
@@ -36,4 +34,4 @@ rustPlatform.buildRustPackage rec {
     # https://github.com/rust-lang/libc/issues/4360
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
diff --git a/pkgs/by-name/_3/_3mux/package.nix b/pkgs/by-name/_3/_3mux/package.nix
index b130f4b861f5..8d70df223105 100644
--- a/pkgs/by-name/_3/_3mux/package.nix
+++ b/pkgs/by-name/_3/_3mux/package.nix
@@ -6,15 +6,15 @@
   makeWrapper,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "3mux";
   version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "aaronjanse";
     repo = "3mux";
-    tag = "v${version}";
-    sha256 = "sha256-QT4QXTlJf2NfTqXE4GF759EoW6Ri12lxDyodyEFc+ag=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QT4QXTlJf2NfTqXE4GF759EoW6Ri12lxDyodyEFc+ag=";
   };
 
   patches = [
@@ -64,4 +64,4 @@ buildGoModule rec {
     ];
     platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index d0e5002c6115..978b9b0a38ff 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -8,14 +8,14 @@
 telegram-desktop.override {
   pname = "64gram";
   inherit withWebkit;
-  unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: rec {
+  unwrapped = telegram-desktop.unwrapped.overrideAttrs (finalAttrs: {
     pname = "64gram-unwrapped";
     version = "1.1.93";
 
     src = fetchFromGitHub {
       owner = "TDesktop-x64";
       repo = "tdesktop";
-      tag = "v${version}";
+      tag = "v${finalAttrs.version}";
       hash = "sha256-AwzTmEaN6MsJNq1W+cyAbg+QkYrPaV2LXmt3NzKc/vQ=";
       fetchSubmodules = true;
     };
@@ -25,7 +25,7 @@ telegram-desktop.override {
       license = lib.licenses.gpl3Only;
       platforms = lib.platforms.all;
       homepage = "https://github.com/TDesktop-x64/tdesktop";
-      changelog = "https://github.com/TDesktop-x64/tdesktop/releases/tag/v${version}";
+      changelog = "https://github.com/TDesktop-x64/tdesktop/releases/tag/v${finalAttrs.version}";
       maintainers = with lib.maintainers; [ clot27 ];
       mainProgram = "Telegram";
     };
diff --git a/pkgs/by-name/_6/_6tunnel/package.nix b/pkgs/by-name/_6/_6tunnel/package.nix
index 29fcdc928f63..f6b6f9ef0e43 100644
--- a/pkgs/by-name/_6/_6tunnel/package.nix
+++ b/pkgs/by-name/_6/_6tunnel/package.nix
@@ -5,15 +5,15 @@
   autoreconfHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "6tunnel";
   version = "0.14";
 
   src = fetchFromGitHub {
     owner = "wojtekka";
     repo = "6tunnel";
-    tag = version;
-    sha256 = "sha256-ftTAFjHlXRrXH6co8bX0RY092lAmv15svZn4BKGVuq0=";
+    tag = finalAttrs.version;
+    hash = "sha256-ftTAFjHlXRrXH6co8bX0RY092lAmv15svZn4BKGVuq0=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -22,8 +22,8 @@ stdenv.mkDerivation rec {
     description = "Tunnelling for application that don't speak IPv6";
     mainProgram = "6tunnel";
     homepage = "https://github.com/wojtekka/6tunnel";
-    changelog = "https://github.com/wojtekka/6tunnel/blob/${version}/ChangeLog";
+    changelog = "https://github.com/wojtekka/6tunnel/blob/${finalAttrs.version}/ChangeLog";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/by-name/_7/_7z2hashcat/package.nix b/pkgs/by-name/_7/_7z2hashcat/package.nix
index 7e9bfd670850..64627fe036f1 100644
--- a/pkgs/by-name/_7/_7z2hashcat/package.nix
+++ b/pkgs/by-name/_7/_7z2hashcat/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "philsmd";
     repo = "7z2hashcat";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-BmpO2VLcuUtQaN4qmLm0YQEfK5iE+2hw4k6uBbwcFS4=";
   };
 
diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
index cc084c3e199b..d64a2fd0f40b 100644
--- a/pkgs/by-name/_7/_7zz/package.nix
+++ b/pkgs/by-name/_7/_7zz/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = lib.optionalString stdenv.hostPlatform.isMinGW ''
     substituteInPlace CPP/7zip/7zip_gcc.mak C/7zip_gcc_c.mak \
-      --replace windres.exe ${stdenv.cc.targetPrefix}windres
+      --replace-fail windres.exe ${stdenv.cc.targetPrefix}windres
   '';
 
   env.NIX_CFLAGS_COMPILE = toString (
@@ -101,8 +101,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   setupHook = ./setup-hook.sh;
 
-  enableParallelBuilding = true;
-
   preBuild = "cd CPP/7zip/Bundles/Alone2";
 
   installPhase = ''
diff --git a/pkgs/by-name/_9/_90secondportraits/package.nix b/pkgs/by-name/_9/_90secondportraits/package.nix
index 557871e714e4..71774d90462a 100644
--- a/pkgs/by-name/_9/_90secondportraits/package.nix
+++ b/pkgs/by-name/_9/_90secondportraits/package.nix
@@ -17,7 +17,7 @@ let
 
   icon = fetchurl {
     url = "http://tangramgames.dk/img/thumb/90secondportraits.png";
-    sha256 = "13k6cq8s7jw77j81xfa5ri41445m778q6iqbfplhwdpja03c6faw";
+    hash = "sha256-XDnDBlDyNg7pdQtHg9E5tRASSMxFuR6QPIfLoxFmZo4=";
   };
 
   desktopItems = [
@@ -33,14 +33,14 @@ let
   ];
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   inherit pname desktopItems;
   version = "1.01b";
 
   src = fetchFromGitHub {
     owner = "SimonLarsen";
     repo = "90-Second-Portraits";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-xxgB8Aw7QTK9lPus7Q4E7iP2/rRfCwwiYbk5NqzujHI=";
     fetchSubmodules = true;
   };
@@ -88,5 +88,4 @@ stdenv.mkDerivation rec {
     ];
     downloadPage = "http://tangramgames.dk/games/90secondportraits";
   };
-
-}
+})
diff --git a/pkgs/by-name/_9/_915resolution/package.nix b/pkgs/by-name/_9/_915resolution/package.nix
index 681855bb2862..c71ac204b9bd 100644
--- a/pkgs/by-name/_9/_915resolution/package.nix
+++ b/pkgs/by-name/_9/_915resolution/package.nix
@@ -4,13 +4,13 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "915resolution";
   version = "0.5.3";
 
   src = fetchurl {
-    url = "http://915resolution.mango-lang.org/915resolution-${version}.tar.gz";
-    sha256 = "0hmmy4kkz3x6yigz6hk99416ybznd67dpjaxap50nhay9f1snk5n";
+    url = "http://915resolution.mango-lang.org/915resolution-${finalAttrs.version}.tar.gz";
+    hash = "sha256-tkyrg0teQQvKVV3J245p9i9vAklpQvNf9KaPPyfxtUI=";
   };
 
   patchPhase = "rm *.o";
@@ -26,4 +26,4 @@ stdenv.mkDerivation rec {
     ];
     license = lib.licenses.publicDomain;
   };
-}
+})
diff --git a/pkgs/by-name/_9/_9base/package.nix b/pkgs/by-name/_9/_9base/package.nix
index 2b4f76e55f42..74dcea5efe7f 100644
--- a/pkgs/by-name/_9/_9base/package.nix
+++ b/pkgs/by-name/_9/_9base/package.nix
@@ -39,11 +39,9 @@ stdenv.mkDerivation {
   # the 9yacc script needs to be executed to build other items
   preBuild = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     substituteInPlace ./yacc/9yacc \
-      --replace "../yacc/yacc" "${lib.getExe' pkgsBuildHost._9base "yacc"}"
+      --replace-fail "../yacc/yacc" "${lib.getExe' pkgsBuildHost._9base "yacc"}"
   '';
 
-  enableParallelBuilding = true;
-  strictDeps = true;
   nativeBuildInputs = [ pkg-config ];
   env.NIX_CFLAGS_COMPILE = toString [
     # workaround build failure on -fno-common toolchains like upstream
diff --git a/pkgs/by-name/_9/_9pfs/package.nix b/pkgs/by-name/_9/_9pfs/package.nix
index 618710516d33..ba29de2f8c11 100644
--- a/pkgs/by-name/_9/_9pfs/package.nix
+++ b/pkgs/by-name/_9/_9pfs/package.nix
@@ -7,19 +7,19 @@
   gitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "9pfs";
   version = "0.5";
 
   src = fetchFromGitHub {
     owner = "ftrvxmtrx";
     repo = "9pfs";
-    tag = version;
-    sha256 = "sha256-NT8oIQK8Os3HRZLOH2OvauiCvh5bXZFbeEtTFbzNvrs=";
+    tag = finalAttrs.version;
+    hash = "sha256-NT8oIQK8Os3HRZLOH2OvauiCvh5bXZFbeEtTFbzNvrs=";
   };
 
   postPatch = ''
-    substituteInPlace Makefile --replace "pkg-config" "$PKG_CONFIG"
+    substituteInPlace Makefile --replace-fail "pkg-config" "$PKG_CONFIG"
   '';
 
   makeFlags = [
@@ -28,7 +28,6 @@ stdenv.mkDerivation rec {
   ];
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ fuse ];
-  enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater { };
 
@@ -43,4 +42,4 @@ stdenv.mkDerivation rec {
       bsd2
     ];
   };
-}
+})
diff --git a/pkgs/by-name/_9/_9ptls/package.nix b/pkgs/by-name/_9/_9ptls/package.nix
index 9434035f64e7..09111c10085f 100644
--- a/pkgs/by-name/_9/_9ptls/package.nix
+++ b/pkgs/by-name/_9/_9ptls/package.nix
@@ -5,11 +5,9 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  inherit (tlsclient) src version enableParallelBuilding;
+  inherit (tlsclient) src version;
   pname = "9ptls";
 
-  strictDeps = true;
-
   buildFlags = [ "mount.9ptls" ];
   installFlags = [
     "PREFIX=$(out)"
