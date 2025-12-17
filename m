From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcgroup: allow building without pam
Date: Wed, 17 Dec 2025 18:23:19 +0000
Message-ID: <471739.patch.0e449e967e6d@nixpkgs.nixlore.dev>
In-Reply-To: <471739@nixpkgs.nixlore.dev>
References: <471739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471739/commits/0e449e967e6d3ad0d69ed835de155cc12dd94eb7
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `nix-build -A pkgsStatic.libcgroup`
---
 pkgs/by-name/li/libcgroup/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libcgroup/package.nix b/pkgs/by-name/li/libcgroup/package.nix
index a14d24f153da..ac7e7401a0ec 100644
--- a/pkgs/by-name/li/libcgroup/package.nix
+++ b/pkgs/by-name/li/libcgroup/package.nix
@@ -5,6 +5,7 @@
   pam,
   bison,
   flex,
+  enablePam ? lib.meta.availableOn stdenv.hostPlatform pam,
   enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   systemdLibs,
   musl-fts,
@@ -24,6 +25,7 @@ stdenv.mkDerivation rec {
   };
 
   configureFlags = [
+    (lib.enableFeature enablePam "pam")
     (lib.enableFeature enableSystemd "systemd")
   ]
   # implicit declaration of function 'rpl_malloc', ; did you mean 'realloc'
@@ -40,11 +42,10 @@ stdenv.mkDerivation rec {
     bison
     flex
   ];
-  buildInputs = [
-    pam
-  ]
-  ++ lib.optional enableSystemd systemdLibs
-  ++ lib.optional stdenv.hostPlatform.isMusl musl-fts;
+  buildInputs =
+    lib.optional enablePam pam
+    ++ lib.optional enableSystemd systemdLibs
+    ++ lib.optional stdenv.hostPlatform.isMusl musl-fts;
 
   postPatch = ''
     substituteInPlace src/tools/Makefile.am \
