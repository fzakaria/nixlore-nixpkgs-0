From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mypaint-brushes1: fix build with autotools 1.18
Date: Fri, 15 Aug 2025 15:37:37 +0000
Message-ID: <434004.patch.25475c7c20a1@nixpkgs.nixlore.dev>
In-Reply-To: <434004@nixpkgs.nixlore.dev>
References: <434004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434004/commits/25475c7c20a1e2e77e8d8e2712d74eaab8496844
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Analogous fix to #432779
---
 pkgs/development/libraries/mypaint-brushes/1.0.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mypaint-brushes/1.0.nix b/pkgs/development/libraries/mypaint-brushes/1.0.nix
index 885dd5e5137d..3a2a41f1eb85 100644
--- a/pkgs/development/libraries/mypaint-brushes/1.0.nix
+++ b/pkgs/development/libraries/mypaint-brushes/1.0.nix
@@ -24,7 +24,15 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
-  preConfigure = "./autogen.sh";
+  # don't rely on rigid autotools versions, instead preload whatever is in $PATH in the build environment.
+  # mypaint-brushes1 1.3.1 only officially supports autotools up to 1.16,
+  # unstable git versions support up to autotools 1.17.
+  # However, we are now on autotools 1.18, so this would break.
+  preConfigure = ''
+    export AUTOMAKE=automake
+    export ACLOCAL=aclocal
+    ./autogen.sh
+  '';
 
   meta = with lib; {
     homepage = "http://mypaint.org/";
