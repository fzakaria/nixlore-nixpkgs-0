From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenv: add manual purl matches with adjusted variables
Date: Thu, 11 Jun 2026 17:15:23 +0000
Message-ID: <530795.patch.ccb8d22f592f@nixpkgs.nixlore.dev>
In-Reply-To: <530795@nixpkgs.nixlore.dev>
References: <530795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530795/commits/ccb8d22f592fc04609aaa6314c4dd820c445be70
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 4.5 (claude-sonnet-4-5)
---
 pkgs/by-name/ar/arrow-cpp/package.nix         |  4 ++
 pkgs/by-name/as/asciidoc/package.nix          | 12 +++++
 pkgs/by-name/de/devilutionx/package.nix       |  4 ++
 pkgs/by-name/fi/fire/package.nix              |  4 ++
 pkgs/by-name/fl/fladder/package.nix           |  4 ++
 pkgs/by-name/gi/gitnuro/package.nix           | 32 +++++++++-----
 pkgs/by-name/lo/logisim-evolution/package.nix |  8 ++++
 pkgs/by-name/ma/martin/package.nix            |  8 ++++
 pkgs/by-name/mo/moproxy/package.nix           |  4 ++
 pkgs/by-name/op/openloco/package.nix          |  4 ++
 pkgs/by-name/pg/pgsql-tools/package.nix       |  6 +++
 pkgs/by-name/pi/pinegrow/package.nix          |  4 ++
 pkgs/by-name/sh/sherpa-onnx/package.nix       | 44 +++++++++++++++++++
 pkgs/by-name/te/techmino/package.nix          |  8 ++++
 14 files changed, 134 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
index dd34b8b68182..d51fe69d73ac 100644
--- a/pkgs/by-name/ar/arrow-cpp/package.nix
+++ b/pkgs/by-name/ar/arrow-cpp/package.nix
@@ -116,6 +116,10 @@ stdenv.mkDerivation (finalAttrs: {
       ARROW_JEMALLOC_URL = fetchurl {
         url = "https://github.com/jemalloc/jemalloc/releases/download/5.3.0/jemalloc-5.3.0.tar.bz2";
         hash = "sha256-LbgtHnEZ3z5xt2QCGbbf6EeJvAU3mDw7esT3GJrs/qo=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "jemalloc/jemalloc@5.3.0";
+        };
       };
     }
     // {
diff --git a/pkgs/by-name/as/asciidoc/package.nix b/pkgs/by-name/as/asciidoc/package.nix
index 8ceb6a06a487..99ea08b21c05 100644
--- a/pkgs/by-name/as/asciidoc/package.nix
+++ b/pkgs/by-name/as/asciidoc/package.nix
@@ -126,17 +126,29 @@ let
   deckjsBackendSrc = fetchurl {
     url = "https://github.com/downloads/houqp/asciidoc-deckjs/deckjs-1.6.2.zip";
     sha256 = "1siy1j8naj5irrrrv5bfgl4d8nal6j9pyahy4f50wmrr9wv59s46";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "houqp/asciidoc-deckjs@1.6.2";
+    };
   };
 
   # the odf backend is actually two plugins: odt + odp
   odtBackendSrc = fetchurl {
     url = "https://github.com/downloads/dagwieers/asciidoc-odf/odt-backend-0.1.zip";
     sha256 = "1zaa97h9sx6ncxcdkl1x3ggydi7f8kjgvrnpjnkjiizi45k350kw";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "dagwieers/asciidoc-odf@0.1";
+    };
   };
 
   odpBackendSrc = fetchurl {
     url = "https://github.com/downloads/dagwieers/asciidoc-odf/odp-backend-0.1.zip";
     sha256 = "08ya4bskygzqkfqwjllpg31qc5k08xp2k78z9b2480g8y57bfy10";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "dagwieers/asciidoc-odf@0.1";
+    };
   };
 
 in
diff --git a/pkgs/by-name/de/devilutionx/package.nix b/pkgs/by-name/de/devilutionx/package.nix
index 7f37b1261e88..f711b3efcce4 100644
--- a/pkgs/by-name/de/devilutionx/package.nix
+++ b/pkgs/by-name/de/devilutionx/package.nix
@@ -40,6 +40,10 @@ let
   libsmackerdec = fetchurl {
     url = "https://github.com/diasurgical/libsmackerdec/archive/91e732bb6953489077430572f43fc802bf2c75b2.tar.gz";
     sha256 = "sha256-5WXjfvGuT4hG2cnCS4YbxW/c4tek7OR95EjgCqkEi4c=";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "diasurgical/libsmackerdec@91e732bb6953489077430572f43fc802bf2c75b2";
+    };
   };
 
   # fork with patches, far behind upstream
diff --git a/pkgs/by-name/fi/fire/package.nix b/pkgs/by-name/fi/fire/package.nix
index 8891d587c8f7..2851f87519b6 100644
--- a/pkgs/by-name/fi/fire/package.nix
+++ b/pkgs/by-name/fi/fire/package.nix
@@ -27,6 +27,10 @@ let
   cpmSrc = fetchurl {
     url = "https://github.com/cpm-cmake/CPM.cmake/releases/download/v${cpmDownloadVersion}/CPM.cmake";
     hash = "sha256-yM3DLAOBZTjOInge1ylk3IZLKjSjENO3EEgSpcotg10=";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "cpm-cmake/CPM.cmake@${cpmDownloadVersion}";
+    };
   };
   cpmSourceCache = runCommand "cpm-source-cache" { } ''
     mkdir -p $out/cpm
diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index 8937475e77cc..1296adb8ea4d 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -107,6 +107,10 @@ let
     src = fetchurl {
       url = "https://github.com/DonutWare/Fladder/releases/download/v${sourceBuild.version}/Fladder-macOS-${sourceBuild.version}.dmg";
       hash = "sha256-23+T6DOhSvq7cQMqBmTIMcVnEo1bYMaszEAndQZe/lE=";
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "DonutWare/Fladder@${sourceBuild.version}";
+      };
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/by-name/gi/gitnuro/package.nix b/pkgs/by-name/gi/gitnuro/package.nix
index 1a777e586905..cc08c6929571 100644
--- a/pkgs/by-name/gi/gitnuro/package.nix
+++ b/pkgs/by-name/gi/gitnuro/package.nix
@@ -14,18 +14,26 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.5.0";
 
   src = fetchurl (
-    if stdenv.hostPlatform.system == "x86_64-linux" then
-      {
-        url = "https://github.com/JetpackDuba/Gitnuro/releases/download/v${finalAttrs.version}/Gitnuro-linux-x86_64-${finalAttrs.version}.jar";
-        hash = "sha256-EoBjw98O5gO2wTO34KMiFeteryYapZC83MUfIqxtbmQ=";
-      }
-    else if stdenv.hostPlatform.system == "aarch64-linux" then
-      {
-        url = "https://github.com/JetpackDuba/Gitnuro/releases/download/v${finalAttrs.version}/Gitnuro-linux-arm_aarch64-${finalAttrs.version}.jar";
-        hash = "sha256-oAmCapu9xFS1LMasj21q39Q/4yjLh6MZx79tC8Yjlec=";
-      }
-    else
-      throw "Unsupported architecture: ${stdenv.hostPlatform.system}"
+    (
+      if stdenv.hostPlatform.system == "x86_64-linux" then
+        {
+          url = "https://github.com/JetpackDuba/Gitnuro/releases/download/v${finalAttrs.version}/Gitnuro-linux-x86_64-${finalAttrs.version}.jar";
+          hash = "sha256-EoBjw98O5gO2wTO34KMiFeteryYapZC83MUfIqxtbmQ=";
+        }
+      else if stdenv.hostPlatform.system == "aarch64-linux" then
+        {
+          url = "https://github.com/JetpackDuba/Gitnuro/releases/download/v${finalAttrs.version}/Gitnuro-linux-arm_aarch64-${finalAttrs.version}.jar";
+          hash = "sha256-oAmCapu9xFS1LMasj21q39Q/4yjLh6MZx79tC8Yjlec=";
+        }
+      else
+        throw "Unsupported architecture: ${stdenv.hostPlatform.system}"
+    )
+    // {
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "JetpackDuba/Gitnuro@${finalAttrs.version}";
+      };
+    }
   );
 
   icon = fetchurl {
diff --git a/pkgs/by-name/lo/logisim-evolution/package.nix b/pkgs/by-name/lo/logisim-evolution/package.nix
index 6d8e73e7d2c6..964e2b98b26d 100644
--- a/pkgs/by-name/lo/logisim-evolution/package.nix
+++ b/pkgs/by-name/lo/logisim-evolution/package.nix
@@ -14,6 +14,10 @@ let
   icon = fetchurl {
     url = "https://github.com/logisim-evolution/logisim-evolution/raw/9e0afa3cd6a8bfa75dab61830822cde83c70bb4b/artwork/logisim-evolution-icon.svg";
     hash = "sha256-DNRimhNFt6jLdjqv7o2cNz38K6XnevxD0rGymym3xBs=";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "logisim-evolution/logisim-evolution@v4.1.0";
+    };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -23,6 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchurl {
     url = "https://github.com/logisim-evolution/logisim-evolution/releases/download/v${finalAttrs.version}/logisim-evolution-${finalAttrs.version}-all.jar";
     hash = "sha256-/mOGoyF6WRvMMRpO2knh9Do4m0md09D29A80T8hfJXc=";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "logisim-evolution/logisim-evolution@v${finalAttrs.version}";
+    };
   };
   dontUnpack = true;
 
diff --git a/pkgs/by-name/ma/martin/package.nix b/pkgs/by-name/ma/martin/package.nix
index 1626ae989e7b..dfda7d8cc0a8 100644
--- a/pkgs/by-name/ma/martin/package.nix
+++ b/pkgs/by-name/ma/martin/package.nix
@@ -21,6 +21,10 @@ let
   mlnHeaders = fetchurl {
     url = "https://github.com/maplibre/maplibre-native/releases/download/${mlnRelease}/maplibre-native-headers.tar.gz";
     hash = "sha256-SqZaqePNbqBZoUgMJIsZf0zqKc8EAwInYNRciv/jX1A=";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "maplibre/maplibre-native@${mlnRelease}";
+    };
   };
   mlnLibrary = fetchurl (
     let
@@ -42,6 +46,10 @@ let
       postFetch = ''
         install -Dm644 $downloadedFile $out/libmbgl-core-amalgam.a
       '';
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "maplibre/maplibre-native@${mlnRelease}";
+      };
     }
   );
 in
diff --git a/pkgs/by-name/mo/moproxy/package.nix b/pkgs/by-name/mo/moproxy/package.nix
index 3ca59d44a6a1..3d998c64268e 100644
--- a/pkgs/by-name/mo/moproxy/package.nix
+++ b/pkgs/by-name/mo/moproxy/package.nix
@@ -23,6 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       webBundle = fetchurl {
         url = "https://github.com/sorz/moproxy-web/releases/download/v0.1.8/build.zip";
         hash = "sha256-bLC76LnTWR2/xnDcZtX/t0OUmP7vdI/o3TCRzG9eH/g=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "sorz/moproxy-web@v0.1.8";
+        };
       };
     in
     ''
diff --git a/pkgs/by-name/op/openloco/package.nix b/pkgs/by-name/op/openloco/package.nix
index 88776fb9ece5..f049c0867d87 100644
--- a/pkgs/by-name/op/openloco/package.nix
+++ b/pkgs/by-name/op/openloco/package.nix
@@ -24,6 +24,10 @@ let
   openloco-objects = fetchurl {
     url = "https://github.com/OpenLoco/OpenGraphics/releases/download/v0.1.8/objects.zip";
     sha256 = "sha256-ZYiR2UpGBAt79x39fwG7wd2mRwcSyz3AdIKTH+tQE8c=";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "OpenLoco/OpenGraphics@v0.1.8";
+    };
   };
 
 in
diff --git a/pkgs/by-name/pg/pgsql-tools/package.nix b/pkgs/by-name/pg/pgsql-tools/package.nix
index 629482dc9051..d0f769c55fe3 100644
--- a/pkgs/by-name/pg/pgsql-tools/package.nix
+++ b/pkgs/by-name/pg/pgsql-tools/package.nix
@@ -30,6 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
       };
     in
     sources.${stdenv.hostPlatform.system}
+    // {
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "microsoft/pgsql-tools@${finalAttrs.version}";
+      };
+    }
   );
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/pi/pinegrow/package.nix b/pkgs/by-name/pi/pinegrow/package.nix
index c62ede8a5590..ee4c5528c48b 100644
--- a/pkgs/by-name/pi/pinegrow/package.nix
+++ b/pkgs/by-name/pi/pinegrow/package.nix
@@ -31,6 +31,10 @@ let
           builtins.substring 0 4 (versions."7".version)
         }/PinegrowLinux64.${versions."7".version}.zip";
         hash = "sha256-tYQfPfzKRwClNwgSoJfMwG3LHhi3O/iFuuwIVHS8OXk=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "Pinegrow/PinegrowReleases@pg7.8";
+        };
       };
     };
   };
diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
index 52f89e8b90b6..6b4f7619e440 100644
--- a/pkgs/by-name/sh/sherpa-onnx/package.nix
+++ b/pkgs/by-name/sh/sherpa-onnx/package.nix
@@ -33,6 +33,10 @@ let
       src = fetchurl {
         url = "https://github.com/csukuangfj/espeak-ng/archive/f6fed6c58b5e0998b8e68c6610125e2d07d595a7.zip";
         hash = "sha256-cMv0BQ56AUquGRQLBeVySdpHIPVhKEWfvjqTvq+XGuY=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "csukuangfj/espeak-ng@f6fed6c";
+        };
       };
     }
     {
@@ -40,6 +44,10 @@ let
       src = fetchurl {
         url = "https://github.com/csukuangfj/kaldi-native-fbank/archive/refs/tags/v1.22.3.tar.gz";
         hash = "sha256-kXbMZvx84e34XPNVsG4yDFfbYpffdCd/V1GDRoiTz2E=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "csukuangfj/kaldi-native-fbank@v1.22.3";
+        };
       };
     }
     {
@@ -47,6 +55,10 @@ let
       src = fetchurl {
         url = "https://github.com/pkufool/simple-sentencepiece/archive/refs/tags/v0.7.tar.gz";
         hash = "sha256-F0ioIgYKNbqp9mCfhO/I61TcDnS57OPYI2e3EZ/cda8=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "pkufool/simple-sentencepiece@v0.7";
+        };
       };
     }
     {
@@ -54,6 +66,10 @@ let
       src = fetchurl {
         url = "https://github.com/k2-fsa/kaldifst/archive/refs/tags/v1.8.0.tar.gz";
         hash = "sha256-PyR7flokCQcSAvXivGIABg9mcowKNEPAOSOtJyPgQLM=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "k2-fsa/kaldifst@v1.8.0";
+        };
       };
     }
     {
@@ -61,6 +77,10 @@ let
       src = fetchurl {
         url = "https://github.com/k2-fsa/kaldi-decoder/archive/refs/tags/v0.3.0.tar.gz";
         hash = "sha256-ufNM+0/TsTRBAO6tee9NN6oVliJ0ueMFbeNFAh92obA=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "k2-fsa/kaldi-decoder@v0.3.0";
+        };
       };
     }
     {
@@ -68,6 +88,10 @@ let
       src = fetchurl {
         url = "https://github.com/likle/cargs/archive/refs/tags/v1.0.3.tar.gz";
         hash = "sha256-3bolvTXpxsdbxwbBJgAbjOjghNQO83BQ5qppY+g264s=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "likle/cargs@v1.0.3";
+        };
       };
     }
     {
@@ -75,6 +99,10 @@ let
       src = fetchurl {
         url = "https://github.com/csukuangfj/piper-phonemize/archive/78a788e0b719013401572d70fef372e77bff8e43.zip";
         hash = "sha256-iWQaRkiaSJh1RkPOV72pybVLTKRkhf3AK/DchLhmZF0=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "csukuangfj/piper-phonemize@78a788e";
+        };
       };
     }
     {
@@ -82,6 +110,10 @@ let
       src = fetchurl {
         url = "https://github.com/csukuangfj/openfst/archive/refs/tags/v1.8.5-2026-04-11.tar.gz";
         hash = "sha256-V/vEuVCugbGg4eKYrxVlLalopnI6WSt4dOm0AnqApbQ=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "csukuangfj/openfst@v1.8.5-2026-04-11";
+        };
       };
     }
     {
@@ -89,6 +121,10 @@ let
       src = fetchurl {
         url = "https://github.com/csukuangfj/hclust-cpp/archive/refs/tags/2026-02-25.tar.gz";
         hash = "sha256-jxTgJMcJ1zr7QK5pyyLeS3Pbpny85A8uUYgT2oE5q1Y=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "csukuangfj/hclust-cpp@2026-02-25";
+        };
       };
     }
   ]
@@ -98,6 +134,10 @@ let
       src = fetchurl {
         url = "https://github.com/chriskohlhoff/asio/archive/refs/tags/asio-1-24-0.tar.gz";
         hash = "sha256-y8qroPZnInh7Gnwzr+G++zoBK1rzrX2n/w9rjJt6ils=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "chriskohlhoff/asio@asio-1-24-0";
+        };
       };
     }
     {
@@ -105,6 +145,10 @@ let
       src = fetchurl {
         url = "https://github.com/zaphoyd/websocketpp/archive/b9aeec6eaf3d5610503439b4fae3581d9aff08e8.zip";
         hash = "sha256-E4UTXt6Bkaf7757ICZ48Wmc9SN8MFDlYIWzRaQVn9YM=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "zaphoyd/websocketpp@b9aeec6";
+        };
       };
     }
   ];
diff --git a/pkgs/by-name/te/techmino/package.nix b/pkgs/by-name/te/techmino/package.nix
index a64d29bdcca7..5734e35df320 100644
--- a/pkgs/by-name/te/techmino/package.nix
+++ b/pkgs/by-name/te/techmino/package.nix
@@ -24,6 +24,10 @@ let
       name = "techmino.png";
       url = "https://github.com/26F-Studio/Techmino/assets/9590981/95981af1-f39a-47d9-bd99-a78ab767c08f";
       hash = "sha256-+j+8m2vwaWgHYSFL6urvTcB0vA+PCZ+FYJ22CNXfcSc=";
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "26F-Studio/Techmino@v0.17.21";
+      };
     };
     comment = description;
     desktopName = "Techmino";
@@ -39,6 +43,10 @@ stdenv.mkDerivation rec {
   src = fetchurl {
     url = "https://github.com/26F-Studio/Techmino/releases/download/v${version}/Techmino_Bare.love";
     hash = "sha256-8gMIyNP1FS52LnbpQ+G9XNtK3rQruzkMDRz7Gk9LZcQ=";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "26F-Studio/Techmino@v${version}";
+    };
   };
 
   nativeBuildInputs = [ makeWrapper ];
