From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngrep: 1.47 -> 1.48.3
Date: Mon, 05 Jan 2026 11:15:01 +0000
Message-ID: <477113.patch.bf0b1cb0b903@nixpkgs.nixlore.dev>
In-Reply-To: <477113@nixpkgs.nixlore.dev>
References: <477113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477113/commits/bf0b1cb0b9039636bc10a56f3d3391cd162a83a8
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jpr5/ngrep/compare/refs/tags/V1_47...refs/tags/v1.48.3
---
 pkgs/by-name/ng/ngrep/package.nix | 24 ++++++++----------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ng/ngrep/package.nix b/pkgs/by-name/ng/ngrep/package.nix
index 028e8e8f8f68..b29a1e025e64 100644
--- a/pkgs/by-name/ng/ngrep/package.nix
+++ b/pkgs/by-name/ng/ngrep/package.nix
@@ -2,39 +2,31 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   libpcap,
-  pcre,
+  pcre2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ngrep";
-  version = "1.47";
+  version = "1.48.3";
 
   src = fetchFromGitHub {
     owner = "jpr5";
     repo = "ngrep";
-    rev = "V${lib.replaceStrings [ "." ] [ "_" ] version}";
-    sha256 = "1x2fyd7wdqlj1r76ilal06cl2wmbz0ws6i3ys204sbjh1cj6dcl7";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2fYv9iLS+YLFLMjTpi/K4BLRSLTbkLGATlToA2ivrTo=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://patch-diff.githubusercontent.com/raw/jpr5/ngrep/pull/11.patch";
-      sha256 = "0k5qzvj8j3r1409qwwvzp7m3clgs2g7hs4q68bhrqbrsvvb2h5dh";
-    })
-  ];
-
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [
     libpcap
-    pcre
+    pcre2
   ];
 
   configureFlags = [
     "--enable-ipv6"
-    "--enable-pcre"
+    "--enable-pcre2"
     "--disable-pcap-restart"
     "--with-pcap-includes=${libpcap}/include"
   ];
@@ -65,4 +57,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.bjornfor ];
     mainProgram = "ngrep";
   };
-}
+})
