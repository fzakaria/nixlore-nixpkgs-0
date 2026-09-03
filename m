From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpegrescan: drop
Date: Thu, 03 Sep 2026 06:29:09 +0000
Message-ID: <559388.patch.e67e08d2343f@nixpkgs.nixlore.dev>
In-Reply-To: <559388@nixpkgs.nixlore.dev>
References: <559388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559388/commits/e67e08d2343f6f957507505695ffe5636c5647f9
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream archived it: https://github.com/kud/jpegrescan
---
 pkgs/by-name/im/image_optim/package.nix |  4 +-
 pkgs/by-name/jp/jpegrescan/package.nix  | 55 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 3 files changed, 3 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/jp/jpegrescan/package.nix

diff --git a/pkgs/by-name/im/image_optim/package.nix b/pkgs/by-name/im/image_optim/package.nix
index adfd5b2b4c3a..a4538bfb534c 100644
--- a/pkgs/by-name/im/image_optim/package.nix
+++ b/pkgs/by-name/im/image_optim/package.nix
@@ -80,8 +80,8 @@ bundlerApp {
     longDescription = ''
       Command line tool and ruby interface to optimize (lossless compress,
       optionally lossy) jpeg, png, gif and svg images using external utilities
-      (advpng, gifsicle, jhead, jpeg-recompress, jpegoptim, jpegrescan,
-      jpegtran, optipng, oxipng, pngcrush, pngout, pngquant, svgo)
+      (advpng, gifsicle, jhead, jpeg-recompress, jpegoptim, jpegtran, optipng,
+      oxipng, pngcrush, pngout, pngquant, svgo)
     '';
     homepage = "https://github.com/toy/image_optim";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/jp/jpegrescan/package.nix b/pkgs/by-name/jp/jpegrescan/package.nix
deleted file mode 100644
index f6524d6e9afb..000000000000
--- a/pkgs/by-name/jp/jpegrescan/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  perl,
-  perlPackages,
-  libjpeg_original,
-}:
-
-stdenv.mkDerivation {
-  pname = "jpegrescan";
-  version = "unstable-2019-03-27";
-
-  dontBuild = true;
-  dontConfigure = true;
-
-  src = fetchFromGitHub {
-    owner = "kud";
-    repo = "jpegrescan";
-    rev = "3a7de06feabeb3c3235c3decbe2557893c1abe51";
-    sha256 = "0cnl46z28lkqc5x27b8rpghvagahivrqcfvhzcsv9w1qs8qbd6dm";
-  };
-
-  patchPhase = ''
-    patchShebangs jpegrescan
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/jpegrescan
-    mv README.md $out/share/jpegrescan/
-    mkdir $out/bin
-    mv jpegrescan $out/bin
-    chmod +x $out/bin/jpegrescan
-
-    wrapProgram $out/bin/jpegrescan \
-      --prefix PATH : "${libjpeg_original}/bin:" \
-      --prefix PERL5LIB : $PERL5LIB
-  '';
-
-  propagatedBuildInputs = [ perlPackages.FileSlurp ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildInputs = [ perl ];
-
-  meta = {
-    description = "Losslessly shrink any JPEG file";
-    homepage = "https://github.com/kud/jpegrescan";
-    license = lib.licenses.publicDomain;
-    maintainers = with lib.maintainers; [ ramkromberg ];
-    platforms = lib.platforms.all;
-    mainProgram = "jpegrescan";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35cbb274e051..ffcc4f8e303d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1204,6 +1204,7 @@ mapAliases {
   jitsi = throw "'jitsi' has been removed as it relies on gtk2 libraries"; # Added 2026-07-24
   jmtpfs = throw "'jmtpfs' has been removed, as it is unmaintained"; # Added 2026-06-06
   joplin = joplin-cli; # Added 2025-11-03
+  jpegrescan = throw "'jpegrescan' has been removed because it was archived upstream. Consider using 'mozjpeg' instead."; # Added 2026-09-02
   jscoverage = throw "jscoverage has been removed, as it was broken"; # Added 2025-08-25
   jsduck = throw "jsduck has been removed, as it was broken and unmaintained upstream."; # Added 2025-12-02
   jwm-settings-manager = throw "'jwm-settings-manager' has been removed, as it is unmaintained upstream"; # Added 2026-08-01
