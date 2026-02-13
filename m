From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libultrahdr: Fix RISCV cross-compile
Date: Fri, 13 Feb 2026 19:09:14 +0000
Message-ID: <490193.patch.9f40fce7a824@nixpkgs.nixlore.dev>
In-Reply-To: <490193@nixpkgs.nixlore.dev>
References: <490193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490193/commits/9f40fce7a824a0ceed70167c0d210aed9350387e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d2e35ec950601685c7308665ec7da6b835ccdce1)
---
 pkgs/by-name/li/libultrahdr/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libultrahdr/package.nix b/pkgs/by-name/li/libultrahdr/package.nix
index 4bf5fa1563a9..db1689e107f8 100644
--- a/pkgs/by-name/li/libultrahdr/package.nix
+++ b/pkgs/by-name/li/libultrahdr/package.nix
@@ -48,14 +48,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "UHDR_BUILD_TESTS" true)
+    # Build disables install target in cross-compilation mode so
+    # cross-compilation would fail on NixOS. Force flag to false.
+    # See https://github.com/google/libultrahdr/blob/8cbc983d2f6c2171af5cbcdb8801102f83fe92ab/CMakeLists.txt#L153
+    (lib.cmakeBool "CMAKE_CROSSCOMPILING" false)
   ];
 
   nativeBuildInputs = [
     cmake
     ninja
     pkg-config
-    libjpeg
+  ];
+
+  buildInputs = [
     gtest
+    libjpeg
   ];
 
   nativeCheckInputs = [
