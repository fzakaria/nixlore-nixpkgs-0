From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/31] vk-cli: switch to `_7zz` and auto unpack
Date: Mon, 20 Apr 2026 18:54:31 +0000
Message-ID: <511832.patch.b1d93b1da7cc@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/b1d93b1da7cc91cfdb6cc4d4c7ece4f2b3c22b9a
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vk/vk-cli/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vk/vk-cli/package.nix b/pkgs/by-name/vk/vk-cli/package.nix
index 9815883b5418..8806e96e67a6 100644
--- a/pkgs/by-name/vk/vk-cli/package.nix
+++ b/pkgs/by-name/vk/vk-cli/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   curl,
-  p7zip,
+  _7zz,
   glibc,
   ncurses,
   openssl,
@@ -18,8 +18,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-Y40oLjddunrd7ZF1JbCcgjSCn8jFTubq69jhAVxInXw=";
   };
 
+  # Work around the "unpacker appears to have produced no directories"
+  # case that happens when the archive doesn't have a subdirectory.
+  sourceRoot = ".";
+
   nativeBuildInputs = [
-    p7zip
+    _7zz
   ];
 
   buildInputs = [
@@ -28,11 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
   ];
 
-  unpackPhase = ''
-    mkdir -p $TMP/
-    7z x $src -o$TMP/
-  '';
-
   installPhase = ''
     mkdir -p $out/bin/
     mv $TMP/vk-${finalAttrs.version}-64-bin vk-cli
