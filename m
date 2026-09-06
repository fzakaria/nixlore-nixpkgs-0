From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] rdma-core: move perl scripts to scripts output
Date: Sun, 06 Sep 2026 08:52:11 +0000
Message-ID: <560469.patch.f6b94ad03d6f@nixpkgs.nixlore.dev>
In-Reply-To: <560469@nixpkgs.nixlore.dev>
References: <560469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560469/commits/f6b94ad03d6f7fb686021cca022013fdb5d6dd9d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rd/rdma-core/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/rd/rdma-core/package.nix b/pkgs/by-name/rd/rdma-core/package.nix
index 256f8fcabc0c..81468ad13506 100644
--- a/pkgs/by-name/rd/rdma-core/package.nix
+++ b/pkgs/by-name/rd/rdma-core/package.nix
@@ -25,12 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Y0pCGkvCjZ1F9Ojouesozn2Lxj+x7/0ck6/9tJmdkWw=";
   };
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   outputs = [
     "out"
     "man"
     "dev"
+    "scripts"
   ];
 
   nativeBuildInputs = [
@@ -61,15 +63,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     # cmake script is buggy, move file manually
-    mkdir -p $out/${perl.libPrefix}
-    mv $out/share/perl5/* $out/${perl.libPrefix}
+    mkdir -p $scripts/${perl.libPrefix}
+    mv $out/share/perl5/* $scripts/${perl.libPrefix}
   '';
 
   postFixup = ''
-    for pls in $out/bin/{ibfindnodesusing.pl,ibidsverify.pl}; do
+    for pls in ibfindnodesusing.pl ibidsverify.pl check_lft_balance.pl; do
       echo "wrapping $pls"
-      substituteInPlace $pls --replace \
-        "${perl}/bin/perl" "${perl}/bin/perl -I $out/${perl.libPrefix}"
+      substituteInPlace $out/bin/$pls \
+        --replace-fail "${perl}/bin/perl" "${perl}/bin/perl -I $scripts/${perl.libPrefix}"
+      moveToOutput bin/$pls "$scripts"
     done
   '';
 
@@ -79,6 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
     rev-prefix = "v";
   };
 
+  outputChecks.out.disallowedRequisites = [
+    perl
+  ];
+
   meta = {
     description = "RDMA Core Userspace Libraries and Daemons";
     homepage = "https://github.com/linux-rdma/rdma-core";
