From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] chawan: remove unused buildInputs
Date: Sun, 23 Nov 2025 12:45:44 +0000
Message-ID: <464253.patch.ee023be82f90@nixpkgs.nixlore.dev>
In-Reply-To: <464253@nixpkgs.nixlore.dev>
References: <464253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464253/commits/ee023be82f909518f42311b86720628fdc80a2c7
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: bptato <nincsnevem662@gmail.com>
---
 pkgs/by-name/ch/chawan/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
index a4348ecf616e..6c7a8a201f76 100644
--- a/pkgs/by-name/ch/chawan/package.nix
+++ b/pkgs/by-name/ch/chawan/package.nix
@@ -3,14 +3,12 @@
   stdenv,
   fetchFromSourcehut,
   makeBinaryWrapper,
-  curlMinimal,
+  openssl,
+  libssh2,
   mandoc,
-  ncurses,
   nim,
-  pandoc,
   pkg-config,
   brotli,
-  zlib,
   gitUpdater,
   versionCheckHook,
 }:
@@ -33,20 +31,17 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeBinaryWrapper
     nim
-    pandoc
     pkg-config
     brotli
   ];
 
   buildInputs = [
-    curlMinimal
-    ncurses
-    zlib
+    openssl
+    libssh2
   ];
 
   buildFlags = [
     "all"
-    "manpage"
   ];
   installFlags = [
     "DESTDIR=$(out)"
