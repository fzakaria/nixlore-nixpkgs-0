From: "Ross Carter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpc: Split output derivation
Date: Thu, 22 Oct 2026 20:18:55 +0000
Message-ID: <577522.patch.e40edc8e1fb5@nixpkgs.nixlore.dev>
In-Reply-To: <577522@nixpkgs.nixlore.dev>
References: <577522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577522/commits/e40edc8e1fb59b572d9393799f8dd57712f9c948
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/gr/grpc/package.nix b/pkgs/by-name/gr/grpc/package.nix
index b6768dcf1854..865e0d8214d1 100644
--- a/pkgs/by-name/gr/grpc/package.nix
+++ b/pkgs/by-name/gr/grpc/package.nix
@@ -51,6 +51,11 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -109,6 +114,13 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '-msse2' ""
   '';
 
+  postInstall = ''
+    substituteInPlace \
+      $out/lib/cmake/grpc/gRPCTargets-release.cmake \
+      $out/lib/cmake/grpc/gRPCPluginTargets-release.cmake \
+      --replace-fail "\''${_IMPORT_PREFIX}" "$out"
+  '';
+
   # When natively compiling, grpc_cpp_plugin is executed from the build directory,
   # needing to load dynamic libraries from the build directory, so we set
   # LD_LIBRARY_PATH to enable this. When cross compiling we need to avoid this,
