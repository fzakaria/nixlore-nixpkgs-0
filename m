From: "Username404-59" <w.iron.zombie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zluda: use system sqlite & zstd
Date: Mon, 09 Nov 2026 02:42:54 +0000
Message-ID: <585234.patch.f3c6fb512b1d@nixpkgs.nixlore.dev>
In-Reply-To: <585234@nixpkgs.nixlore.dev>
References: <585234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585234/commits/f3c6fb512b1d438b1c9c0fb78b1fbd62a65fc717
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zl/zluda/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/zl/zluda/package.nix b/pkgs/by-name/zl/zluda/package.nix
index 1036e687465d..eba3ea841d5e 100644
--- a/pkgs/by-name/zl/zluda/package.nix
+++ b/pkgs/by-name/zl/zluda/package.nix
@@ -2,12 +2,15 @@
   lib,
   fetchFromGitHub,
   rocmPackages,
+  pkg-config,
   python3,
   cargo,
   rustc,
   cmake,
   clang,
+  sqlite,
   zlib,
+  zstd,
   libxml2,
   libedit,
   rustPlatform,
@@ -38,12 +41,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rocmPackages.hipblaslt
     rocmPackages.rocm-cmake
     rocmPackages.hipfft
+    sqlite
     zlib
+    zstd
     libxml2
     libedit
   ];
 
   nativeBuildInputs = [
+    pkg-config
     python3
     cargo
     rustc
