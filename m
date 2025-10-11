From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magnetophonDSP.ConstantDetuneChorus: drop
Date: Sat, 11 Oct 2025 15:19:10 +0000
Message-ID: <451029.patch.913713568f29@nixpkgs.nixlore.dev>
In-Reply-To: <451029@nixpkgs.nixlore.dev>
References: <451029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451029/commits/913713568f29baff30182d11d00c55ad813177d4
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 .../ConstantDetuneChorus/default.nix          | 48 -------------------
 pkgs/top-level/all-packages.nix               | 27 ++++++-----
 2 files changed, 15 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/applications/audio/magnetophonDSP/ConstantDetuneChorus/default.nix

diff --git a/pkgs/applications/audio/magnetophonDSP/ConstantDetuneChorus/default.nix b/pkgs/applications/audio/magnetophonDSP/ConstantDetuneChorus/default.nix
deleted file mode 100644
index b10cb501e12e..000000000000
--- a/pkgs/applications/audio/magnetophonDSP/ConstantDetuneChorus/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  faust2jaqt,
-  faust2lv2,
-}:
-stdenv.mkDerivation rec {
-  pname = "constant-detune-chorus";
-  version = "0.1.3";
-
-  src = fetchFromGitHub {
-    owner = "magnetophon";
-    repo = "constant-detune-chorus";
-    rev = "V${version}";
-    sha256 = "1sipmc25fr7w7xqx1r0y6i2zwfkgszzwvhk1v15mnsb3cqvk8ybn";
-  };
-
-  buildInputs = [
-    faust2jaqt
-    faust2lv2
-  ];
-
-  dontWrapQtApps = true;
-
-  buildPhase = ''
-    faust2jaqt -time -vec -t 99999 ConstantDetuneChorus.dsp
-    faust2lv2  -time -vec -t 99999 -gui ConstantDetuneChorus.dsp
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    for f in $(find . -executable -type f); do
-      cp $f $out/bin/
-    done
-    mkdir -p $out/lib/lv2
-    cp -r ConstantDetuneChorus.lv2/ $out/lib/lv2
-  '';
-
-  meta = {
-    description = "Chorus algorithm that maintains constant and symmetric detuning depth (in cents), regardless of modulation rate. For jack and lv2";
-    homepage = "https://github.com/magnetophon/constant-detune-chorus";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.magnetophon ];
-    # ERROR3 : n is NaN in an Interval
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7929573bb49d..59bfacca95d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11826,18 +11826,21 @@ with pkgs;
 
   magic-wormhole = with python3Packages; toPythonApplication magic-wormhole;
 
-  magnetophonDSP = lib.recurseIntoAttrs {
-    CharacterCompressor = callPackage ../applications/audio/magnetophonDSP/CharacterCompressor { };
-    CompBus = callPackage ../applications/audio/magnetophonDSP/CompBus { };
-    ConstantDetuneChorus = callPackage ../applications/audio/magnetophonDSP/ConstantDetuneChorus { };
-    faustCompressors = callPackage ../applications/audio/magnetophonDSP/faustCompressors { };
-    LazyLimiter = callPackage ../applications/audio/magnetophonDSP/LazyLimiter { };
-    MBdistortion = callPackage ../applications/audio/magnetophonDSP/MBdistortion { };
-    pluginUtils = callPackage ../applications/audio/magnetophonDSP/pluginUtils { };
-    RhythmDelay = callPackage ../applications/audio/magnetophonDSP/RhythmDelay { };
-    VoiceOfFaust = callPackage ../applications/audio/magnetophonDSP/VoiceOfFaust { };
-    shelfMultiBand = callPackage ../applications/audio/magnetophonDSP/shelfMultiBand { };
-  };
+  magnetophonDSP =
+    lib.recurseIntoAttrs {
+      CharacterCompressor = callPackage ../applications/audio/magnetophonDSP/CharacterCompressor { };
+      CompBus = callPackage ../applications/audio/magnetophonDSP/CompBus { };
+      faustCompressors = callPackage ../applications/audio/magnetophonDSP/faustCompressors { };
+      LazyLimiter = callPackage ../applications/audio/magnetophonDSP/LazyLimiter { };
+      MBdistortion = callPackage ../applications/audio/magnetophonDSP/MBdistortion { };
+      pluginUtils = callPackage ../applications/audio/magnetophonDSP/pluginUtils { };
+      RhythmDelay = callPackage ../applications/audio/magnetophonDSP/RhythmDelay { };
+      VoiceOfFaust = callPackage ../applications/audio/magnetophonDSP/VoiceOfFaust { };
+      shelfMultiBand = callPackage ../applications/audio/magnetophonDSP/shelfMultiBand { };
+    }
+    // lib.optionalAttrs config.allowAliases {
+      ConstantDetuneChorus = throw "magnetophonDSP.ConstantDetuneChorus has been removed because it has been marked as broken since 2023."; # Added 2025-10-11
+    };
 
   mastodon-bot = nodePackages.mastodon-bot;
 
