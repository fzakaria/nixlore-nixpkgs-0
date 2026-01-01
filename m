From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] icecast: 2.4.4 -> 2.5.0
Date: Thu, 01 Jan 2026 18:21:08 +0000
Message-ID: <475979.patch.47d1011a3e49@nixpkgs.nixlore.dev>
In-Reply-To: <475979@nixpkgs.nixlore.dev>
References: <475979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475979/commits/47d1011a3e497119111a2e25a6c043dce3e41e45
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://icecast.org/news/icecast-release-2_5_0/
---
 pkgs/by-name/ic/icecast/package.nix | 37 +++++++++++++++++------------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ic/icecast/package.nix b/pkgs/by-name/ic/icecast/package.nix
index 7200b2e25c90..1c67acf92add 100644
--- a/pkgs/by-name/ic/icecast/package.nix
+++ b/pkgs/by-name/ic/icecast/package.nix
@@ -2,34 +2,41 @@
   lib,
   stdenv,
   fetchurl,
-  libxml2,
-  libxslt,
+  pkg-config,
   curl,
-  libvorbis,
-  libtheora,
-  speex,
+  libigloo,
   libkate,
   libopus,
+  libtheora,
+  libvorbis,
+  libxml2,
+  libxslt,
+  rhash,
+  speex,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "icecast";
-  version = "2.4.4";
+  version = "2.5.0";
 
   src = fetchurl {
-    url = "http://downloads.xiph.org/releases/icecast/icecast-${version}.tar.gz";
-    sha256 = "0i2d9rhav0x6js2qhjf5iy6j2a7f0d11ail0lfv40hb1kygrgda9";
+    url = "http://downloads.xiph.org/releases/icecast/icecast-${finalAttrs.version}.tar.gz";
+    hash = "sha256-2aoHx0Ka7BnZUP9v1CXDcfdxWM00/yIPwZGywYbGfHo=";
   };
 
+  nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
-    libxml2
-    libxslt
     curl
-    libvorbis
-    libtheora
-    speex
+    libigloo
     libkate
     libopus
+    libtheora
+    libvorbis
+    libxml2
+    libxslt
+    rhash
+    speex
   ];
 
   meta = {
@@ -50,4 +57,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ jcumming ];
     platforms = with lib.platforms; unix;
   };
-}
+})
