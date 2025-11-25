From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nssss: install pkgconfig files
Date: Tue, 25 Nov 2025 21:24:26 +0000
Message-ID: <465064.patch.2a385b07b394@nixpkgs.nixlore.dev>
In-Reply-To: <465064@nixpkgs.nixlore.dev>
References: <465064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465064/commits/2a385b07b3943dc8e7d408aaf5b062316c0af408
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/skaware-packages/nsss/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/skaware-packages/nsss/default.nix b/pkgs/development/skaware-packages/nsss/default.nix
index 51730924c016..92a36c8bd359 100644
--- a/pkgs/development/skaware-packages/nsss/default.nix
+++ b/pkgs/development/skaware-packages/nsss/default.nix
@@ -2,6 +2,7 @@
   lib,
   skawarePackages,
   skalibs,
+  pkg-config,
 }:
 
 skawarePackages.buildPackage {
@@ -15,21 +16,25 @@ skawarePackages.buildPackage {
     pkg-config
   ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
     skalibs
   ];
 
+  outputs = [
+    "bin"
+    "dev"
+    "doc"
+    "out"
+  ];
+
   # TODO: nsss support
   configureFlags = [
-    "--libdir=\${lib}/lib"
-    "--dynlibdir=\${lib}/lib"
-    "--bindir=\${bin}/bin"
-    "--includedir=\${dev}/include"
     "--with-sysdeps=${lib.getLib skalibs}/lib/skalibs/sysdeps"
     "--with-include=${skalibs.dev}/include"
     "--with-lib=${lib.getLib skalibs}/lib"
     "--with-dynlib=${lib.getLib skalibs}/lib"
     "--with-pkgconfig"
+    "--enable-pkgconfig"
   ];
 
   postInstall = ''
