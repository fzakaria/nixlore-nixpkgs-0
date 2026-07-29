From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cling: use cmakeBuildType instead of explicit -D
Date: Wed, 29 Jul 2026 14:21:18 +0000
Message-ID: <547102.patch.7cc3bb2d2794@nixpkgs.nixlore.dev>
In-Reply-To: <547102@nixpkgs.nixlore.dev>
References: <547102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547102/commits/7cc3bb2d27943f402b6e01236e30178185955e3b
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: https://github.com/NixOS/nixpkgs/issues/427019
Ref: https://nixos.org/manual/nixpkgs/stable/#cmake-build-type
---
 pkgs/by-name/cl/cling/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cl/cling/package.nix b/pkgs/by-name/cl/cling/package.nix
index 9b413ce677a6..f6a0f6626e34 100644
--- a/pkgs/by-name/cl/cling/package.nix
+++ b/pkgs/by-name/cl/cling/package.nix
@@ -79,6 +79,8 @@ let
 
     strictDeps = true;
 
+    cmakeBuildType = if debug then "Debug" else "Release";
+
     cmakeFlags = [
       "-DLLVM_EXTERNAL_PROJECTS=cling"
       "-DLLVM_EXTERNAL_CLING_SOURCE_DIR=../../cling-source"
@@ -87,12 +89,6 @@ let
       "-DLLVM_INCLUDE_TESTS=OFF"
       "-DLLVM_ENABLE_RTTI=ON"
     ]
-    ++ lib.optionals (!debug) [
-      "-DCMAKE_BUILD_TYPE=Release"
-    ]
-    ++ lib.optionals debug [
-      "-DCMAKE_BUILD_TYPE=Debug"
-    ]
     ++ lib.optionals useLLVMLibcxx [
       "-DLLVM_ENABLE_LIBCXX=ON"
       "-DLLVM_ENABLE_LIBCXXABI=ON"
