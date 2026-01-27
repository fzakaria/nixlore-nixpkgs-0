From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] s6-rc: 0.5.6.0 -> 0.6.0.0
Date: Tue, 27 Jan 2026 15:25:46 +0000
Message-ID: <484409.patch.ab747bf907d1@nixpkgs.nixlore.dev>
In-Reply-To: <484409@nixpkgs.nixlore.dev>
References: <484409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484409/commits/ab747bf907d1ffa671c3b3ce08466ca29a7db14d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../skaware-packages/s6-rc/default.nix        | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/skaware-packages/s6-rc/default.nix b/pkgs/development/skaware-packages/s6-rc/default.nix
index 658f1111b305..1feaf34e8a18 100644
--- a/pkgs/development/skaware-packages/s6-rc/default.nix
+++ b/pkgs/development/skaware-packages/s6-rc/default.nix
@@ -10,8 +10,8 @@
 
 skawarePackages.buildPackage {
   pname = "s6-rc";
-  version = "0.5.6.0";
-  sha256 = "sha256-gSd/aAXo2ZmtKVv5FAqQmUO2h//Ptao8Tv2EsaV0WG4=";
+  version = "0.6.0.0";
+  sha256 = "sha256-RtSmKVnvFgl7hNz7DDsxpv9JqkdtSu7Jxbe94c5oSQE=";
 
   manpages = skawarePackages.buildManPages {
     pname = "s6-rc-man-pages";
@@ -25,18 +25,17 @@ skawarePackages.buildPackage {
   platforms = lib.platforms.unix;
 
   outputs = [
-    "bin"
-    "lib"
+    # "bin" "lib"
+    "out"
     "dev"
     "doc"
-    "out"
   ];
 
   configureFlags = [
-    "--libdir=\${lib}/lib"
-    "--libexecdir=\${lib}/libexec"
-    "--dynlibdir=\${lib}/lib"
-    "--bindir=\${bin}/bin"
+    "--libdir=\${out}/lib"
+    "--libexecdir=\${out}/libexec"
+    "--dynlibdir=\${out}/lib"
+    "--bindir=\${out}/bin"
     "--includedir=\${dev}/include"
     "--with-sysdeps=${skalibs.lib}/lib/skalibs/sysdeps"
     "--with-include=${skalibs.dev}/include"
@@ -72,7 +71,7 @@ skawarePackages.buildPackage {
   postInstall = ''
     # remove all s6 executables from build directory
     rm $(find -name "s6-rc-*" -type f -mindepth 1 -maxdepth 1 -executable)
-    rm s6-rc libs6rc.*
+    rm s6-rc libs6rc*
 
     mv doc $doc/share/doc/s6-rc/html
     mv examples $doc/share/doc/s6-rc/examples
