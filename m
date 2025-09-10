From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spawn_fcgi: 1.6.4 -> 1.6.6
Date: Wed, 10 Sep 2025 20:46:47 +0000
Message-ID: <441884.patch.fcf0e05ada0f@nixpkgs.nixlore.dev>
In-Reply-To: <441884@nixpkgs.nixlore.dev>
References: <441884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441884/commits/fcf0e05ada0f6e183e3c22f512b87e698e81fe48
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spawn_fcgi/package.nix | 26 ++++++++++++--------------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sp/spawn_fcgi/package.nix b/pkgs/by-name/sp/spawn_fcgi/package.nix
index 1daf28bb0a17..c20d8f39db53 100644
--- a/pkgs/by-name/sp/spawn_fcgi/package.nix
+++ b/pkgs/by-name/sp/spawn_fcgi/package.nix
@@ -1,28 +1,26 @@
 {
   lib,
   stdenv,
-  fetchsvn,
-  autoconf,
-  automake,
+  fetchurl,
+  meson,
+  ninja,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "spawn-fcgi";
-  version = "1.6.4";
+  version = "1.6.6";
 
-  src = fetchsvn {
-    url = "svn://svn.lighttpd.net/spawn-fcgi/tags/spawn-fcgi-${version}";
-    sha256 = "07r6nwbg4881mdgp0hqh80c4x9wb7jg6cgc84ghwhfbd2abc2iq5";
+  src = fetchurl {
+    url = "https://download.lighttpd.net/spawn-fcgi/releases-1.6.x/spawn-fcgi-${finalAttrs.version}.tar.xz";
+    hash = "sha256-yWI0XuzwVT7dm/XPYe5F59EYN/NANwZ/vaFlz0rdzhg=";
   };
 
   nativeBuildInputs = [
-    automake
-    autoconf
+    meson
+    ninja
   ];
 
-  preConfigure = ''
-    ./autogen.sh
-  '';
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-implicit-function-declaration";
 
   meta = with lib; {
     homepage = "https://redmine.lighttpd.net/projects/spawn-fcgi";
@@ -32,4 +30,4 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = with platforms; unix;
   };
-}
+})
