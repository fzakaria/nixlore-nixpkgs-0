From: "&&" <twicefoldampersands@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qss-m: init at 1.6.5
Date: Fri, 06 Mar 2026 04:46:39 +0000
Message-ID: <497090.patch.b9cd7502b0f0@nixpkgs.nixlore.dev>
In-Reply-To: <497090@nixpkgs.nixlore.dev>
References: <497090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497090/commits/b9cd7502b0f03869b92183e4ad6666b775456935
X-GitHub-Login: twicefoldampersands
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: && <twicefoldampersands@tutamail.com>

maintainers: fix twicefoldampersands

Signed-off-by: && <twicefoldampersands@tutamail.com>

qss-m: fix for treefmt

Signed-off-by: && <twicefoldampersands@tutamail.com>

qss-m: fix for treefmt, take two

Signed-off-by: && <twicefoldampersands@tutamail.com>

qss-m: improve sourceRoot

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>

qss-m: replace installPhase with postInstall

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>

qss-m: remove redundant makefile field

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>

qss-m: clean up buildFlags

Removed unused build flags for codecs and libraries.

qss-m: apply suggestion from @SuperSandro2000

Replaced `--replace` with `replace-fail` at line 68.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>

qss-m: remove libopus and opusfile dependencies

qss-m: use custom installPhase instead of patching the Makefile

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>

qss: remove postInstall

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 maintainers/maintainer-list.nix   |  2 +-
 pkgs/by-name/qs/qss-m/package.nix | 98 +++++++++++++++++++++++++++++++
 2 files changed, 99 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/qs/qss-m/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 24f1ccb5ba81..8c67f812cb7c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27716,7 +27716,7 @@
     email = "twicefoldampersands@tutamail.com";
     github = "twicefoldampersands";
     githubId = 265906589;
-    keys = [ { fingerprint = "2607 5DDB 15E8 2415 1B89  4B0C 13E6 8B8C 55F6 850F" } ];
+    keys = [ { fingerprint = "2607 5DDB 15E8 2415 1B89  4B0C 13E6 8B8C 55F6 850F"; } ];
   };
   twitchy0 = {
     email = "code@nitinpassa.com";
diff --git a/pkgs/by-name/qs/qss-m/package.nix b/pkgs/by-name/qs/qss-m/package.nix
new file mode 100644
index 000000000000..ff5d4d5d041f
--- /dev/null
+++ b/pkgs/by-name/qs/qss-m/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  SDL2,
+  fetchFromGitHub,
+  gzip,
+  libGL,
+  libGLU,
+  libvorbis,
+  libmad,
+  flac,
+  libogg,
+  libxmp,
+  curlMinimal,
+  zlib,
+  gnutls,
+  libx11,
+  copyDesktopItems,
+  makeDesktopItem,
+  pkg-config,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qss-m";
+  version = "1.6.5";
+
+  src = fetchFromGitHub {
+    owner = "timbergeron";
+    repo = "QSS-M";
+    tag = finalAttrs.version;
+    hash = "sha256-Dm9NsSe6+V1bBgtANl1R9Rvir4QkiQUCi0jdYBqevPA=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/Quake";
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    pkg-config
+  ];
+
+  buildInputs = [
+    gzip
+    libGL
+    libGLU
+    libvorbis
+    libmad
+    flac
+    libogg
+    libxmp
+    SDL2
+    curlMinimal
+    zlib
+    gnutls
+    libx11
+  ];
+
+  buildFlags = [
+    "DO_USERDIRS=1"
+    "USE_CODEC_OPUS=0"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 quakespasm $out/bin/qss-m
+    install -Dm644 ../Misc/QuakeSpasm_512.png $out/share/icons/hicolor/512x512/apps/qss-m.png
+    runHook postInstall
+  '';
+
+  enableParallelBuilding = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "qss-m";
+      exec = finalAttrs.meta.mainProgram;
+      icon = "qss-m";
+      comment = finalAttrs.meta.description;
+      desktopName = "QSS-M";
+      categories = [ "Game" ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Multiplayer-focused engine for iD software's Quake";
+    homepage = "https://qssm.quakeone.com/";
+    longDescription = ''
+      QSS-M is an open source port of the original ID Software Quake.
+      Over 30 years Quake 1.09 became Fitzquake to Quakespasm that led to Quakespasm
+      Spiked and now Quakespasm Spiked Multiplayer (QSS-M). NetQuake competitive
+      multiplayer clients started with ProQuake, transitioned to Qrack or Mark V,
+      and now QSS-M made possible by all those voluntary efforts.
+    '';
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ twicefoldampersands ];
+    mainProgram = "qss-m";
+  };
+})
