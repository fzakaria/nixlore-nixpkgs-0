From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-metal: 0.59.1 -> 0.62.2
Date: Sat, 20 Sep 2025 18:49:32 +0000
Message-ID: <444735.patch.940dcbfdf8f2@nixpkgs.nixlore.dev>
In-Reply-To: <444735@nixpkgs.nixlore.dev>
References: <444735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444735/commits/940dcbfdf8f2a7bef157454b055d7effdff34243
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-metal/deps.nix    | 44 ++++++++++++++++++----------
 pkgs/by-name/tt/tt-metal/package.nix |  9 ++----
 pkgs/by-name/tt/tt-metal/sfpi.nix    | 11 +++----
 3 files changed, 36 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/tt/tt-metal/deps.nix b/pkgs/by-name/tt/tt-metal/deps.nix
index af2f5dd7cc21..e447c89c75ad 100644
--- a/pkgs/by-name/tt/tt-metal/deps.nix
+++ b/pkgs/by-name/tt/tt-metal/deps.nix
@@ -3,8 +3,8 @@
   yaml-cpp = fetchFromGitHub {
     owner = "jbeder";
     repo = "yaml-cpp";
-    rev = "2f86d13775d119edbb69af52e5f566fd65c6953b";
-    hash = "sha256-GtUTbEaRR3+GfVkt3t8EsqBHVffVKOl8urtQTaHozIo=";
+    tag = "0.8.0";
+    hash = "sha256-J87oS6Az1/vNdyXu3L7KmUGWzU0IAkGrGMUUha+xDXI=";
   };
   googletest = fetchFromGitHub {
     owner = "google";
@@ -18,18 +18,18 @@
     tag = "v1.2.6";
     hash = "sha256-qjy5KyAm7/WeCyxMu/5QrBVjDSJPs0q/ZPyQwXp0WLA=";
   };
-  magic_enum = fetchFromGitHub {
-    owner = "Neargye";
-    repo = "magic_enum";
-    tag = "v0.9.7";
-    hash = "sha256-P6fl/dcGOSE1lTJwZlimbvsTPelHwdQdZr18H4Zji20=";
-  };
   fmt = fetchFromGitHub {
     owner = "fmtlib";
     repo = "fmt";
     tag = "11.1.4";
     hash = "sha256-sUbxlYi/Aupaox3JjWFqXIjcaQa0LFjclQAOleT+FRA=";
   };
+  enchantum = fetchFromGitHub {
+    owner = "ZXShady";
+    repo = "enchantum";
+    rev = "8ca5b0eb7e7ebe0252e5bc6915083f1dd1b8294e";
+    hash = "sha256-q2bbNAMpNJYedekEDtTQ2qI2+GPdkTsuxAHCBaAnuTA=";
+  };
   range-v3 = fetchFromGitHub {
     owner = "ericniebler";
     repo = "range-v3";
@@ -78,18 +78,24 @@
     tag = "v3.7.0";
     hash = "sha256-q2IYhG84hPIZhuogWf6ojDG9S9ZyuJz9s14kQyIc6t0=";
   };
-  flatbuffers = fetchFromGitHub {
-    owner = "google";
-    repo = "flatbuffers";
-    tag = "v24.3.25";
-    hash = "sha256-uE9CQnhzVgOweYLhWPn2hvzXHyBbFiFVESJ1AEM3BmA=";
-  };
   simd-everywhere = fetchFromGitHub {
     owner = "simd-everywhere";
     repo = "simde";
     tag = "v0.8.2";
     hash = "sha256-igjDHCpKXy6EbA9Mf6peL4OTVRPYTV0Y2jbgYQuWMT4=";
   };
+  msgpack = fetchFromGitHub {
+    owner = "msgpack";
+    repo = "msgpack-c";
+    tag = "cpp-6.1.0";
+    hash = "sha256-VqzFmm3MmMhWyooOsz1d9gwwbn/fnnxpkCFwqKR6los=";
+  };
+  tokenizers-cpp = fetchFromGitHub {
+    owner = "mlc-ai";
+    repo = "tokenizers-cpp";
+    rev = "55d53aa38dc8df7d9c8bd9ed50907e82ae83ce66";
+    hash = "sha256-CkW8S6LHHOY+tz3hHoWBzwGb3f25LFp41F/jH4pdKI4=";
+  };
   spdlog = fetchFromGitHub {
     owner = "gabime";
     repo = "spdlog";
@@ -99,8 +105,8 @@
   tt-logger = fetchFromGitHub {
     owner = "tenstorrent";
     repo = "tt-logger";
-    tag = "v1.1.3";
-    hash = "sha256-N7Rs6mrs800B7XONCOOxR8koVEMWakZ1f2pexRwnUh8=";
+    tag = "v1.1.5";
+    hash = "sha256-lw8L4pCAGObCkiuF/JFC9PmcQgwmJZOOo1cbaUMvo+I=";
   };
   nanomsg = fetchFromGitHub {
     owner = "nanomsg";
@@ -108,6 +114,12 @@
     tag = "v1.8.0";
     hash = "sha256-E2uosZrmxO3fqwlLuu5e36P70iGj5xUlvhEb+1aSvOA=";
   };
+  flatbuffers = fetchFromGitHub {
+    owner = "google";
+    repo = "flatbuffers";
+    tag = "v24.3.25";
+    hash = "sha256-uE9CQnhzVgOweYLhWPn2hvzXHyBbFiFVESJ1AEM3BmA=";
+  };
   libuv = fetchFromGitHub {
     owner = "libuv";
     repo = "libuv";
diff --git a/pkgs/by-name/tt/tt-metal/package.nix b/pkgs/by-name/tt/tt-metal/package.nix
index e97680b4631d..dc6d877f7a02 100644
--- a/pkgs/by-name/tt/tt-metal/package.nix
+++ b/pkgs/by-name/tt/tt-metal/package.nix
@@ -15,14 +15,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tt-metal";
-  version = "0.59.1";
+  version = "0.62.2";
 
   src = fetchFromGitHub {
     owner = "tenstorrent";
     repo = "tt-metal";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-iDO9q79gurIpIR+6swywlxTe3XI/2ToZxz11EuXc0gI=";
+    hash = "sha256-ZIUjZLifRVmpWpG8Ty+I+pwgpIf5r9gJkI8ULTau4OE=";
   };
 
   cpm = fetchurl {
@@ -67,11 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r ../build/_deps/tt-logger-src/include/tt-logger $out/include/tt-logger
   '';
 
-  postInstall = ''
-    substituteInPlace $out/share/pkgconfig/magic_enum.pc \
-      --replace-fail 'includedir=''${prefix}/' "includedir="
-  '';
-
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/tt/tt-metal/sfpi.nix b/pkgs/by-name/tt/tt-metal/sfpi.nix
index 01459602e496..c85b4e282777 100644
--- a/pkgs/by-name/tt/tt-metal/sfpi.nix
+++ b/pkgs/by-name/tt/tt-metal/sfpi.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   fetchurl,
   runCommand,
@@ -10,7 +11,7 @@
   xz,
 }:
 let
-  version = "6.12.0";
+  version = "7.1.0";
 in
 runCommand "sfpi-${version}"
   {
@@ -31,12 +32,12 @@ runCommand "sfpi-${version}"
     src =
       {
         aarch64-linux = fetchurl {
-          url = "https://github.com/tenstorrent/sfpi/releases/download/v${version}/sfpi-aarch64_Linux.txz";
-          hash = "sha256-4RGwYhsEGx1/ANBUmNeSQcdmMRjFXN8Bg3DICLF6d5o=";
+          url = "https://github.com/tenstorrent/sfpi/releases/download/v${version}/sfpi_${version}_aarch64.txz";
+          hash = "sha256-3DQrQewrKnbWNCBw3r7lkwylpKZnouLRG/QXcB6OhDU=";
         };
         x86_64-linux = fetchurl {
-          url = "https://github.com/tenstorrent/sfpi/releases/download/v${version}/sfpi-x86_64_Linux.txz";
-          hash = "sha256-hZvet4ErN1nNScjuU6YW7XEjvV9sR6xvb1IJjgMcXlg=";
+          url = "https://github.com/tenstorrent/sfpi/releases/download/v${version}/sfpi_${version}_x86_64.txz";
+          hash = "sha256-eRGNHeKM2T4ZylN4tTghR0vN9F3BY1tfam2puvwVmuM=";
         };
       }
       ."${stdenv.hostPlatform.system}" or (throw "SFPI does not support ${stdenv.hostPlatform.system}");
