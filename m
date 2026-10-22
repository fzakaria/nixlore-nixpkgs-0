From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gcc-arm-embedded-13: use finalAttrs
Date: Thu, 22 Oct 2026 11:56:21 +0000
Message-ID: <577329.patch.beeae216bc5c@nixpkgs.nixlore.dev>
In-Reply-To: <577329@nixpkgs.nixlore.dev>
References: <577329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577329/commits/beeae216bc5cc45f97d03432ff2ecb0cc585123e
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcc-arm-embedded-13/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix b/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix
index d598c14c8ce1..834511545ade 100644
--- a/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix
+++ b/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix
@@ -10,10 +10,7 @@
   darwin,
 }:
 
-stdenv.mkDerivation rec {
-  pname = "gcc-arm-embedded";
-  version = "13.3.rel1";
-
+let
   platform =
     {
       aarch64-darwin = "darwin-arm64";
@@ -21,9 +18,13 @@ stdenv.mkDerivation rec {
       x86_64-linux = "x86_64";
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gcc-arm-embedded";
+  version = "13.3.rel1";
 
   src = fetchurl {
-    url = "https://developer.arm.com/-/media/Files/downloads/gnu/${version}/binrel/arm-gnu-toolchain-${version}-${platform}-arm-none-eabi.tar.xz";
+    url = "https://developer.arm.com/-/media/Files/downloads/gnu/${finalAttrs.version}/binrel/arm-gnu-toolchain-${finalAttrs.version}-${platform}-arm-none-eabi.tar.xz";
     # hashes obtained from location ${url}.sha256asc
     sha256 =
       {
@@ -106,4 +107,4 @@ stdenv.mkDerivation rec {
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
