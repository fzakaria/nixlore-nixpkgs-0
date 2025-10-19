From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dkh: fix build issue due to cmake 4
Date: Sun, 19 Oct 2025 17:01:02 +0000
Message-ID: <453561.patch.f8ddb0304cff@nixpkgs.nixlore.dev>
In-Reply-To: <453561@nixpkgs.nixlore.dev>
References: <453561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453561/commits/f8ddb0304cff948ea8add21ab3f102dbcf65b3fb
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dk/dkh/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dk/dkh/package.nix b/pkgs/by-name/dk/dkh/package.nix
index 038d51583f01..4d3a4bdc2c56 100644
--- a/pkgs/by-name/dk/dkh/package.nix
+++ b/pkgs/by-name/dk/dkh/package.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   cmake,
 }:
-
 stdenv.mkDerivation rec {
   pname = "dkh";
   version = "1.2";
@@ -17,6 +16,11 @@ stdenv.mkDerivation rec {
     sha256 = "1wb4qmb9f8rnrwnnw1gdhzx1fmhy628bxfrg56khxy3j5ljxkhck";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+    --replace-fail "cmake_minimum_required(VERSION 3.0)"  "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   nativeBuildInputs = [
     gfortran
     cmake
