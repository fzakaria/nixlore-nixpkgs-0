From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libdatrie: enable structuredAttrs, use finalAttrs
Date: Fri, 06 Nov 2026 17:41:19 +0000
Message-ID: <584105.patch.48359f1757cc@nixpkgs.nixlore.dev>
In-Reply-To: <584105@nixpkgs.nixlore.dev>
References: <584105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584105/commits/48359f1757cc6b98691c4f782c45721de1ceb041
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdatrie/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libdatrie/package.nix b/pkgs/by-name/li/libdatrie/package.nix
index 485b8f39c490..e24c52e0a33f 100644
--- a/pkgs/by-name/li/libdatrie/package.nix
+++ b/pkgs/by-name/li/libdatrie/package.nix
@@ -8,7 +8,7 @@
   libiconv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
 
   pname = "libdatrie";
   version = "2019-12-20";
@@ -43,13 +43,15 @@ stdenv.mkDerivation rec {
     in
     ''
       sed -i -e "/AC_INIT/,+3d" configure.ac
-      sed -i "5iAC_INIT(${pname},${version},[${reports}])" configure.ac
+      sed -i "5iAC_INIT(libdatrie,${finalAttrs.version},[${reports}])" configure.ac
     '';
 
   postInstall = ''
     installManPage man/trietool.1
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://linux.thai.net/~thep/datrie/datrie.html";
     description = "This is an implementation of double-array structure for representing trie";
@@ -58,4 +60,4 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     pkgConfigModules = [ "datrie-0.2" ];
   };
-}
+})
