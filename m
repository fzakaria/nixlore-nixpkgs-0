From: =?utf-8?q?Jakob_Sch=C3=B6ttl?= <jschoett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mfcl8690cdwlpr: 1.3.0-0 -> 1.5.0-3
Date: Fri, 06 Mar 2026 20:16:43 +0000
Message-ID: <497340.patch.a57dd5232695@nixpkgs.nixlore.dev>
In-Reply-To: <497340@nixpkgs.nixlore.dev>
References: <497340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497340/commits/a57dd5232695193f496c324f0dfa74b26b3f74c3
X-GitHub-Login: schoettl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mf/mfcl8690cdwlpr/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mf/mfcl8690cdwlpr/package.nix b/pkgs/by-name/mf/mfcl8690cdwlpr/package.nix
index bcdb8a2ce67b..333a14011da2 100644
--- a/pkgs/by-name/mf/mfcl8690cdwlpr/package.nix
+++ b/pkgs/by-name/mf/mfcl8690cdwlpr/package.nix
@@ -16,11 +16,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mfcl8690cdwlpr";
-  version = "1.3.0-0";
+  version = "1.5.0-3";
 
   src = fetchurl {
     url = "http://download.brother.com/welcome/dlf103241/${pname}-${version}.i386.deb";
-    sha256 = "0x8zd4b1psmw1znp2ibncs37xm5mljcy9yza2rx8jm8lp0a3l85v";
+    sha256 = "CXYo6ISUr0hFiHRVRnXbJ/21dK/2NUrCt2bnzQuHOXI=";
   };
 
   nativeBuildInputs = [
@@ -37,9 +37,9 @@ stdenv.mkDerivation rec {
     filter=$dir/lpd/filter_mfcl8690cdw
 
     substituteInPlace $filter \
-      --replace /usr/bin/perl ${perl}/bin/perl \
-      --replace "BR_PRT_PATH =~" "BR_PRT_PATH = \"$dir/\"; #" \
-      --replace "PRINTER =~" "PRINTER = \"mfcl8690cdw\"; #"
+      --replace-fail /usr/bin/perl ${perl}/bin/perl \
+      --replace-fail "BR_PRT_PATH =~" "BR_PRT_PATH = \"$dir/\"; #" \
+      --replace-fail "PRINTER =~" "PRINTER = \"mfcl8690cdw\"; #"
 
     wrapProgram $filter \
       --prefix PATH : ${
@@ -55,7 +55,8 @@ stdenv.mkDerivation rec {
 
     # need to use i686 glibc here, these are 32bit proprietary binaries
     interpreter=${pkgs.pkgsi686Linux.glibc}/lib/ld-linux.so.2
-    patchelf --set-interpreter "$interpreter" $dir/lpd/brmfcl8690cdwfilter
+    patchelf --set-interpreter "$interpreter" $dir/lpd/x86_64/brmfcl8690cdwfilter
+    patchelf --set-interpreter "$interpreter" $dir/lpd/i686/brmfcl8690cdwfilter
   '';
 
   meta = {
