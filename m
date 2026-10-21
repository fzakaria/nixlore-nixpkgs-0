From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quartus-prime: fix crashes when run under rosetta-linux
Date: Wed, 21 Oct 2026 07:49:31 +0000
Message-ID: <576729.patch.ee59a9932e59@nixpkgs.nixlore.dev>
In-Reply-To: <576729@nixpkgs.nixlore.dev>
References: <576729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576729/commits/ee59a9932e5990cceeaf894e887920559ba527af
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quartus-prime-lite/quartus.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index af46e6429f29..da8c9265fae8 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -4,6 +4,7 @@
   unstick,
   unzip,
   pkgsCross,
+  radare2,
   fetchurl,
   variant,
   withQuesta ? true,
@@ -33,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     # they are failed to be extracted because the installer tries to run its
     # own `unzip` utility.
     unzip
+    radare2
   ];
 
   buildCommand = ''
@@ -110,6 +112,13 @@ stdenv.mkDerivation (finalAttrs: {
     fi
     set -e
 
+    # vendored library contains undocumented x87 instruction FFREEP
+    # that rosetta-linux does not support; patch it out with the
+    # semantically equivalent instruction FSTP
+    # newer versions of macOS (27) seem to have fixed this issue, so
+    # this hack can be removed once macOS 26 support is dropped from nixpkgs
+    r2 -q -w -c 'aaaa; wx ddd @@=`/aF ffreep~[0]`' $out/quartus/linux64/libccl_sqlite3.so
+
     echo "installer log:"
     cat "$out/logs/quartus-${finalAttrs.version}-linux-install.log"
 
