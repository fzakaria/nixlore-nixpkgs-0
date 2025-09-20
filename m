From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] mslibc: use `linphonePackages`
Date: Sat, 20 Sep 2025 11:26:11 +0000
Message-ID: <444603.patch.be8d36252403@nixpkgs.nixlore.dev>
In-Reply-To: <444603@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603/commits/be8d36252403ff3224982141be1ac92305deed69
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msilbc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ms/msilbc/package.nix b/pkgs/by-name/ms/msilbc/package.nix
index 8addbb00b026..8af8f031323d 100644
--- a/pkgs/by-name/ms/msilbc/package.nix
+++ b/pkgs/by-name/ms/msilbc/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   ilbc,
-  mediastreamer,
+  linphonePackages,
   pkg-config,
 }:
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [
     ilbc
-    mediastreamer
+    linphonePackages.mediastreamer2
   ];
   nativeBuildInputs = [ pkg-config ];
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     "ILBC_LIBS=ilbc"
     "ILBC_CFLAGS=-I${ilbc}/include"
     "MEDIASTREAMER_LIBS=mediastreamer"
-    "MEDIASTREAMER_CFLAGS=-I${mediastreamer}/include"
+    "MEDIASTREAMER_CFLAGS=-I${linphonePackages.mediastreamer2}/include"
   ];
 
   meta = with lib; {
