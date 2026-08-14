From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gimpPlugins: remove all plugins that are broken on gimp3
Date: Fri, 14 Aug 2026 19:44:05 +0000
Message-ID: <552743.patch.5f4eb80a806f@nixpkgs.nixlore.dev>
In-Reply-To: <552743@nixpkgs.nixlore.dev>
References: <552743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552743/commits/5f4eb80a806f1867bb65029460f7da14e05c61c5
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked in repl which plugins were broken in `gimp3Plugins`, and removed
them. All plugins that are left are marked working on gimp3, but I have
not personally tested them.
---
 .../graphics/gimp/plugins/default.nix         | 227 ------------------
 1 file changed, 227 deletions(-)

diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index 6bf0409a0a89..9a22118e0eb8 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -100,119 +100,6 @@ lib.makeScope pkgs.newScope (
     # Allow overriding GIMP package in the scope.
     gimp = gimpArg;
 
-    bimp = pluginDerivation rec {
-      /*
-        menu:
-        File/Batch Image Manipulation...
-      */
-      pname = "bimp";
-      version = "2.6";
-
-      src = fetchFromGitHub {
-        owner = "alessandrofrancesconi";
-        repo = "gimp-plugin-bimp";
-        rev = "v${version}";
-        hash = "sha256-IJ3+/9UwxJTRo0hUdzlOndOHwso1wGv7Q4UuhbsFkco=";
-      };
-
-      patches = [
-        # Allow overriding installation path
-        # https://github.com/alessandrofrancesconi/gimp-plugin-bimp/pull/311
-        (fetchpatch {
-          url = "https://github.com/alessandrofrancesconi/gimp-plugin-bimp/commit/098edb5f70a151a3f377478fd6e0d08ed56b8ef7.patch";
-          sha256 = "2Afx9fmdn6ztbsll2f2j7mfffMWYWyr4BuBy9ySV6vM=";
-        })
-      ];
-
-      postPatch = ''
-        substituteInPlace Makefile \
-          --replace-fail "gcc" "${stdenv.cc.targetPrefix}cc"
-      '';
-
-      nativeBuildInputs = with pkgs; [ which ];
-
-      # workaround for issue:
-      # https://github.com/alessandrofrancesconi/gimp-plugin-bimp/issues/411
-      env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-
-      installFlags = [
-        "SYSTEM_INSTALL_DIR=${placeholder "out"}/${gimp.targetPluginDir}/bimp"
-      ];
-
-      installTargets = [ "install-admin" ];
-
-      meta = {
-        broken = gimp.apiVersion != "2.0";
-        description = "Batch Image Manipulation Plugin for GIMP";
-        homepage = "https://github.com/alessandrofrancesconi/gimp-plugin-bimp";
-        license = lib.licenses.gpl2Plus;
-        maintainers = [ ];
-      };
-    };
-
-    farbfeld = pluginDerivation {
-      pname = "farbfeld";
-      version = "0-unstable-2019-08-12";
-
-      src = fetchFromGitHub {
-        owner = "ids1024";
-        repo = "gimp-farbfeld";
-        rev = "5feacebf61448bd3c550dda03cd08130fddc5af4";
-        sha256 = "1vmw7k773vrndmfffj0m503digdjmkpcqy2r3p3i5x0qw9vkkkc6";
-      };
-
-      installPhase = ''
-        installPlugin farbfeld
-      '';
-
-      meta = {
-        broken = gimp.apiVersion != "2.0";
-        description = "Gimp plug-in for the farbfeld image format";
-        homepage = "https://github.com/ids1024/gimp-farbfeld";
-        license = lib.licenses.mit;
-        maintainers = with lib.maintainers; [ sikmir ];
-      };
-    };
-
-    fourier = pluginDerivation rec {
-      /*
-        menu:
-        Filters/Generic/FFT Forward
-        Filters/Generic/FFT Inverse
-      */
-      pname = "fourier";
-      version = "0.4.3";
-
-      src = fetchurl {
-        url = "https://www.lprp.fr/files/old-web/soft/gimp/${pname}-${version}.tar.gz";
-        sha256 = "0mf7f8vaqs2madx832x3kcxw3hv3w3wampvzvaps1mkf2kvrjbsn";
-      };
-
-      buildInputs = with pkgs; [ fftw ];
-
-      postPatch = ''
-        substituteInPlace Makefile --replace '$(GCC)' '$(CC)'
-
-        # The tarball contains a prebuilt binary.
-        make clean
-      '';
-
-      installPhase = ''
-        runHook preInstall
-
-        installPlugin fourier
-
-        runHook postInstall
-      '';
-
-      meta = {
-        broken = gimp.apiVersion != "2.0";
-        description = "GIMP plug-in to do the fourier transform";
-        homepage = "https://www.lprp.fr/gimp_plugin_en/";
-        license = lib.licenses.gpl3Plus;
-      };
-    };
-
     resynthesizer = pluginDerivation rec {
       /*
         menu:
@@ -247,125 +134,11 @@ lib.makeScope pkgs.newScope (
       };
     };
 
-    texturize = pluginDerivation {
-      pname = "texturize";
-      version = "2.2-unstable-2021-12-03";
-      src = fetchFromGitHub {
-        owner = "lmanul";
-        repo = "gimp-texturize";
-        rev = "9ceff0d411cda018108e5477320669b8d00d811e";
-        sha256 = "haYS0K3oAPlHtHB8phOCX5/gtWq9uiVQhG5ZhAFX0t0=";
-      };
-      nativeBuildInputs = with pkgs; [
-        meson
-        ninja
-        gettext
-      ];
-
-      meta = {
-        broken = gimp.apiVersion != "2.0";
-        homepage = "https://github.com/lmanul/gimp-texturize";
-      };
-    };
-
-    waveletSharpen = pluginDerivation {
-      /*
-        menu:
-        Filters/Enhance/Wavelet sharpen
-      */
-      pname = "wavelet-sharpen";
-      version = "0.1.2";
-
-      src = fetchurl {
-        url = "https://github.com/pixlsus/registry.gimp.org_static/raw/master/registry.gimp.org/files/wavelet-sharpen-0.1.2.tar.gz";
-        sha256 = "0vql1k67i21g5ivaa1jh56rg427m0icrkpryrhg75nscpirfxxqw";
-      };
-
-      env = {
-        # Workaround build failure on -fno-common toolchains like upstream
-        # gcc-10. Otherwise build fails as:
-        #   ld: interface.o:(.bss+0xe0): multiple definition of `fimg'; plugin.o:(.bss+0x40): first defined here
-        NIX_CFLAGS_COMPILE = "-fcommon";
-        NIX_LDFLAGS = "-lm";
-      };
-
-      installPhase = "installPlugin src/wavelet-sharpen"; # TODO translations are not copied .. How to do this on nix?
-
-      meta = {
-        broken = gimp.apiVersion != "2.0";
-      };
-    };
-
-    lqrPlugin = pluginDerivation rec {
-      /*
-        menu:
-        Layer/Liquid Rescale
-      */
-      pname = "lqr-plugin";
-      version = "0.7.2";
-      buildInputs = with pkgs; [ liblqr1 ];
-      src = fetchFromGitHub {
-        owner = "carlobaldassi";
-        repo = "gimp-lqr-plugin";
-        rev = "v${version}";
-        sha256 = "81ajdZ2zQi/THxnBlSeT36tVTEzrS1YqLGpHMhFTKAo=";
-      };
-      patches = [
-        # Pull upstream fix for -fno-common toolchain support:
-        #   https://github.com/carlobaldassi/gimp-lqr-plugin/pull/6
-        (fetchpatch {
-          name = "fno-common.patch";
-          url = "https://github.com/carlobaldassi/gimp-lqr-plugin/commit/ae3464a82e1395fc577cc94999bdc7c4a7bb35f1.patch";
-          sha256 = "EdjZWM6U1bhUmsOnLA8iJ4SFKuAXHIfNPzxZqel+JrY=";
-        })
-      ];
-
-      meta = {
-        broken = gimp.apiVersion != "2.0";
-        homepage = "https://github.com/carlobaldassi/gimp-lqr-plugin";
-      };
-    };
-
     gmic = pkgs.gmic-qt.override {
       variant = "gimp";
       inherit (self) gimp;
     };
 
-    gimplensfun = pluginDerivation {
-      version = "0.2.4-unstable-2018-10-21";
-      pname = "gimplensfun";
-
-      src = fetchFromGitHub {
-        owner = "seebk";
-        repo = "GIMP-Lensfun";
-        rev = "1c5a5c1534b5faf098b7441f8840d22835592f17";
-        sha256 = "1jj3n7spkjc63aipwdqsvq9gi07w13bb1v8iqzvxwzld2kxa3c8w";
-      };
-
-      buildInputs = (
-        with pkgs;
-        [
-          lensfun
-          gexiv2_0_10
-        ]
-        ++ lib.optional stdenv.cc.isClang llvmPackages.openmp
-      );
-
-      installPhase = "
-      installPlugin gimp-lensfun
-    ";
-
-      meta = {
-        broken = gimp.apiVersion != "2.0";
-        description = "GIMP plugin to correct lens distortion using the lensfun library and database";
-
-        homepage = "https://seebk.github.io/GIMP-Lensfun/";
-
-        license = lib.licenses.gpl3Plus;
-        maintainers = [ ];
-      };
-    };
-
     # =============== simple script files ====================
 
     lightning = scriptDerivation {
