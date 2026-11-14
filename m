From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ecapture:_1.5.2_=E2=86=92_2.11.0?=
Date: Sat, 14 Nov 2026 16:21:11 +0000
Message-ID: <588256.patch.31192269a2b0@nixpkgs.nixlore.dev>
In-Reply-To: <588256@nixpkgs.nixlore.dev>
References: <588256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588256/commits/31192269a2b077e688bd3095aceb38dac2e93ee8
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Andreas Zweili <andreas+nixpkgs@zweili.ch>
---
 pkgs/by-name/ec/ecapture/package.nix | 43 +++-------------------------
 1 file changed, 4 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
index 5deea8e1531c..60a4a1126533 100644
--- a/pkgs/by-name/ec/ecapture/package.nix
+++ b/pkgs/by-name/ec/ecapture/package.nix
@@ -3,19 +3,13 @@
   fetchFromGitHub,
   bpftools,
   lib,
-  nspr,
   libpcap,
   clang,
   fd,
   go-bindata,
   glibc,
-  gnutls,
-  bashInteractive,
   postgresql,
-  mariadb,
-  openssl,
   bash,
-  zsh,
   nix-update-script,
   llvmPackages,
   withNonBTF ? false,
@@ -24,13 +18,13 @@
 
 buildGoModule rec {
   pname = "ecapture";
-  version = "1.5.2";
+  version = "2.11.0";
 
   src = fetchFromGitHub {
     owner = "gojue";
     repo = "ecapture";
     tag = "v${version}";
-    hash = "sha256-GWz+zlaP+kNF0G3hZJ2GJXusihGgEpxVdOlgAiHIH4s=";
+    hash = "sha256-kpF2ECFTBnCrxNsD5jALDl5mE8FM+o2h8Qv6XIEKeTc=";
     fetchSubmodules = true;
   };
 
@@ -68,37 +62,9 @@ buildGoModule rec {
   ];
 
   postPatch = ''
-    substituteInPlace user/config/config_gnutls_linux.go \
-      --replace-fail 'return errors.New("cant found Gnutls so load path")' 'gc.Gnutls = "${lib.getLib gnutls}/lib/libgnutls.so.30"' \
-      --replace-fail '"errors"' ' '
-
-    substituteInPlace user/module/probe_bash.go \
-      --replace-fail '/bin/bash' '${lib.getExe bashInteractive}'
-
-    substituteInPlace user/config/config_bash.go \
-      --replace-fail '/bin/bash' '${lib.getExe bashInteractive}'
-
-    substituteInPlace user/config/config_nspr_linux.go \
-      --replace-fail '/usr/lib/firefox/libnspr4.so' '${lib.getLib nspr}/lib/libnspr4.so'
-
-    substituteInPlace user/config/config_zsh.go \
-      --replace-fail '/bin/zsh' '${lib.getExe zsh}'
-
-    substituteInPlace user/module/probe_zsh.go \
-      --replace-fail '/bin/zsh' '${lib.getExe zsh}'
-
     substituteInPlace cli/cmd/postgres.go \
       --replace-fail '/usr/bin/postgres' '${postgresql}/bin/postgres'
-
-    substituteInPlace cli/cmd/mysqld.go \
-      --replace-fail '/usr/sbin/mariadbd' '${mariadb}/bin/mariadbd'
-
-    substituteInPlace user/module/probe_mysqld.go \
-      --replace-fail '/usr/sbin/mariadbd' '${mariadb}/bin/mariadbd'
-
-    substituteInPlace user/config/config_openssl_linux.go \
-      --replace-fail 'return errors.New("cant found openssl so load path")' 'oc.Openssl = "${lib.getLib openssl}/lib/libssl.so.3"' \
-      --replace-fail '"errors"' ' '
+    patchShebangs .
   '';
 
   postConfigure = ''
@@ -115,7 +81,6 @@ buildGoModule rec {
   ''
   + ''
     make ebpf
-    go-bindata -pkg assets -o "assets/ebpf_probe.go" $(find user/bytecode -name "*.o" -printf "./%p ")
   '';
 
   checkFlags =
@@ -126,7 +91,7 @@ buildGoModule rec {
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
-  vendorHash = "sha256-esBALagv8J4UPYAzV2x3joF0MUxco4OHDFlL32yXe6E=";
+  vendorHash = "sha256-qM5RS9oCA0I+6xPYmgzkH6IXZXnvZAiWuJqn/chj030=";
 
   passthru.updateScript = nix-update-script { };
 
