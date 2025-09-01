From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmsynth: drop
Date: Mon, 01 Sep 2025 15:48:41 +0000
Message-ID: <439238.patch.d9e9a62fcbf9@nixpkgs.nixlore.dev>
In-Reply-To: <439238@nixpkgs.nixlore.dev>
References: <439238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439238/commits/d9e9a62fcbf94a5984e3a5df66705dc47397cd6d
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- no non-treewide changes to the nix package expression since 2019
- source pinned to an unstable version from 2015
- broken for a while on hydra
- no dependent packages
---
 pkgs/by-name/fm/fmsynth/package.nix | 61 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/fm/fmsynth/package.nix

diff --git a/pkgs/by-name/fm/fmsynth/package.nix b/pkgs/by-name/fm/fmsynth/package.nix
deleted file mode 100644
index 982504c84410..000000000000
--- a/pkgs/by-name/fm/fmsynth/package.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gtkmm2,
-  lv2,
-  lvtk,
-  pkg-config,
-}:
-stdenv.mkDerivation {
-  pname = "fmsynth-unstable";
-  version = "2015-02-07";
-  src = fetchFromGitHub {
-    owner = "Themaister";
-    repo = "libfmsynth";
-    rev = "9ffa1d2fea287f1209b210d2dbde2f0f60f37176";
-    sha256 = "1bk0bpr069hzx2508rgfbwpxiqgr7dmdkhqdywmd2i4rmibgrm1q";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    gtkmm2
-    lv2
-    lvtk
-  ];
-
-  buildPhase = ''
-    cd lv2
-    substituteInPlace GNUmakefile --replace "/usr/lib/lv2" "$out/lib/lv2"
-    make  SIMD=0
-  '';
-
-  preInstall = "mkdir -p $out/lib/lv2";
-
-  meta = {
-    description = "Flexible 8 operator FM synthesizer for LV2";
-    longDescription = ''
-      The synth core supports:
-
-      - Arbitrary amounts of polyphony
-      - 8 operators
-      - No fixed "algorithms"
-      - Arbitrary modulation, every operator can modulate any other operator, even itself
-      - Arbitrary carrier selection, every operator can be a carrier
-      - Sine LFO, separate LFO per voice, modulates amplitude and frequency of operators
-      - Envelope per operator
-      - Carrier stereo panning
-      - Velocity sensitivity per operator
-      - Mod wheel sensitivity per operator
-      - Pitch bend
-      - Keyboard scaling
-      - Sustain, sustained keys can overlap each other for a very rich sound
-      - Full floating point implementation optimized for SIMD
-      - Hard real-time constraints
-    '';
-    homepage = "https://github.com/Themaister/libfmsynth";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.magnetophon ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7155fddfd0d3..537566641900 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -913,6 +913,7 @@ mapAliases {
   flutter326 = throw "flutter326 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-06-08
   fluxctl = throw "fluxctl is unmaintained and has been removed. Migration to flux2 is recommended"; # Added 2025-05-11
   fluxus = throw "fluxus has been removed because it hasn't been updated in 9 years and depended on insecure Racket 7.9"; # Added 2024-12-06
+  fmsynth = throw "'fmsynth' has been removed as it was broken and unmaintained both upstream and in nixpkgs."; # Added 2025-09-01
   fmt_8 = throw "fmt_8 has been removed as it is obsolete and was no longer used in the tree"; # Added 2024-11-12
   fntsample = throw "fntsample has been removed as it is unmaintained upstream"; # Added 2025-04-21
   foldingathome = throw "'foldingathome' has been renamed to/replaced by 'fahclient'"; # Converted to throw 2024-10-17
