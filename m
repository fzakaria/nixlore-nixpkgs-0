From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libimobiledevice: drop unused libgcrypt dependency, modernize
Date: Wed, 16 Sep 2026 10:50:20 +0000
Message-ID: <563848.patch.6bb6dcae526a@nixpkgs.nixlore.dev>
In-Reply-To: <563848@nixpkgs.nixlore.dev>
References: <563848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563848/commits/6bb6dcae526a1df7b9a9643ef5d176e0406324a2
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libimobiledevice/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libimobiledevice/package.nix b/pkgs/by-name/li/libimobiledevice/package.nix
index 91fd4d468270..9320772113f8 100644
--- a/pkgs/by-name/li/libimobiledevice/package.nix
+++ b/pkgs/by-name/li/libimobiledevice/package.nix
@@ -15,19 +15,19 @@
   unstableGitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libimobiledevice";
   version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
     repo = "libimobiledevice";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-SWWsa7asCXpcz80VNhxoePWr74QY8SP0byGSCp+nGG0=";
   };
 
   preAutoreconf = ''
-    export RELEASE_VERSION=${version}
+    export RELEASE_VERSION=${finalAttrs.version}
   '';
 
   configureFlags = [ "--without-cython" ];
@@ -39,7 +39,6 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [
     openssl
-    libgcrypt
     libplist
     libtasn1
     libtatsu
@@ -47,6 +46,9 @@ stdenv.mkDerivation rec {
     libimobiledevice-glue
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "dev"
@@ -75,4 +77,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ RossComputerGuy ];
   };
-}
+})
