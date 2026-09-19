From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdiscid: 0.6.5 -> 0.7.0
Date: Sat, 19 Sep 2026 19:35:26 +0000
Message-ID: <565021.patch.ae1fcbe6b3e8@nixpkgs.nixlore.dev>
In-Reply-To: <565021@nixpkgs.nixlore.dev>
References: <565021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565021/commits/ae1fcbe6b3e80b1bd28d340121461c72ea733dab
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdiscid/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libdiscid/package.nix b/pkgs/by-name/li/libdiscid/package.nix
index 30b94e95684c..0334da8694a9 100644
--- a/pkgs/by-name/li/libdiscid/package.nix
+++ b/pkgs/by-name/li/libdiscid/package.nix
@@ -4,12 +4,13 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
+  testers,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdiscid";
-  version = "0.6.5";
+  version = "0.7.0";
 
   nativeBuildInputs = [
     cmake
@@ -20,9 +21,15 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "metabrainz";
     repo = "libdiscid";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lGq2iGt7c4h8HntEPeQcd7X+IykRLm0kvjrLswRWSSs=";
+    hash = "sha256-ynQuEzHblXnqvV6bKtjJNFuwUkd/ACVCy+jFfUAD+jo=";
   };
 
+  postPatch = ''
+    substituteInPlace libdiscid.pc.in \
+      --replace-fail 'libdir=@libdir@' 'libdir=@CMAKE_INSTALL_FULL_LIBDIR@' \
+      --replace-fail 'includedir=@includedir@' 'includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@'
+  '';
+
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
     NIX_LDFLAGS = toString [
       "-framework"
@@ -32,12 +39,16 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "C library for creating MusicBrainz DiscIDs from audio CDs";
     homepage = "https://musicbrainz.org/doc/libdiscid";
     license = lib.licenses.lgpl21;
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "libdiscid" ];
   };
 })
