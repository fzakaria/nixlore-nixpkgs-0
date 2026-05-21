From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x3270: 4.4ga6 -> 4.5ga5
Date: Thu, 21 May 2026 10:35:27 +0000
Message-ID: <522609.patch.547e0189e60d@nixpkgs.nixlore.dev>
In-Reply-To: <522609@nixpkgs.nixlore.dev>
References: <522609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522609/commits/547e0189e60d2a6f45855c1bcbba7e4d0b8a6559
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x3/x3270/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index e474ddc2f15c..79e565f5e410 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -24,8 +24,8 @@
 }:
 let
   majorVersion = "4";
-  minorVersion = "4";
-  versionSuffix = "ga6";
+  minorVersion = "5";
+  versionSuffix = "ga5";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "x3270";
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://x3270.bgp.nu/download/0${majorVersion}.0${minorVersion}/suite3270-${finalAttrs.version}-src.tgz";
-    hash = "sha256-hDju5ZeVzTv78ZYwUzabmqMK9rheTZJ7clTSTpkkM7E=";
+    hash = "sha256-AVdvpYWYzN09Nm/r+u9h49Hek+tgqT+axrpfr4QUTG8=";
   };
 
   postPatch = ''
@@ -49,12 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-tcl3270"
   ];
 
-  preBuild = ''
-    if [ -n "$SOURCE_DATE_EPOCH" ]; then
-      export SOURCE_DATE_EPOCH="$(date -u -d "@$SOURCE_DATE_EPOCH" '+%a %b %d %H:%M:%S UTC %Y')"
-    fi
-  '';
-
   postBuild = ''
     make install.man
   '';
