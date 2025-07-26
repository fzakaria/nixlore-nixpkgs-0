From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openmpi: use wrapperDataFileNames.part1 in _info moveToOutput calls
Date: Sat, 26 Jul 2025 20:14:43 +0000
Message-ID: <428688.patch.f06f77027b29@nixpkgs.nixlore.dev>
In-Reply-To: <428688@nixpkgs.nixlore.dev>
References: <428688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428688/commits/f06f77027b299ab73b395b07afad1596bcdaca48
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes that part more consistent for platforms that don't support ucx.
Another fixup for #427890.

Co-Authored-By: qbisi <qbisicwate@gmail.com>
---
 pkgs/by-name/op/openmpi/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
index e137d9654099..3e39d13d8a51 100644
--- a/pkgs/by-name/op/openmpi/package.nix
+++ b/pkgs/by-name/op/openmpi/package.nix
@@ -241,9 +241,12 @@ stdenv.mkDerivation (finalAttrs: {
       ]}
 
       # Handle informative binaries about the compilation
-      for i in {ompi,oshmem}_info; do
-        moveToOutput "bin/$i" "''${!outputDev}"
-      done
+      ${lib.pipe wrapperDataFileNames.part1 [
+        (map (name: ''
+          moveToOutput "bin/o${name}_info" "''${!outputDev}"
+        ''))
+        (lib.concatStringsSep "\n")
+      ]}
     '';
 
   postFixup = ''
