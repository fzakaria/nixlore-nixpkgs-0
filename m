From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CuboCore.libcprime: fix against cmake-4
Date: Sat, 11 Oct 2025 11:59:10 +0000
Message-ID: <450976.patch.7aa148c41d70@nixpkgs.nixlore.dev>
In-Reply-To: <450976@nixpkgs.nixlore.dev>
References: <450976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450976/commits/7aa148c41d70a194388b1be06a3c096e3399f11d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails as https://hydra.nixos.org/build/309809196:

  CMake Error at CMakeLists.txt:2 (cmake_minimum_required):
    Compatibility with CMake < 3.5 has been removed from CMake.
---
 .../misc/cubocore-packages/libcprime/default.nix          | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/misc/cubocore-packages/libcprime/default.nix b/pkgs/applications/misc/cubocore-packages/libcprime/default.nix
index 28f426b274b1..7bfde551bb3d 100644
--- a/pkgs/applications/misc/cubocore-packages/libcprime/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/libcprime/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   libnotify,
   cmake,
   ninja,
@@ -21,6 +22,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./0001-fix-application-dirs.patch
+
+    # cmake-4 support
+    (fetchpatch {
+      name = "cmake-4.patch";
+      url = "https://gitlab.com/cubocore/libcprime/-/commit/505931e9634d1b55ea97bdaa0f68dcd51faaea39.patch";
+      hash = "sha256-toWG78tW6qOETTMb63/WtSyIiGkJ00RlPyGTqrWPnLY=";
+    })
   ];
 
   nativeBuildInputs = [
