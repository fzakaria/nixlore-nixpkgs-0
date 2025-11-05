From: "LarsZauberer" <wasser.ian@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oatpp: fix standard install directory
Date: Wed, 05 Nov 2025 15:39:31 +0000
Message-ID: <458851.patch.18660142be76@nixpkgs.nixlore.dev>
In-Reply-To: <458851@nixpkgs.nixlore.dev>
References: <458851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458851/commits/18660142be7681c1e24d0b3e38a3a2f1b26791e6
X-GitHub-Login: LarsZauberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oatpp/package.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oa/oatpp/package.nix b/pkgs/by-name/oa/oatpp/package.nix
index a0daeafbd9d0..4bfa439ea7f4 100644
--- a/pkgs/by-name/oa/oatpp/package.nix
+++ b/pkgs/by-name/oa/oatpp/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   cmake,
 }:
-
 stdenv.mkDerivation rec {
   pname = "oatpp";
   version = "1.3.1";
@@ -26,11 +25,29 @@ stdenv.mkDerivation rec {
       --replace-fail "cmake_minimum_required(VERSION 3.1 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
+  postInstall = ''
+    # Copy libraries and headers to standard locations
+    cp -r $out/lib/oatpp-1.3.0/* $out/lib/
+    cp -r $out/include/oatpp-1.3.0/oatpp/* $out/include/
+
+    # Fix the broken /nix/store/ paths in the cmake output
+    for file in $out/lib/cmake/oatpp-1.3.0/*.cmake; do
+      sed -i 's|//nix/store/[^/]*/lib/oatpp-1\.3\.0/|"/lib/"|g' "$file"
+      sed -i 's|$out/lib/oatpp-1\.3\.0|$out/lib|g' "$file"
+      sed -i 's|$out/include/oatpp-1\.3\.0/oatpp|$out/include|g' "$file"
+      sed -i 's|lib/oatpp-1\.3\.0|lib|g' "$file"
+      sed -i 's|include/oatpp-1\.3\.0/oatpp|include|g' "$file"
+      sed -i 's|include/oatpp-1\.3\.0/|include/|g' "$file"
+      sed -i 's|$out$out|$out|g' "$file"
+      sed -i 's|//|/|g' "$file"
+    done
+  '';
+
   meta = with lib; {
     homepage = "https://oatpp.io/";
     description = "Light and powerful C++ web framework for highly scalable and resource-efficient web applications";
     license = licenses.asl20;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.larszauberer ];
     platforms = platforms.all;
   };
 }
