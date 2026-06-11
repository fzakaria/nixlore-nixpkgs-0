From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stdenv: add purl matches to drv.meta for boot-chain packages
Date: Thu, 11 Jun 2026 17:15:24 +0000
Message-ID: <530795.patch.cadf5784253a@nixpkgs.nixlore.dev>
In-Reply-To: <530795@nixpkgs.nixlore.dev>
References: <530795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530795/commits/cadf5784253ab0272f229826b4575b05a14f8e34
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 4.5 (claude-sonnet-4-5)
---
 pkgs/by-name/bi/binaryninja-free/package.nix  |  4 +++
 pkgs/by-name/bi/bisq2/package.nix             |  4 +++
 pkgs/by-name/bl/bloop/package.nix             |  8 ++---
 pkgs/by-name/bs/bsh/package.nix               |  4 +++
 pkgs/by-name/bu/buck2/package.nix             |  8 ++---
 pkgs/by-name/bu/bun/package.nix               | 16 ++++++---
 pkgs/by-name/db/dbgate/package.nix            |  8 ++---
 pkgs/by-name/de/deezer-desktop/package.nix    |  6 +++-
 pkgs/by-name/el/electron-mail/package.nix     |  6 +++-
 pkgs/by-name/fo/fortify-headers/package.nix   |  4 +++
 pkgs/by-name/fr/frigate/package.nix           | 34 ++++++++++++++++---
 pkgs/by-name/gh/ghostscript/package.nix       |  4 +++
 .../by-name/go/google-java-format/package.nix |  2 +-
 pkgs/by-name/ho/hoppscotch/package.nix        |  8 ++---
 pkgs/by-name/ic/icestudio/package.nix         |  8 ++---
 pkgs/by-name/in/insomnia/package.nix          |  8 ++---
 pkgs/by-name/jq/jq/package.nix                |  8 ++---
 pkgs/by-name/li/libertinus/package.nix        |  2 +-
 pkgs/by-name/md/mdk-sdk/package.nix           | 12 ++++---
 pkgs/by-name/ms/msbuild/package.nix           |  4 +++
 pkgs/by-name/ng/nghttp2/package.nix           |  4 +++
 pkgs/by-name/ob/obsidian/package.nix          | 16 ++++++---
 pkgs/by-name/on/oniguruma/package.nix         |  4 +++
 pkgs/by-name/os/osu-lazer-bin/package.nix     |  8 ++---
 pkgs/by-name/pa/paperlib/package.nix          |  8 ++---
 pkgs/by-name/pl/plezy/package.nix             |  4 +++
 pkgs/by-name/po/powershell/package.nix        | 16 ++++++---
 pkgs/by-name/qu/quarto/package.nix            | 16 ++++++---
 pkgs/by-name/qu/quba/package.nix              | 12 ++++---
 pkgs/by-name/qu/quiet/package.nix             | 12 ++++---
 pkgs/by-name/sc/scala-cli/package.nix         |  8 ++---
 pkgs/by-name/sp/sparrow/package.nix           | 10 +++++-
 pkgs/by-name/sp/speakeasy-cli/package.nix     | 16 ++++++---
 pkgs/by-name/st/starc/package.nix             |  2 +-
 pkgs/by-name/un/unciv/package.nix             |  4 +++
 pkgs/by-name/un/unison-ucm/package.nix        | 16 ++++++---
 36 files changed, 227 insertions(+), 87 deletions(-)

diff --git a/pkgs/by-name/bi/binaryninja-free/package.nix b/pkgs/by-name/bi/binaryninja-free/package.nix
index a1cedae0593e..f547b3f84d3a 100644
--- a/pkgs/by-name/bi/binaryninja-free/package.nix
+++ b/pkgs/by-name/bi/binaryninja-free/package.nix
@@ -97,6 +97,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    identifiers.purlParts = {
+      type = "github";
+      spec = "Vector35/binaryninja-api@${finalAttrs.version}";
+    };
     changelog = "https://binary.ninja/changelog/#${
       lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version
     }";
diff --git a/pkgs/by-name/bi/bisq2/package.nix b/pkgs/by-name/bi/bisq2/package.nix
index 611025f883e5..abe1c26ce1ed 100644
--- a/pkgs/by-name/bi/bisq2/package.nix
+++ b/pkgs/by-name/bi/bisq2/package.nix
@@ -115,6 +115,10 @@ stdenv.mkDerivation (finalAttrs: {
   signature = fetchurl {
     url = "https://github.com/bisq-network/bisq2/releases/download/v${version}/Bisq-${version}.deb.asc";
     hash = "sha256-8FQ/HVWYENCbqtG4MD40QF6eQp3iUyqPNfZkRMAUc2A=";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "bisq-network/bisq2@${version}";
+    };
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/bl/bloop/package.nix b/pkgs/by-name/bl/bloop/package.nix
index 2554025ab929..e7bb77559744 100644
--- a/pkgs/by-name/bl/bloop/package.nix
+++ b/pkgs/by-name/bl/bloop/package.nix
@@ -30,6 +30,10 @@ let
     fetchurl {
       url = "https://github.com/${repo}/releases/download/v${version}/${asset}";
       inherit hash;
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "${repo}@${version}";
+      };
     };
 
   bloop-binary = fetchAsset (
@@ -114,10 +118,6 @@ stdenv.mkDerivation (finalAttrs: {
 
           touch $out
         '';
-    meta.identifiers.purlParts = {
-      type = "github";
-      spec = "scalacenter/bloop@${version}";
-    };
   };
 
   meta = {
diff --git a/pkgs/by-name/bs/bsh/package.nix b/pkgs/by-name/bs/bsh/package.nix
index 8ea7c2037e18..8c71fd7974ad 100644
--- a/pkgs/by-name/bs/bsh/package.nix
+++ b/pkgs/by-name/bs/bsh/package.nix
@@ -11,5 +11,9 @@ fetchurl (finalAttrs: {
   hash = "sha256-cRksu+Seeiac/LoF3Fy5WcM7myba/NYmbKMoi0YfhqM=";
   meta = {
     license = lib.licenses.asl20;
+    identifiers.purlParts = {
+      type = "github";
+      spec = "beanshell/beanshell@${finalAttrs.version}";
+    };
   };
 })
diff --git a/pkgs/by-name/bu/buck2/package.nix b/pkgs/by-name/bu/buck2/package.nix
index 3a0cc24dc473..d97c0252e2e4 100644
--- a/pkgs/by-name/bu/buck2/package.nix
+++ b/pkgs/by-name/bu/buck2/package.nix
@@ -71,6 +71,10 @@ stdenv.mkDerivation (finalAttrs: {
     fetchurl {
       url = "https://github.com/facebook/buck2/releases/download/${finalAttrs.version}/${binary}-${platform-suffix}.zst";
       hash = archHashes.${binary};
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "facebook/buck2@${finalAttrs.version}";
+      };
     }
   ) binaries;
 
@@ -130,10 +134,6 @@ stdenv.mkDerivation (finalAttrs: {
     };
 
     updateScript = ./update.nu;
-      meta.identifiers.purlParts = {
-        type = "github";
-        spec = "facebook/buck2@${finalAttrs.version}";
-      };
   };
 
   meta = {
diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index cc44acc9b874..0070ec154bcf 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -70,14 +70,26 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       "aarch64-darwin" = fetchurl {
         url = "https://github.com/oven-sh/bun/releases/download/bun-v${finalAttrs.version}/bun-darwin-aarch64.zip";
         hash = "sha256-kJh6OhbX21VtiGrD1VHnttPt8KHPQ6yu1iLoZ2vh0S8=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "oven-sh/bun@${finalAttrs.version}";
+        };
       };
       "aarch64-linux" = fetchurl {
         url = "https://github.com/oven-sh/bun/releases/download/bun-v${finalAttrs.version}/bun-linux-aarch64.zip";
         hash = "sha256-VDKLvC2cjgyfiSxUTWbFeoO4QTnjSQnl7oF1jxrI/ac=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "oven-sh/bun@${finalAttrs.version}";
+        };
       };
       "x86_64-linux" = fetchurl {
         url = "https://github.com/oven-sh/bun/releases/download/bun-v${finalAttrs.version}/bun-linux-x64-baseline.zip";
         hash = "sha256-xngEDxT+BEDrg503y9DOTAUaMtpygGrJfeamqra/co8=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "oven-sh/bun@${finalAttrs.version}";
+        };
       };
     };
     updateScript = writeShellScript "update-bun" ''
@@ -98,10 +110,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         update-source-version "bun" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
       done
     '';
-        meta.identifiers.purlParts = {
-          type = "github";
-          spec = "oven-sh/bun@${finalAttrs.version}";
-        };
   };
   meta = {
     homepage = "https://bun.sh";
diff --git a/pkgs/by-name/db/dbgate/package.nix b/pkgs/by-name/db/dbgate/package.nix
index 7918ef57d9ed..c7f8ad910dd3 100644
--- a/pkgs/by-name/db/dbgate/package.nix
+++ b/pkgs/by-name/db/dbgate/package.nix
@@ -16,6 +16,10 @@ let
           url = "https://github.com/dbgate/dbgate/releases/download/v${version}/dbgate-${version}-linux_arm64.AppImage";
           hash = "sha256-9X8AyFcKy94blybAEU/H83Ku5oFQU4piVtCTNn4mobE=";
         };
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "dbgate/dbgate@${version}";
+        };
         x86_64-linux = {
           url = "https://github.com/dbgate/dbgate/releases/download/v${version}/dbgate-${version}-linux_x86_64.AppImage";
           hash = "sha256-v3HPdY5so4IYY8tfk5mqjKOglCvcKk7uKYHV51DoiLM=";
@@ -24,10 +28,6 @@ let
           url = "https://github.com/dbgate/dbgate/releases/download/v${version}/dbgate-${version}-mac_universal.dmg";
           hash = "sha256-GPdDglP2DVGCdchvj1Q5oLU3+DSzTccUbH5LmHGRj/M=";
         };
-        meta.identifiers.purlParts = {
-          type = "github";
-          spec = "dbgate/dbgate@${version}";
-        };
       }
       .${stdenv.hostPlatform.system} or (throw "dbgate: ${stdenv.hostPlatform.system} is unsupported.");
 
diff --git a/pkgs/by-name/de/deezer-desktop/package.nix b/pkgs/by-name/de/deezer-desktop/package.nix
index 61efe093fdc1..ac2a7b63d7e5 100644
--- a/pkgs/by-name/de/deezer-desktop/package.nix
+++ b/pkgs/by-name/de/deezer-desktop/package.nix
@@ -13,15 +13,19 @@ let
     x86_64-linux = fetchurl {
       url = "https://github.com/aunetx/deezer-linux/releases/download/v${version}/deezer-desktop-${version}-x64.tar.xz";
       hash = "sha256-DZ5BjNJYS0Ke7Cgc0xCjojbUWpMfOR5lKOMyN4gOhIA=";
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "aunetx/deezer-linux@${version}";
+      };
     };
     aarch64-linux = fetchurl {
       url = "https://github.com/aunetx/deezer-linux/releases/download/v${version}/deezer-desktop-${version}-arm64.tar.xz";
       hash = "sha256-oKDwECjatV/dT/cnGN6Sk6RTIVDiKI8R0AAYmRvVlmo=";
-    };
       meta.identifiers.purlParts = {
         type = "github";
         spec = "aunetx/deezer-linux@${version}";
       };
+    };
   };
 
   src = srcs.${stdenv.hostPlatform.system} or (throw "${stdenv.hostPlatform.system} not supported");
diff --git a/pkgs/by-name/el/electron-mail/package.nix b/pkgs/by-name/el/electron-mail/package.nix
index 31203039f809..dd42ef0b95f8 100644
--- a/pkgs/by-name/el/electron-mail/package.nix
+++ b/pkgs/by-name/el/electron-mail/package.nix
@@ -15,15 +15,19 @@ let
     x86_64-linux = fetchurl {
       url = "https://github.com/vladimiry/ElectronMail/releases/download/v${version}/electron-mail-${version}-linux-x86_64.AppImage";
       hash = "sha256-dzWp1HsFHGurzxqzLcNsUvcSEFcuushcwtUL+ogOoAg=";
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "vladimiry/ElectronMail@${version}";
+      };
     };
     aarch64-darwin = fetchurl {
       url = "https://github.com/vladimiry/ElectronMail/releases/download/v${version}/electron-mail-${version}-mac-arm64.dmg";
       hash = "sha256-eGOpOBZ/6CSBaFFXxD0tYdhWPCTwR9n+/stsEH7vR2U=";
-    };
       meta.identifiers.purlParts = {
         type = "github";
         spec = "vladimiry/ElectronMail@${version}";
       };
+    };
   };
 
   src = sources.${stdenvNoCC.hostPlatform.system};
diff --git a/pkgs/by-name/fo/fortify-headers/package.nix b/pkgs/by-name/fo/fortify-headers/package.nix
index 76def34c3f34..f5600e8ef973 100644
--- a/pkgs/by-name/fo/fortify-headers/package.nix
+++ b/pkgs/by-name/fo/fortify-headers/package.nix
@@ -41,6 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
+    identifiers.purlParts = {
+      type = "github";
+      spec = "jvoisin/fortify-headers@${finalAttrs.version}";
+    };
     description = "Standalone header-based fortify-source implementation";
     homepage = "https://git.2f30.org/fortify-headers";
     license = lib.licenses.bsd0;
diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 28bb8f086176..9ae5f0ea1285 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -2,6 +2,7 @@
   addDriverRunpath,
   callPackage,
   fetchFromGitHub,
+  fetchurl,
   rustPlatform,
   ffmpeg-headless,
   frigate,
@@ -60,6 +61,35 @@ let
   );
 
   inherit (python3Packages) python;
+
+  # Tensorflow Lite models
+  # https://github.com/blakeblackshear/frigate/blob/v0.15.0/docker/main/Dockerfile#L115-L117
+  tflite_cpu_model = fetchurl {
+    url = "https://github.com/google-coral/test_data/raw/release-frogfish/ssdlite_mobiledet_coco_qat_postprocess.tflite";
+    hash = "sha256-kLszpjTgQZFMwYGapd+ZgY5sOWxNLblSwP16nP/Eck8=";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "google-coral/test_data@release-frogfish";
+    };
+  };
+  tflite_edgetpu_model = fetchurl {
+    url = "https://github.com/google-coral/test_data/raw/release-frogfish/ssdlite_mobiledet_coco_qat_postprocess_edgetpu.tflite";
+    hash = "sha256-Siviu7YU5XbVbcuRT6UnUr8PE0EVEnENNV2X+qGzVkE=";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "google-coral/test_data@release-frogfish";
+    };
+  };
+
+  # TODO: OpenVino model
+  coco_91cl_bkgr = fetchurl {
+    url = "https://github.com/openvinotoolkit/open_model_zoo/raw/master/data/dataset_classes/coco_91cl_bkgr.txt";
+    hash = "sha256-5Cj2vEiWR8Z9d2xBmVoLZuNRv4UOuxHSGZQWTJorXUQ=";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "openvinotoolkit/open_model_zoo@master";
+    };
+  };
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "frigate";
@@ -72,10 +102,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     repo = "frigate";
     tag = "v${finalAttrs.version}";
     hash = "sha256-2FJG7tEZCuCQ6VJga9BMiuLTeswmlG8oN1MO6t0eroM=";
-    meta.identifiers.purlParts = {
-+      type = "github";
-+      spec = "google-coral/test_data@release-frogfish";
-+    };
   };
 
   patches = [
diff --git a/pkgs/by-name/gh/ghostscript/package.nix b/pkgs/by-name/gh/ghostscript/package.nix
index f879a04b18ef..d7ba93950314 100644
--- a/pkgs/by-name/gh/ghostscript/package.nix
+++ b/pkgs/by-name/gh/ghostscript/package.nix
@@ -74,6 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
       lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
     }/ghostscript-${finalAttrs.version}.tar.xz";
     hash = "sha256-wgSSvI67lsh/ouUqCSbhzajN6V1mFF4BiscT/tXaOM8=";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "ArtifexSoftware/ghostpdl-downloads@${finalAttrs.version}";
+    };
   };
 
   patches = [
diff --git a/pkgs/by-name/go/google-java-format/package.nix b/pkgs/by-name/go/google-java-format/package.nix
index 88ed9b3d1951..0383f820e570 100644
--- a/pkgs/by-name/go/google-java-format/package.nix
+++ b/pkgs/by-name/go/google-java-format/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://github.com/google/google-java-format/releases/download/v${finalAttrs.version}/google-java-format-${finalAttrs.version}-all-deps.jar";
     meta.identifiers.purlParts = {
       type = "github";
-      spec = "google/google-java-format@${version}";
+      spec = "google/google-java-format@${finalAttrs.version}";
     };
   };
 
diff --git a/pkgs/by-name/ho/hoppscotch/package.nix b/pkgs/by-name/ho/hoppscotch/package.nix
index bebe0b92549a..a7bcf89e1c07 100644
--- a/pkgs/by-name/ho/hoppscotch/package.nix
+++ b/pkgs/by-name/ho/hoppscotch/package.nix
@@ -17,14 +17,14 @@ let
           url = "https://github.com/hoppscotch/releases/releases/download/v${version}/Hoppscotch_mac_aarch64.dmg";
           hash = "sha256-8wc2SkHlvss9k+agB/JKfF/tAHPxLVab6meIXslEeqs=";
         };
-        x86_64-linux = {
-          url = "https://github.com/hoppscotch/releases/releases/download/v${version}/Hoppscotch_linux_x64.AppImage";
-          hash = "sha256-pBt5S+8VdqipmRwOGQurHpZg5uHv0MJh0GbuzBFDTjg=";
-        };
         meta.identifiers.purlParts = {
           type = "github";
           spec = "hoppscotch/releases@${version}";
         };
+        x86_64-linux = {
+          url = "https://github.com/hoppscotch/releases/releases/download/v${version}/Hoppscotch_linux_x64.AppImage";
+          hash = "sha256-pBt5S+8VdqipmRwOGQurHpZg5uHv0MJh0GbuzBFDTjg=";
+        };
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
index c01699ef9a2f..f0fd06616907 100644
--- a/pkgs/by-name/ic/icestudio/package.nix
+++ b/pkgs/by-name/ic/icestudio/package.nix
@@ -21,10 +21,6 @@ buildNpmPackage (finalAttrs: {
     repo = "icestudio";
     rev = "989c552b687993f54a5928f693e3502de02e29f8";
     hash = "sha256-GTsLt3IgqXCkGJZGmvWslHL8gqm/0tnRJWlceV64asA=";
-    meta.identifiers.purlParts = {
-      type = "github";
-      spec = "FPGAwars/collection-default@${version}";
-    };
   };
 
   npmDepsHash = "sha256-4B5dpU7LV/2ga7gbu/TdwOYZL/HDm4fi9TXNcZEyeOI=";
@@ -103,6 +99,10 @@ buildNpmPackage (finalAttrs: {
     collection = fetchurl {
       url = "https://github.com/FPGAwars/collection-default/archive/v0.4.1.zip";
       hash = "sha256-F2cAqkTPC7xfGnPQiS8lTrD4y34EkHFUEDPVaYzVVg8=";
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "FPGAwars/collection-default@0.4.1";
+      };
     };
 
     app = buildNpmPackage {
diff --git a/pkgs/by-name/in/insomnia/package.nix b/pkgs/by-name/in/insomnia/package.nix
index b3b2de33012f..3d967373db62 100644
--- a/pkgs/by-name/in/insomnia/package.nix
+++ b/pkgs/by-name/in/insomnia/package.nix
@@ -16,14 +16,14 @@ let
           url = "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.dmg";
           hash = "sha256-sPl7KXC8Z13LFZvxuKg02iDbtrCxn//Yrr8AOOf3VD4=";
         };
-        x86_64-linux = {
-          url = "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.AppImage";
-          hash = "sha256-PlcKBQnkmgU/SsLRKX7ohrGHm7B4hK9FMkplwlbFolI=";
-        };
         meta.identifiers.purlParts = {
           type = "github";
           spec = "Kong/insomnia@${version}";
         };
+        x86_64-linux = {
+          url = "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.AppImage";
+          hash = "sha256-PlcKBQnkmgU/SsLRKX7ohrGHm7B4hK9FMkplwlbFolI=";
+        };
       }
       .${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
 
diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
index fdd171b08316..1207f497e275 100644
--- a/pkgs/by-name/jq/jq/package.nix
+++ b/pkgs/by-name/jq/jq/package.nix
@@ -119,6 +119,10 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    identifiers.purlParts = {
+      type = "github";
+      spec = "jqlang/jq@jq-${finalAttrs.version}";
+    };
     changelog = "https://github.com/jqlang/jq/releases/tag/jq-${finalAttrs.version}";
     description = "Lightweight and flexible command-line JSON processor";
     homepage = "https://jqlang.github.io/jq/";
@@ -132,9 +136,5 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.unix;
     mainProgram = "jq";
-    identifiers.purlParts = {
-      type = "github";
-      spec = "jqlang/jq@jq-${finalAttrs.version}";
-    };
   };
 })
diff --git a/pkgs/by-name/li/libertinus/package.nix b/pkgs/by-name/li/libertinus/package.nix
index b2755066ac1a..d0c7ce728bf6 100644
--- a/pkgs/by-name/li/libertinus/package.nix
+++ b/pkgs/by-name/li/libertinus/package.nix
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-JQZ3ySnTd1owkTZDWUN5ryZKwu8oAQNaody+MLm+I6Y=";
     meta.identifiers.purlParts = {
       type = "github";
-      spec = "alerque/libertinus@${version}";
+      spec = "alerque/libertinus@${finalAttrs.version}";
     };
   };
 
diff --git a/pkgs/by-name/md/mdk-sdk/package.nix b/pkgs/by-name/md/mdk-sdk/package.nix
index ece861801912..755452f5484f 100644
--- a/pkgs/by-name/md/mdk-sdk/package.nix
+++ b/pkgs/by-name/md/mdk-sdk/package.nix
@@ -37,10 +37,6 @@ let
   linux = {
     url = "https://github.com/wang-bin/mdk-sdk/releases/download/v${version}/mdk-sdk-linux.tar.xz";
     hash = "sha256-bBneSsNHfMH2MoDddT1cOtnyWjRNYHo0UTqnjrLpk4Q=";
-    meta.identifiers.purlParts = {
-      type = "github";
-      spec = "wang-bin/mdk-sdk@${version}";
-    };
   };
 
   darwin = {
@@ -61,7 +57,13 @@ stdenv.mkDerivation {
   pname = "mdk-sdk";
   inherit version;
 
-  src = fetchurl { inherit (source) url hash; };
+  src = fetchurl {
+    inherit (source) url hash;
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "wang-bin/mdk-sdk@${version}";
+    };
+  };
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
 
diff --git a/pkgs/by-name/ms/msbuild/package.nix b/pkgs/by-name/ms/msbuild/package.nix
index ce9f87d20088..91e18cdb6293 100644
--- a/pkgs/by-name/ms/msbuild/package.nix
+++ b/pkgs/by-name/ms/msbuild/package.nix
@@ -151,6 +151,10 @@ mkPackage rec {
   '';
 
   meta = {
+    identifiers.purlParts = {
+      type = "github";
+      spec = "mono/msbuild@${version}";
+    };
     description = "Mono version of Microsoft Build Engine, the build platform for .NET, and Visual Studio";
     mainProgram = "msbuild";
     homepage = "https://github.com/mono/msbuild";
diff --git a/pkgs/by-name/ng/nghttp2/package.nix b/pkgs/by-name/ng/nghttp2/package.nix
index 68a42a1826af..ad0b363c1e02 100644
--- a/pkgs/by-name/ng/nghttp2/package.nix
+++ b/pkgs/by-name/ng/nghttp2/package.nix
@@ -121,6 +121,10 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
+    identifiers.purlParts = {
+      type = "github";
+      spec = "nghttp2/nghttp2@${finalAttrs.version}";
+    };
     description = "HTTP/2 C library and tools";
     longDescription = ''
       nghttp2 is an implementation of the HyperText Transfer Protocol version 2 in C.
diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index 6a487ef25c26..2fd20038d184 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -35,26 +35,34 @@ let
       "aarch64-linux"
       "aarch64-darwin"
     ];
-      meta.identifiers.purlParts = {
-        type = "github";
-        spec = "obsidianmd/obsidian-releases@${version}";
-      };
   };
 
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/obsidian-${version}.tar.gz";
       hash = "sha256-08vjdcv6QCTbGRC5gZFkn0E0xcSK7l5gtudxOYfc2yg=";
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "obsidianmd/obsidian-releases@${version}";
+      };
     };
 
     aarch64-linux = fetchurl {
       url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/obsidian-${version}-arm64.tar.gz";
       hash = "sha256-mKrDTR8TKjXPUG/D+hltWV3N7v3r1EsMxfqqehohDeI=";
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "obsidianmd/obsidian-releases@${version}";
+      };
     };
 
     aarch64-darwin = fetchurl {
       url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/Obsidian-${version}.dmg";
       hash = "sha256-BdqlT14aRFj3XaKfj6qhfo43rhaZhDJTf2dMYm25m84=";
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "obsidianmd/obsidian-releases@${version}";
+      };
     };
   };
 
diff --git a/pkgs/by-name/on/oniguruma/package.nix b/pkgs/by-name/on/oniguruma/package.nix
index 86d225cfdf76..87c6f1c9eb6b 100644
--- a/pkgs/by-name/on/oniguruma/package.nix
+++ b/pkgs/by-name/on/oniguruma/package.nix
@@ -31,6 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
+    identifiers.purlParts = {
+      type = "github";
+      spec = "kkos/oniguruma@${finalAttrs.version}";
+    };
     homepage = "https://github.com/kkos/oniguruma";
     description = "Regular expressions library";
     mainProgram = "onig-config";
diff --git a/pkgs/by-name/os/osu-lazer-bin/package.nix b/pkgs/by-name/os/osu-lazer-bin/package.nix
index c8a7c56194dd..d7572353b3f2 100644
--- a/pkgs/by-name/os/osu-lazer-bin/package.nix
+++ b/pkgs/by-name/os/osu-lazer-bin/package.nix
@@ -22,6 +22,10 @@ let
       x86_64-linux = fetchurl {
         url = "https://github.com/ppy/osu/releases/download/${version}-lazer/osu.AppImage";
         hash = "sha256-3O2UY7UBAJyV2+2JGr0vCswu+4TuQzb1scw7fASl/H0=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "ppy/osu@${version}";
+        };
       };
     }
     .${stdenvNoCC.system} or (throw "osu-lazer-bin: ${stdenvNoCC.system} is unsupported.");
@@ -46,10 +50,6 @@ let
       "aarch64-darwin"
       "x86_64-linux"
     ];
-        meta.identifiers.purlParts = {
-          type = "github";
-          spec = "ppy/osu@${version}";
-        };
   };
 
   passthru.updateScript = ./update.sh;
diff --git a/pkgs/by-name/pa/paperlib/package.nix b/pkgs/by-name/pa/paperlib/package.nix
index 65bba582a2dd..8f356a7072bb 100644
--- a/pkgs/by-name/pa/paperlib/package.nix
+++ b/pkgs/by-name/pa/paperlib/package.nix
@@ -16,14 +16,14 @@ let
           url = "https://github.com/Future-Scholars/paperlib/releases/download/release-electron-${version}/Paperlib_${version}_arm.dmg";
           hash = "sha256-KNMPUeCNtODHzMJhCwI4SJPRfa87RmAe6CRRazgRZCQ=";
         };
-        x86_64-linux = {
-          url = "https://github.com/Future-Scholars/paperlib/releases/download/release-electron-${version}/Paperlib_${version}.AppImage";
-          hash = "sha256-uBYhiUL4YWwnLLPvXMoXjlQqlqFep/OpwwnmPx7s5dY=";
-        };
         meta.identifiers.purlParts = {
           type = "github";
           spec = "Future-Scholars/paperlib@${version}";
         };
+        x86_64-linux = {
+          url = "https://github.com/Future-Scholars/paperlib/releases/download/release-electron-${version}/Paperlib_${version}.AppImage";
+          hash = "sha256-uBYhiUL4YWwnLLPvXMoXjlQqlqFep/OpwwnmPx7s5dY=";
+        };
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
index afdf0d0aaf9b..635bab2d91f4 100644
--- a/pkgs/by-name/pl/plezy/package.nix
+++ b/pkgs/by-name/pl/plezy/package.nix
@@ -146,6 +146,10 @@ let
     src = fetchurl {
       url = "https://github.com/edde746/plezy/releases/download/${version}/plezy-macos.dmg";
       hash = "sha256-4YAoKfRybEjjj4vW53tUTq3r4XOI9y0M3T409/8tcg8=";
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "edde746/plezy@${version}";
+      };
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/by-name/po/powershell/package.nix b/pkgs/by-name/po/powershell/package.nix
index 66c10718aa27..30b0edf24257 100644
--- a/pkgs/by-name/po/powershell/package.nix
+++ b/pkgs/by-name/po/powershell/package.nix
@@ -97,14 +97,26 @@ stdenv.mkDerivation rec {
       aarch64-darwin = fetchurl {
         url = "https://github.com/PowerShell/PowerShell/releases/download/v${version}/powershell-${version}-osx-arm64.tar.gz";
         hash = "sha256-bfgz0JTrrBwadDQNezQ39Kr14DzmQEhKHENZ886LPbE=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "PowerShell/PowerShell@${version}";
+        };
       };
       aarch64-linux = fetchurl {
         url = "https://github.com/PowerShell/PowerShell/releases/download/v${version}/powershell-${version}-linux-arm64.tar.gz";
         hash = "sha256-kkgp5UyYNkj28UGaLcf5QzyGGy+1vVdzb/CWwk8TNyk=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "PowerShell/PowerShell@${version}";
+        };
       };
       x86_64-linux = fetchurl {
         url = "https://github.com/PowerShell/PowerShell/releases/download/v${version}/powershell-${version}-linux-x64.tar.gz";
         hash = "sha256-3bxKLRE7vUbSg8/ty80RenDK79dnP0HytOAAC63xA7w=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "PowerShell/PowerShell@${version}";
+        };
       };
     };
     tests.version = testers.testVersion {
@@ -132,10 +144,6 @@ stdenv.mkDerivation rec {
         update-source-version "powershell" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
       done
     '';
-        meta.identifiers.purlParts = {
-          type = "github";
-          spec = "PowerShell/PowerShell@${version}";
-        };
   };
 
   meta = {
diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
index 0d4d25f77756..1ce783051f74 100644
--- a/pkgs/by-name/qu/quarto/package.nix
+++ b/pkgs/by-name/qu/quarto/package.nix
@@ -33,10 +33,6 @@ let
       rPackages.rmarkdown
     ]
     ++ extraRPackages;
-    meta.identifiers.purlParts = {
-      type = "github";
-      spec = "quarto-dev/quarto-cli@${finalAttrs.version}";
-    };
   };
 
   pythonWithPackages = python3.withPackages (
@@ -166,15 +162,27 @@ stdenv.mkDerivation (finalAttrs: {
       x86_64-linux = fetchurl {
         url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-linux-amd64.tar.gz";
         hash = "sha256-r60HG1vSLALy0wBpV0MYnTZQ4FN6Uwc+ZUtjDP8rDHM=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "quarto-dev/quarto-cli@${finalAttrs.version}";
+        };
       };
       aarch64-linux = fetchurl {
         url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-linux-arm64.tar.gz";
         hash = "sha256-9qB99o4lMwtd809l099mvKYFrM47gwxZOljpGITUz2w=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "quarto-dev/quarto-cli@${finalAttrs.version}";
+        };
       };
       # the macOS asset is a universal binary carrying both architectures
       aarch64-darwin = fetchurl {
         url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-macos.tar.gz";
         hash = "sha256-3danGp4ESKsV+2VbxYnhHLZYmiSOw1zNf39EE3UxaI4=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "quarto-dev/quarto-cli@${finalAttrs.version}";
+        };
       };
     };
 
diff --git a/pkgs/by-name/qu/quba/package.nix b/pkgs/by-name/qu/quba/package.nix
index 12810ff3653b..c8a3604dc938 100644
--- a/pkgs/by-name/qu/quba/package.nix
+++ b/pkgs/by-name/qu/quba/package.nix
@@ -27,15 +27,15 @@ let
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ onny ];
     platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
-    meta.identifiers.purlParts = {
-      type = "github";
-      spec = "ZUGFeRD/quba-viewer@${version}";
-    };
   };
 
   src = fetchurl {
     url = "https://github.com/ZUGFeRD/quba-viewer/releases/download/v${version}/Quba-${version}.AppImage";
     hash = "sha256-MjVsHFt/e2epN+lpYPTpbayT2Pq24mb5Pmf3HWLMqOU=";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "ZUGFeRD/quba-viewer@${version}";
+    };
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
@@ -68,6 +68,10 @@ let
     src = fetchurl {
       url = "https://github.com/ZUGFeRD/quba-viewer/releases/download/v${version}/Quba-${version}-universal.dmg";
       hash = "sha256-dVi4PAOEfIcqgP5ljqvN4X2y4fAuq1p5xDFBUI/YW6I=";
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "ZUGFeRD/quba-viewer@${version}";
+      };
     };
 
     unpackCmd = "7zz x -bd -sns- -snld -osource -xr'!*/Applications' $curSrc";
diff --git a/pkgs/by-name/qu/quiet/package.nix b/pkgs/by-name/qu/quiet/package.nix
index 725ce44f561b..05ef45287632 100644
--- a/pkgs/by-name/qu/quiet/package.nix
+++ b/pkgs/by-name/qu/quiet/package.nix
@@ -21,10 +21,6 @@ let
     changelog = "https://github.com/TryQuiet/quiet/releases/tag/@quiet/desktop@${version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ kashw2 ];
-      meta.identifiers.purlParts = {
-        type = "github";
-        spec = "TryQuiet/quiet@${version}";
-      };
   };
 
   passthru.updateScript = writeShellScript "update-quiet" ''
@@ -47,6 +43,10 @@ let
     src = fetchurl {
       url = "https://github.com/TryQuiet/quiet/releases/download/@quiet/desktop@${version}/Quiet-${version}.AppImage";
       hash = "sha256-CRQoTc7BbsWeA+6+X5ZjPYHNT4dqd1xZb6b2P83kC90=";
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "TryQuiet/quiet@${version}";
+      };
     };
 
     meta = meta // {
@@ -60,6 +60,10 @@ let
     src = fetchurl {
       url = "https://github.com/TryQuiet/quiet/releases/download/@quiet/desktop@${version}/Quiet-${version}-arm64.dmg";
       hash = "sha256-G4Hj3YTsVX5Q3x4RnpXI6FPovm9fKXrfaUsZJ5EEUl8=";
+      meta.identifiers.purlParts = {
+        type = "github";
+        spec = "TryQuiet/quiet@${version}";
+      };
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/by-name/sc/scala-cli/package.nix b/pkgs/by-name/sc/scala-cli/package.nix
index 412b033d8052..9f7128817c53 100644
--- a/pkgs/by-name/sc/scala-cli/package.nix
+++ b/pkgs/by-name/sc/scala-cli/package.nix
@@ -96,10 +96,10 @@ stdenv.mkDerivation (finalAttrs: {
       kubukoz
     ];
     inherit platforms;
-      meta.identifiers.purlParts = {
-        type = "github";
-        spec = "Virtuslab/scala-cli@${version}";
-      };
+    identifiers.purlParts = {
+      type = "github";
+      spec = "Virtuslab/scala-cli@${finalAttrs.version}";
+    };
   };
 
   passthru = {
diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
index 26dfbb752376..c94ece74bd4f 100644
--- a/pkgs/by-name/sp/sparrow/package.nix
+++ b/pkgs/by-name/sp/sparrow/package.nix
@@ -83,18 +83,26 @@ let
     '';
     meta.identifiers.purlParts = {
       type = "github";
-      spec = "sparrowwallet/${pname}@${version}";
+      spec = "sparrowwallet/sparrow@${version}";
     };
   };
 
   manifest = fetchurl {
     url = "https://github.com/sparrowwallet/sparrow/releases/download/${version}/sparrow-${version}-manifest.txt";
     hash = "sha256-/beBl+4nD9CZLQn0OsiZxWKaJTmyHaQi/devyImEJI8=";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "sparrowwallet/sparrow@${version}";
+    };
   };
 
   manifestSignature = fetchurl {
     url = "https://github.com/sparrowwallet/sparrow/releases/download/${version}/sparrow-${version}-manifest.txt.asc";
     hash = "sha256-kk4rC68Ij/mUeSgX1bw7x4unUeriFsmcruBky1pbYro=";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "sparrowwallet/sparrow@${version}";
+    };
   };
 
   publicKey = ./publickey.asc;
diff --git a/pkgs/by-name/sp/speakeasy-cli/package.nix b/pkgs/by-name/sp/speakeasy-cli/package.nix
index a1a62e1028d2..2e15f1b2b3d9 100644
--- a/pkgs/by-name/sp/speakeasy-cli/package.nix
+++ b/pkgs/by-name/sp/speakeasy-cli/package.nix
@@ -34,14 +34,26 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-linux" = fetchurl {
         url = "https://github.com/speakeasy-api/speakeasy/releases/download/v${finalAttrs.version}/speakeasy_linux_amd64.zip";
         hash = "sha256-5qG9kl18ZXDxPj5FKzFQINL6UmBuvkLMEd9iidOZmHE=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "speakeasy-api/speakeasy@${finalAttrs.version}";
+        };
       };
       "aarch64-darwin" = fetchurl {
         url = "https://github.com/speakeasy-api/speakeasy/releases/download/v${finalAttrs.version}/speakeasy_darwin_arm64.zip";
         hash = "sha256-hDnPVymWxeiNunImezavrBrFvAFu+h/MgREoDbk/qPs=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "speakeasy-api/speakeasy@${finalAttrs.version}";
+        };
       };
       "aarch64-linux" = fetchurl {
         url = "https://github.com/speakeasy-api/speakeasy/releases/download/v${finalAttrs.version}/speakeasy_linux_arm64.zip";
         hash = "sha256-aNKx8HJFN0oMOgKvr5BQQhATc2wQAtir9+C3dk2Orng=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "speakeasy-api/speakeasy@${finalAttrs.version}";
+        };
       };
     };
     updateScript = writeShellScript "update-speakeasy" ''
@@ -62,10 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
         update-source-version "speakeasy-cli" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
       done
     '';
-        meta.identifiers.purlParts = {
-          type = "github";
-          spec = "speakeasy-api/speakeasy@${finalAttrs.version}";
-        };
   };
 
   meta = {
diff --git a/pkgs/by-name/st/starc/package.nix b/pkgs/by-name/st/starc/package.nix
index b673710b560d..5d4772624193 100644
--- a/pkgs/by-name/st/starc/package.nix
+++ b/pkgs/by-name/st/starc/package.nix
@@ -13,7 +13,7 @@ appimageTools.wrapType2 (finalAttrs: {
     hash = "sha256-ZNd69E70yTFOQGBAZuOJqKlzGS+0xSsAP2uh1EWb6B8=";
     meta.identifiers.purlParts = {
       type = "github";
-      spec = "story-apps/starc@${version}";
+      spec = "story-apps/starc@${finalAttrs.version}";
     };
   };
 
diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index 255c90bfa340..8ad28521599c 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -47,6 +47,10 @@ stdenv.mkDerivation rec {
   src = fetchurl {
     url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
     hash = "sha256-fIdv48YxqcKlBNhflhwUkhBkBs9q7pbc8PQ3bwqRXYg=";
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "yairm210/Unciv@${version}";
+    };
   };
 
   dontUnpack = true;
diff --git a/pkgs/by-name/un/unison-ucm/package.nix b/pkgs/by-name/un/unison-ucm/package.nix
index b811528e561a..3d019eb1171b 100644
--- a/pkgs/by-name/un/unison-ucm/package.nix
+++ b/pkgs/by-name/un/unison-ucm/package.nix
@@ -21,14 +21,26 @@ stdenv.mkDerivation (finalAttrs: {
       aarch64-darwin = fetchurl {
         url = "https://github.com/unisonweb/unison/releases/download/release/${finalAttrs.version}/ucm-macos-arm64.tar.gz";
         hash = "sha256-ZBlW1OyxSC3UgtsBu8FkmSFZ4YOAi8zpGBTMfUoumzI=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "unisonweb/unison@${finalAttrs.version}";
+        };
       };
       aarch64-linux = fetchurl {
         url = "https://github.com/unisonweb/unison/releases/download/release/${finalAttrs.version}/ucm-linux-arm64.tar.gz";
         hash = "sha256-tphCr3P8EWsyOc7D47duA2sR1xPy/YyBzQlZOn53py0=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "unisonweb/unison@${finalAttrs.version}";
+        };
       };
       x86_64-linux = fetchurl {
         url = "https://github.com/unisonweb/unison/releases/download/release/${finalAttrs.version}/ucm-linux-x64.tar.gz";
         hash = "sha256-RhO0UawMl/IHSP2vTchwKgLVjpmnA3V3056A14C6Elk=";
+        meta.identifiers.purlParts = {
+          type = "github";
+          spec = "unisonweb/unison@${finalAttrs.version}";
+        };
       };
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported platform ${stdenv.hostPlatform.system}");
@@ -86,9 +98,5 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
     ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-        meta.identifiers.purlParts = {
-          type = "github";
-          spec = "unisonweb/unison@${finalAttrs.version}";
-        };
   };
 })
