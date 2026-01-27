From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] s6-linux-utils: 2.6.3.0 -> 2.6.4.0
Date: Tue, 27 Jan 2026 15:25:43 +0000
Message-ID: <484409.patch.22f0d4778d35@nixpkgs.nixlore.dev>
In-Reply-To: <484409@nixpkgs.nixlore.dev>
References: <484409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484409/commits/22f0d4778d3583da69641f2c42156f8fea27d4bd
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../skaware-packages/s6-linux-utils/default.nix        | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/skaware-packages/s6-linux-utils/default.nix b/pkgs/development/skaware-packages/s6-linux-utils/default.nix
index 4bed5e28fbaf..1a9d58065237 100644
--- a/pkgs/development/skaware-packages/s6-linux-utils/default.nix
+++ b/pkgs/development/skaware-packages/s6-linux-utils/default.nix
@@ -2,12 +2,13 @@
   lib,
   skawarePackages,
   skalibs,
+  execline,
 }:
 
 skawarePackages.buildPackage {
   pname = "s6-linux-utils";
-  version = "2.6.3.0";
-  sha256 = "sha256-fiScNsc7mev8H5qaTDGL52tGHrxT05Ut6QZMz6tABzk=";
+  version = "2.6.4.0";
+  sha256 = "sha256-zHJ/cNXoeAQzpJest8sxAGVrMSZYmrAunSBCAGx5TPI=";
 
   description = "Set of minimalistic Linux-specific system utilities";
   platforms = lib.platforms.linux;
@@ -25,13 +26,16 @@ skawarePackages.buildPackage {
     "--includedir=\${dev}/include"
     "--with-sysdeps=${skalibs.lib}/lib/skalibs/sysdeps"
     "--with-include=${skalibs.dev}/include"
+    "--with-include=${execline.dev}/include"
     "--with-lib=${skalibs.lib}/lib"
+    "--with-lib=${execline.lib}/lib"
     "--with-dynlib=${skalibs.lib}/lib"
+    "--with-dynlib=${execline.lib}/lib"
   ];
 
   postInstall = ''
     # remove all s6 executables from build directory
-    rm $(find -name "s6-*" -type f -mindepth 1 -maxdepth 1 -executable) rngseed
+    rm $(find -name "s6-*" -type f -mindepth 1 -maxdepth 1 -executable) fstab2s6rc rngseed
     rm libs6ps.a.xyzzy
 
     mv doc $doc/share/doc/s6-linux-utils/html
