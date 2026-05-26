From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] directx-shader-compiler: Fix on Darwin
Date: Tue, 26 May 2026 22:29:08 +0000
Message-ID: <524614.patch.2c2e2505b9ce@nixpkgs.nixlore.dev>
In-Reply-To: <524614@nixpkgs.nixlore.dev>
References: <524614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524614/commits/2c2e2505b9ce98b91b8c0afd2028748a115a5749
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiling is broken on newer libc++ versions like used on Darwin. There
is an upstream issue with a merged patch:
https://github.com/microsoft/DirectXShaderCompiler/pull/8307. We apply
the patch to fix building on Darwin.

Co-authored-by: Sebastian Neubauer <sebastian.neubauer@amd.com>
---
 pkgs/by-name/di/directx-shader-compiler/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/di/directx-shader-compiler/package.nix b/pkgs/by-name/di/directx-shader-compiler/package.nix
index 3a1b7114816b..2b14ca9771f7 100644
--- a/pkgs/by-name/di/directx-shader-compiler/package.nix
+++ b/pkgs/by-name/di/directx-shader-compiler/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   ninja,
   python3,
@@ -27,6 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/microsoft/DirectXShaderCompiler/commit/bacbfaa6600f602df5cc33632c2b08d1404c0319.diff";
+      hash = "sha256-ayNmToqXifxoe/Yj4PlGe9RoKlXKn9zXELAkfP5HY/E=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     git
