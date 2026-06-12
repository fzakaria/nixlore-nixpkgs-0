From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iperf{2,3}: switch to finalAttrs, use strictDeps and structuredAttrs
Date: Fri, 12 Jun 2026 16:27:03 +0000
Message-ID: <531077.patch.89848919b56b@nixpkgs.nixlore.dev>
In-Reply-To: <531077@nixpkgs.nixlore.dev>
References: <531077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531077/commits/89848919b56b0ced84b1f7783dd4db9b280639c8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/tools/networking/iperf/2.nix |  3 +++
 pkgs/tools/networking/iperf/3.nix | 11 +++++++----
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/iperf/2.nix b/pkgs/tools/networking/iperf/2.nix
index adf7d57d5249..15e393afa8b2 100644
--- a/pkgs/tools/networking/iperf/2.nix
+++ b/pkgs/tools/networking/iperf/2.nix
@@ -8,6 +8,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "iperf";
   version = "2.2.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "mirror://sourceforge/iperf2/files/iperf-${finalAttrs.version}.tar.gz";
     hash = "sha256-dUqwp+KAM9vqgTCO9CS8ffTW4v4xtgzFNrYbUf772Ps=";
diff --git a/pkgs/tools/networking/iperf/3.nix b/pkgs/tools/networking/iperf/3.nix
index a88acec2192f..eabc0312af4c 100644
--- a/pkgs/tools/networking/iperf/3.nix
+++ b/pkgs/tools/networking/iperf/3.nix
@@ -7,12 +7,15 @@
   lksctp-tools,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "iperf";
   version = "3.21";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
-    url = "https://downloads.es.net/pub/iperf/iperf-${version}.tar.gz";
+    url = "https://downloads.es.net/pub/iperf/iperf-${finalAttrs.version}.tar.gz";
     hash = "sha256-ZW5EBevWIBId587KPq9DqI956huFfQQaagsTFIAazdg=";
   };
 
@@ -30,7 +33,7 @@ stdenv.mkDerivation rec {
     (fetchpatch {
       url = "https://git.alpinelinux.org/aports/plain/main/iperf3/remove-pg-flags.patch?id=7f979fc51ae31d5c695d8481ba84a4afc5080efb";
       name = "remove-pg-flags.patch";
-      sha256 = "0z3zsmf7ln08rg1mmzl8s8jm5gp8x62f5cxiqcmi8dcs2nsxwgbi";
+      hash = "sha256-cT3etRWaNRQrw7Gz4oTp6L5SJdKI/lrDywhYelzVf3w=";
     })
   ];
 
@@ -47,4 +50,4 @@ stdenv.mkDerivation rec {
     mainProgram = "iperf3";
     maintainers = with lib.maintainers; [ fpletz ];
   };
-}
+})
