From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nauty: 2.9.0 -> 2.9.1
Date: Mon, 08 Sep 2025 14:02:40 +0000
Message-ID: <441211.patch.4fce17888df0@nixpkgs.nixlore.dev>
In-Reply-To: <441211@nixpkgs.nixlore.dev>
References: <441211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441211/commits/4fce17888df0df369e4fe070cede828a9a0335a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nauty/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/na/nauty/package.nix b/pkgs/by-name/na/nauty/package.nix
index 769c2e121081..123b10fe3a02 100644
--- a/pkgs/by-name/na/nauty/package.nix
+++ b/pkgs/by-name/na/nauty/package.nix
@@ -5,13 +5,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "nauty";
-  version = "2.9.0";
+  version = "2.9.1";
 
   src = fetchurl {
     url = "https://pallini.di.uniroma1.it/nauty${
       builtins.replaceStrings [ "." ] [ "_" ] version
     }.tar.gz";
-    sha256 = "sha256-eziDTHzv4X0l4F7vHvOIL6nNGTP1grnrnedHdBGVYFM=";
+    sha256 = "sha256-SI+pBtEKNyxy0jZMXe5I4PcwcAT75SwrzlDFLejNhz4=";
   };
 
   outputs = [
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     "dev"
   ];
 
-  # HACK: starting from 2.9.0, the makefile tries to copy .libs/*.a files unconditionally
+  # HACK: starting from 2.8.9, the makefile tries to copy .libs/*.a files unconditionally
   dontDisableStatic = true;
 
   configureFlags = [
@@ -50,10 +50,8 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     teams = [ teams.sage ];
     platforms = platforms.unix;
-    # I'm not sure if the filename will remain the same for future changelog or
-    # if it will track changes to minor releases. Lets see. Better than nothing
-    # in any case.
-    changelog = "https://pallini.di.uniroma1.it/changes24-28.txt";
+    # The filename may change for future changelogs. Better than nothing in any case.
+    changelog = "https://pallini.di.uniroma1.it/changes24-2${lib.versions.minor version}.txt";
     homepage = "https://pallini.di.uniroma1.it/";
   };
 }
