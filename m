From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pybind11-protobuf: downgrade abseil-cpp to fix build
Date: Sat, 19 Jul 2025 10:43:22 +0000
Message-ID: <426630.patch.1910563bb3c0@nixpkgs.nixlore.dev>
In-Reply-To: <426630@nixpkgs.nixlore.dev>
References: <426630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426630/commits/1910563bb3c0a76aae035d578a8c094c5646baa7
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybind11-protobuf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybind11-protobuf/default.nix b/pkgs/development/python-modules/pybind11-protobuf/default.nix
index 99dcb8e5bc45..c38601de9b72 100644
--- a/pkgs/development/python-modules/pybind11-protobuf/default.nix
+++ b/pkgs/development/python-modules/pybind11-protobuf/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   cmake,
-  abseil-cpp,
+  abseil-cpp_202407, # downgrade, same reason as toplevel protobuf_29
   protobuf_29,
   pybind11,
   zlib,
@@ -31,7 +31,7 @@ buildPythonPackage {
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
-    abseil-cpp
+    abseil-cpp_202407
     protobuf_29
     pybind11
     zlib
