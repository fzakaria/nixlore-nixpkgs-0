From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] gnumake: use finalAttrs
Date: Thu, 25 Dec 2025 22:58:07 +0000
Message-ID: <474210.patch.d9f31765f70c@nixpkgs.nixlore.dev>
In-Reply-To: <474210@nixpkgs.nixlore.dev>
References: <474210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474210/commits/d9f31765f70c17d75b7b625b125f008db86eb5fb
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gnumake/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
index f7c581b90b31..a89b5bb22e49 100644
--- a/pkgs/development/tools/build-managers/gnumake/default.nix
+++ b/pkgs/development/tools/build-managers/gnumake/default.nix
@@ -16,12 +16,12 @@ let
   guileEnabled = guileSupport && !inBootstrap;
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gnumake";
   version = "4.4.1";
 
   src = fetchurl {
-    url = "mirror://gnu/make/make-${version}.tar.gz";
+    url = "mirror://gnu/make/make-${finalAttrs.version}.tar.gz";
     sha256 = "sha256-3Rb7HWe/q3mnL16DkHNcSePo5wtJRaFasfgd23hlj7M=";
   };
 
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
       gnumakeWithGuile = gnumake.override { guileSupport = true; };
     };
     updateScript = directoryListingUpdater {
-      inherit pname version;
+      inherit (finalAttrs) pname version;
       url = "https://ftp.gnu.org/gnu/make/";
     };
   };
@@ -83,4 +83,4 @@ stdenv.mkDerivation rec {
     mainProgram = "make";
     platforms = lib.platforms.all;
   };
-}
+})
