From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hap-py: compile with latest nixpkgs
Date: Fri, 06 Mar 2026 22:23:19 +0000
Message-ID: <497380.patch.e44bc94266e5@nixpkgs.nixlore.dev>
In-Reply-To: <497380@nixpkgs.nixlore.dev>
References: <497380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497380/commits/e44bc94266e5fdb59171b406e21c815cb85a25d5
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid removal by #490615. Changes
- fix missing header
- add missing library
- comile with latest Boost
---
 pkgs/by-name/ha/hap-py/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/ha/hap-py/package.nix b/pkgs/by-name/ha/hap-py/package.nix
index b242f3ebd014..cba65d18d0ef 100644
--- a/pkgs/by-name/ha/hap-py/package.nix
+++ b/pkgs/by-name/ha/hap-py/package.nix
@@ -8,6 +8,7 @@
   fetchFromGitHub,
   htslib,
   lib,
+  libdeflate,
   makeWrapper,
   perl,
   python3,
@@ -56,6 +57,16 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail \
         "cmake_minimum_required (VERSION 2.8)" \
         "cmake_minimum_required (VERSION 3.10)"
+
+
+    # Boost 1.89 no longer provides a boost_system CMake component package,
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        "filesystem system program_options" \
+        "filesystem program_options"
+
+    # Insert missing include for uint64_t
+    sed -i '/#include <vector>/a #include <cstdint>' src/c++/include/helpers/Roc.hh
   '';
 
   patches = [
@@ -64,6 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Update to python3
     ./python3.patch
   ];
+
+  env.NIX_LDFLAGS = toString [ "-ldeflate" ];
+
   nativeBuildInputs = [
     autoconf
     cmake
@@ -74,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     bzip2
     curl
     htslib
+    libdeflate
     my-python
     rtg-tools
     xz
