From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sisco.lv2: drop
Date: Tue, 26 Aug 2025 00:05:02 +0000
Message-ID: <436947.patch.0d2ad193e62c@nixpkgs.nixlore.dev>
In-Reply-To: <436947@nixpkgs.nixlore.dev>
References: <436947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436947/commits/0d2ad193e62c5914ea2db5f3faff9727fc15fcc5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sisco.lv2/default.nix | 65 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 1 insertion(+), 67 deletions(-)
 delete mode 100644 pkgs/applications/audio/sisco.lv2/default.nix

diff --git a/pkgs/applications/audio/sisco.lv2/default.nix b/pkgs/applications/audio/sisco.lv2/default.nix
deleted file mode 100644
index 2163ea5db514..000000000000
--- a/pkgs/applications/audio/sisco.lv2/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  lv2,
-  pkg-config,
-  libGLU,
-  libGL,
-  cairo,
-  pango,
-  libjack2,
-}:
-
-let
-  version = "0.7.0";
-
-  robtkVersion = "80a2585253a861c81f0bfb7e4579c75f5c73af89";
-  robtkName = "robtk-${robtkVersion}";
-
-  src = fetchFromGitHub {
-    owner = "x42";
-    repo = "sisco.lv2";
-    rev = "v${version}";
-    sha256 = "1r6g29yqbdqgkh01x6d3nvmvc58rk2dp94fd0qyyizq37a1qplj1";
-  };
-
-  robtkSrc = fetchFromGitHub {
-    owner = "x42";
-    repo = "robtk";
-    rev = robtkVersion;
-    sha256 = "0gk16nrvnrffqqw0yd015kja9wkgbzvb648bl1pagriabhznhfxl";
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "sisco.lv2";
-  inherit version;
-
-  srcs = [
-    src
-    robtkSrc
-  ];
-  sourceRoot = src.name;
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    lv2
-    pango
-    cairo
-    libjack2
-    libGLU
-    libGL
-  ];
-
-  postUnpack = "chmod u+w -R ${robtkName}-src; mv ${robtkName}-src/* ${sourceRoot}/robtk";
-  sisco_VERSION = version;
-  preConfigure = "makeFlagsArray=(PREFIX=$out)";
-
-  meta = with lib; {
-    description = "Simple audio oscilloscope with variable time scale, triggering, cursors and numeric readout in LV2 plugin format";
-    homepage = "http://x42.github.io/sisco.lv2/";
-    license = licenses.gpl2;
-    maintainers = [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ada5eb0b9855..eeafe3072e87 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2105,6 +2105,7 @@ mapAliases {
   silc_server = throw "'silc_server' has been removed because it is unmaintained"; # Added 2025-05-12
   silc_client = throw "'silc_client' has been removed because it is unmaintained"; # Added 2025-05-12
   siproxd = throw "'siproxd' has been removed as it was unmaintained and incompatible with newer libosip versions"; # Added 2025-05-18
+  sisco.lv2 = throw "'sisco.lv2' has been removed as it was unmaintained and broken"; # Added 2025-08-26
   sheesy-cli = throw "'sheesy-cli' has been removed due to lack of upstream maintenance"; # Added 2025-01-26
   shout = nodePackages.shout; # Added unknown; moved 2024-10-19
   sky = throw "'sky' has been removed because its upstream website disappeared"; # Added 2024-07-21
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d0914e36e76..64012dec2aed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4176,8 +4176,6 @@ with pkgs;
   # aka., pgp-tools
   simplescreenrecorder = libsForQt5.callPackage ../applications/video/simplescreenrecorder { };
 
-  sisco.lv2 = callPackage ../applications/audio/sisco.lv2 { };
-
   sks = callPackage ../servers/sks {
     ocamlPackages = ocaml-ng.ocamlPackages_4_12;
   };
