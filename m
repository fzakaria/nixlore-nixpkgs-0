From: "amusingimpala75" <69653100+amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fsnav: cleanup derivation
Date: Wed, 15 Jul 2026 22:35:46 +0000
Message-ID: <542392.patch.b20b61a5d801@nixpkgs.nixlore.dev>
In-Reply-To: <542392@nixpkgs.nixlore.dev>
References: <542392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542392/commits/b20b61a5d80116506431e6f8ed3604fe8b3a1420
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use finalAttrs, gate linux-only libraries behind lib.optionals, use makeFlags
instead of manually manipulating the makeFlagsArray
---
 pkgs/by-name/fs/fsnav/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fs/fsnav/package.nix b/pkgs/by-name/fs/fsnav/package.nix
index 19c45e285aea..9f23761b157d 100644
--- a/pkgs/by-name/fs/fsnav/package.nix
+++ b/pkgs/by-name/fs/fsnav/package.nix
@@ -11,14 +11,14 @@
   freeglut,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "fsnav";
   version = "0.1";
 
   src = fetchFromGitHub {
     owner = "jtsiomb";
     repo = "fsnav";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Bt1QRqtJkVFR1uMzmB3OUyqyzUyJdQyQdbMOfMyWJOc=";
   };
 
@@ -37,13 +37,11 @@ stdenv.mkDerivation rec {
     freeglut
   ]);
 
-  preBuild = ''
-    makeFlagsArray+=(
-      "PREFIX=$out"
-      "CC=$CC"
-      "CXX=$CXX"
-    )
-  '';
+  makeFlags = [
+    "PREFIX=$(out)"
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "CXX=${stdenv.cc.targetPrefix}c++"
+  ];
 
   preInstall = ''
     mkdir -p $out/bin
@@ -59,5 +57,4 @@ stdenv.mkDerivation rec {
     platforms = with lib.platforms; linux ++ darwin;
     broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   };
-
-}
+})
