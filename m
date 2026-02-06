From: "Lukas Wurzinger" <lukas@wrz.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quake3e: use SDL
Date: Fri, 06 Feb 2026 18:41:54 +0000
Message-ID: <487720.patch.7348d3934085@nixpkgs.nixlore.dev>
In-Reply-To: <487720@nixpkgs.nixlore.dev>
References: <487720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487720/commits/7348d3934085e6edff537a80075f849563f15a50
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quake3e/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/qu/quake3e/package.nix b/pkgs/by-name/qu/quake3e/package.nix
index 60d99d7b5643..0e8928023a9d 100644
--- a/pkgs/by-name/qu/quake3e/package.nix
+++ b/pkgs/by-name/qu/quake3e/package.nix
@@ -60,12 +60,6 @@ stdenv.mkDerivation {
     sed -i -e 's#"libcurl.so.4"#"${curl.out}/lib/libcurl.so.4"#' code/client/cl_curl.h
   '';
 
-  # Default value for `USE_SDL` changed (from 0 to 1) in 5f8ce6d (2020-12-26)
-  # Setting `USE_SDL=0` in `makeFlags` doesn't work
-  preConfigure = ''
-    sed -i 's/USE_SDL *= 1/USE_SDL = 0/' Makefile
-  '';
-
   installPhase = ''
     runHook preInstall
     make install DESTDIR=$out/lib
