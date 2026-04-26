From: "dz" <dzmitry@lahoda.pro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] triton-llvm: fix libpfm on aarch64
Date: Sun, 26 Apr 2026 16:41:28 +0000
Message-ID: <513735.patch.8448ce8fcfb9@nixpkgs.nixlore.dev>
In-Reply-To: <513735@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735/commits/8448ce8fcfb9e7129dc3368237cdb95f83056b6c
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/triton-llvm/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/triton-llvm/package.nix b/pkgs/by-name/tr/triton-llvm/package.nix
index 1ede101acda8..843320d1b5e7 100644
--- a/pkgs/by-name/tr/triton-llvm/package.nix
+++ b/pkgs/by-name/tr/triton-llvm/package.nix
@@ -23,6 +23,8 @@
   buildDocs ? true,
   buildMan ? true,
   buildTests ? true,
+  # see llvm derivation
+  enablePFM ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAarch,
   llvmTargetsToBuild ? [ "NATIVE" ], # "NATIVE" resolves into x86 or aarch64 depending on stdenv
   llvmProjectsToBuild ? [
     # Required for building triton>=3.5.0
@@ -108,9 +110,9 @@ stdenv.mkDerivation (finalAttrs: {
     libxcrypt
     libedit
     libffi
-    libpfm
     mpfr
-  ];
+  ]
+  ++ lib.optionals enablePFM [ libpfm ];
 
   propagatedBuildInputs = [
     zlib
