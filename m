From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pktgen: fix gcc16 build and drop unused inputs
Date: Tue, 06 Oct 2026 09:38:11 +0000
Message-ID: <570823.patch.6a85d5fafade@nixpkgs.nixlore.dev>
In-Reply-To: <570823@nixpkgs.nixlore.dev>
References: <570823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570823/commits/6a85d5fafadebe7fb5cc3d4f372d1af5b6909fe2
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pktgen/package.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/by-name/pk/pktgen/package.nix b/pkgs/by-name/pk/pktgen/package.nix
index e4cb6944c325..695a5778084e 100644
--- a/pkgs/by-name/pk/pktgen/package.nix
+++ b/pkgs/by-name/pk/pktgen/package.nix
@@ -8,10 +8,8 @@
   dpdk,
   libbsd,
   libpcap,
-  lua5_3,
   numactl,
   util-linux,
-  which,
   nix-update-script,
 }:
 
@@ -39,15 +37,14 @@ stdenv.mkDerivation (finalAttrs: {
     dpdk
     libbsd
     libpcap
-    lua5_3
     numactl
-    which
   ];
 
   env = {
     RTE_SDK = dpdk;
     NIX_CFLAGS_COMPILE = toString [
       "-Wno-error=sign-compare"
+      "-Wno-error=unused-but-set-variable"
     ];
     # requires symbols from this file
     NIX_LDFLAGS = "-lrte_net_bond";
@@ -57,12 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace lib/common/lscpu.h --replace /usr/bin/lscpu ${lib.getExe' util-linux "lscpu"}
   '';
 
-  postInstall = ''
-    # meson installs unneeded files with conflicting generic names, such as
-    # include/cli.h and lib/liblua.so.
-    rm -rf $out/include $out/lib
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
