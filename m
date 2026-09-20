From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dvdplusrwtools: fix src and homepage
Date: Sun, 20 Sep 2026 23:11:53 +0000
Message-ID: <565368.patch.f9301ae02b5e@nixpkgs.nixlore.dev>
In-Reply-To: <565368@nixpkgs.nixlore.dev>
References: <565368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565368/commits/f9301ae02b5e6c697b18615865f221e35bfe43a1
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dv/dvdplusrwtools/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dv/dvdplusrwtools/package.nix b/pkgs/by-name/dv/dvdplusrwtools/package.nix
index b5971726a4c1..0211e13949e4 100644
--- a/pkgs/by-name/dv/dvdplusrwtools/package.nix
+++ b/pkgs/by-name/dv/dvdplusrwtools/package.nix
@@ -12,7 +12,12 @@ stdenv.mkDerivation (finalAttrs: {
   version = "7.1";
 
   src = fetchurl {
-    url = "http://fy.chalmers.se/~appro/linux/DVD+RW/tools/dvd+rw-tools-${finalAttrs.version}.tar.gz";
+    # Original source; no longer available
+    # url = "http://fy.chalmers.se/~appro/linux/DVD+RW/tools/dvd+rw-tools-${finalAttrs.version}.tar.gz";
+    urls = [
+      "https://anduin.linuxfromscratch.org/BLFS/dvd+rw-tools/dvd+rw-tools-${finalAttrs.version}.tar.gz"
+      "https://github.com/openeuler-mirror/dvdplusrw-tools/raw/refs/heads/master/dvd+rw-tools-${finalAttrs.version}.tar.gz"
+    ];
     sha256 = "1jkjvvnjcyxpql97xjjx0kwvy70kxpiznr2zpjy2hhci5s10zmpq";
   };
 
@@ -91,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
   );
 
   meta = {
-    homepage = "http://fy.chalmers.se/~appro/linux/DVD+RW/tools";
+    homepage = "https://en.wikipedia.org/wiki/Dvd%2Brw-tools";
     description = "Tools for mastering Blu-ray and DVD+-RW/+-R media";
     platforms = lib.platforms.unix;
     license = with lib.licenses; [
