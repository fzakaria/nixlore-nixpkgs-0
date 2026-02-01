From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] libsepol: 3.8.1 -> 3.10
Date: Sun, 01 Feb 2026 03:03:34 +0000
Message-ID: <485821.patch.9737927dc99f@nixpkgs.nixlore.dev>
In-Reply-To: <485821@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821/commits/9737927dc99ffef875a25dd0fc33fa1b0bb8d664
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsepol/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libsepol/package.nix b/pkgs/by-name/li/libsepol/package.nix
index 2fe6be3fa195..ea4f28237f2f 100644
--- a/pkgs/by-name/li/libsepol/package.nix
+++ b/pkgs/by-name/li/libsepol/package.nix
@@ -5,9 +5,9 @@
   flex,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libsepol";
-  version = "3.8.1";
+  version = "3.10";
   se_url = "https://github.com/SELinuxProject/selinux/releases/download";
 
   outputs = [
@@ -18,15 +18,10 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "${se_url}/${version}/libsepol-${version}.tar.gz";
-    sha256 = "sha256-DnhwUwX5VavUwGVNN6VHfuJjSat0254rA6eGiJeuHd8=";
+    url = "${finalAttrs.se_url}/${finalAttrs.version}/libsepol-${finalAttrs.version}.tar.gz";
+    hash = "sha256-1VVYZ5f6nzg0RJbSp+wRR7bKrz/MRMQtjVFz7denmnE=";
   };
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isStatic ''
-    substituteInPlace src/Makefile --replace 'all: $(LIBA) $(LIBSO)' 'all: $(LIBA)'
-    sed -i $'/^\t.*LIBSO/d' src/Makefile
-  '';
-
   nativeBuildInputs = [ flex ];
 
   makeFlags = [
@@ -37,13 +32,16 @@ stdenv.mkDerivation rec {
     "MAN3DIR=$(man)/share/man/man3"
     "MAN8DIR=$(man)/share/man/man8"
     "SHLIBDIR=$(out)/lib"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isStatic [
+    "DISABLE_SHARED=y"
   ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error";
 
   enableParallelBuilding = true;
 
-  passthru = { inherit se_url; };
+  passthru = { inherit (finalAttrs) se_url; };
 
   meta = {
     description = "SELinux binary policy manipulation library";
@@ -56,4 +54,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     pkgConfigModules = [ "libselinux" ];
   };
-}
+})
