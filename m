From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mpich: ensure mpi.pc pkg-config file exists to fix scalapack's pkg-config
Date: Fri, 13 Nov 2026 14:33:29 +0000
Message-ID: <587707.patch.208fc6adee91@nixpkgs.nixlore.dev>
In-Reply-To: <587707@nixpkgs.nixlore.dev>
References: <587707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587707/commits/208fc6adee91aef39e811258fe1077b868f6ed13
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mpich/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
index 2cc3c4b360e2..88460fd90592 100644
--- a/pkgs/development/libraries/mpich/default.nix
+++ b/pkgs/development/libraries/mpich/default.nix
@@ -119,6 +119,10 @@ stdenv.mkDerivation rec {
       sed -i 's:CC="gcc":CC=${stdenv.cc}/bin/gcc:' "$dev"/bin/mpicc
       sed -i 's:CXX="g++":CXX=${stdenv.cc}/bin/g++:' "$dev"/bin/mpicxx
       sed -i 's:FC="gfortran":FC=${gfortran}/bin/gfortran:' "$dev"/bin/mpifort
+    ''
+    # Create mpi.pc symlinks
+    + ''
+      ln -s $dev/lib/pkgconfig/mpich.pc $dev/lib/pkgconfig/mpi.pc
     '';
 
   # The entire configure line is embedded into some binaries, so we can end up with cycles between
