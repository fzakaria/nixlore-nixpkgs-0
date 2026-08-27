From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tremor: drop
Date: Thu, 27 Aug 2026 16:07:44 +0000
Message-ID: <557096.patch.1fd103418188@nixpkgs.nixlore.dev>
In-Reply-To: <557096@nixpkgs.nixlore.dev>
References: <557096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557096/commits/1fd10341818872af018c64c046163ae075523831
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmus/package.nix   |  7 -----
 pkgs/by-name/tr/tremor/package.nix | 47 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 3 files changed, 1 insertion(+), 54 deletions(-)
 delete mode 100644 pkgs/by-name/tr/tremor/package.nix

diff --git a/pkgs/by-name/cm/cmus/package.nix b/pkgs/by-name/cm/cmus/package.nix
index 410f3aa35469..233094059e51 100644
--- a/pkgs/by-name/cm/cmus/package.nix
+++ b/pkgs/by-name/cm/cmus/package.nix
@@ -52,8 +52,6 @@
   libmodplug ? null,
   mpcSupport ? true,
   libmpcdec ? null,
-  tremorSupport ? false,
-  tremor ? null,
   vorbisSupport ? true,
   libvorbis ? null,
   wavpackSupport ? true,
@@ -72,10 +70,6 @@
 
 assert samplerateSupport -> jackSupport;
 
-# vorbis and tremor are mutually exclusive
-assert vorbisSupport -> !tremorSupport;
-assert tremorSupport -> !vorbisSupport;
-
 let
   # https://github.com/cmus/cmus/issues/1459
   ffmpeg = ffmpeg_7;
@@ -123,7 +117,6 @@ let
     (mkFlag mikmodSupport "CONFIG_MIKMOD=y" libmikmod)
     (mkFlag modplugSupport "CONFIG_MODPLUG=y" libmodplug)
     (mkFlag mpcSupport "CONFIG_MPC=y" libmpcdec)
-    (mkFlag tremorSupport "CONFIG_TREMOR=y" tremor)
     (mkFlag vorbisSupport "CONFIG_VORBIS=y" libvorbis)
     (mkFlag wavpackSupport "CONFIG_WAVPACK=y" wavpack)
     (mkFlag opusSupport "CONFIG_OPUS=y" opusfile)
diff --git a/pkgs/by-name/tr/tremor/package.nix b/pkgs/by-name/tr/tremor/package.nix
deleted file mode 100644
index e8fb12f8ab9e..000000000000
--- a/pkgs/by-name/tr/tremor/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  autoreconfHook,
-  pkg-config,
-  libogg,
-}:
-
-stdenv.mkDerivation {
-  pname = "tremor";
-  version = "unstable-2018-03-16";
-
-  src = fetchFromGitLab {
-    owner = "xiph";
-    repo = "tremor";
-    domain = "gitlab.xiph.org";
-    rev = "562307a4a7082e24553f3d2c55dab397a17c4b4f";
-    sha256 = "0m07gq4zfgigsiz8b518xyb19v7qqp76qmp7lb262825vkqzl3zq";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  configureFlags = lib.optional (
-    stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
-  ) "LDFLAGS=-Wl,--undefined-version";
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-  propagatedBuildInputs = [ libogg ];
-
-  preConfigure = ''
-    sed -i /XIPH_PATH_OGG/d configure
-  '';
-
-  meta = {
-    homepage = "https://xiph.org/tremor/";
-    description = "Fixed-point version of the Ogg Vorbis decoder";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6452d66cee02..79da29d0ee80 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2492,6 +2492,7 @@ mapAliases {
   transmission_4-qt6 = lib.warnOnInstantiate "'transmission_4-qt6' has been renamed to 'transmission_4-qt'" transmission_4-qt; # Added 2026-06-25
   travis = throw "'travis' has been removed because upstream has stopped maintaining it, and it contains dependencies with security vulnerabilities."; # Added 2026-02-14
   treefmt2 = throw "'treefmt2' has been renamed to/replaced by 'treefmt'"; # Converted to throw 2025-10-27
+  tremor = throw "'tremor' has been removed because it is unmaintained"; # Added 2026-08-27
   tremor-language-server = throw "'tremor-language-server' has been removed because it is unmaintained"; # Added 2025-11-17
   tremor-rs = throw "'tremor-rs' has been removed because it is unmaintained"; # Added 2025-11-17
   trenchbroom = throw "trenchbroom was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
