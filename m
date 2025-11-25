From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] skalibs: install pkgconfig file, don't do lib output
Date: Tue, 25 Nov 2025 21:24:25 +0000
Message-ID: <465064.patch.9c7f8b52eda9@nixpkgs.nixlore.dev>
In-Reply-To: <465064@nixpkgs.nixlore.dev>
References: <465064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465064/commits/9c7f8b52eda9a1e4ea964a7facc2e3d08979b290
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a lib output causes the regular output (`$out`) to be empty.
In these cases, `$out` is supposed to contain the libraries.
`lib.getLib` will do the correct thing and return the normal output if
`$lib` is missing.
---
 pkgs/development/skaware-packages/skalibs/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/skaware-packages/skalibs/default.nix b/pkgs/development/skaware-packages/skalibs/default.nix
index 53ac8cbe2d9c..03430f0b03f4 100644
--- a/pkgs/development/skaware-packages/skalibs/default.nix
+++ b/pkgs/development/skaware-packages/skalibs/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   skawarePackages,
   pkgs,
+  pkg-config,
 }:
 
 skawarePackages.buildPackage {
@@ -13,23 +14,23 @@ skawarePackages.buildPackage {
   description = "Set of general-purpose C programming libraries";
 
   outputs = [
-    "lib"
     "dev"
     "doc"
     "out"
   ];
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
   configureFlags = [
     # assume /dev/random works
     "--enable-force-devr"
-    "--libdir=\${lib}/lib"
-    "--dynlibdir=\${lib}/lib"
     "--includedir=\${dev}/include"
-    "--sysdepdir=\${lib}/lib/skalibs/sysdeps"
     # Empty the default path, which would be "/usr/bin:bin".
     # It would be set when PATH is empty. This hurts hermeticity.
     "--with-default-path="
-
+    "--enable-pkgconfig"
   ]
   ++ lib.optionals (stdenv.buildPlatform.config != stdenv.hostPlatform.config) [
     # There's a fallback path for BSDs.
