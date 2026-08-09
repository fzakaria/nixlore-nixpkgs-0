From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages.cuda-tile: fix compilation error caused by deprecated setuptools parameter"
Date: Sun, 09 Aug 2026 17:33:53 +0000
Message-ID: <550854.patch.727ef0417e9c@nixpkgs.nixlore.dev>
In-Reply-To: <550854@nixpkgs.nixlore.dev>
References: <550854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550854/commits/727ef0417e9c138a6bcfcfe1f0de0b17151d3261
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cuda-tile/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-tile/default.nix b/pkgs/development/python-modules/cuda-tile/default.nix
index 010e3175b2c2..639f44217785 100644
--- a/pkgs/development/python-modules/cuda-tile/default.nix
+++ b/pkgs/development/python-modules/cuda-tile/default.nix
@@ -52,13 +52,6 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     substituteInPlace setup.py \
       --replace-fail ' dry_run=self.dry_run)' ' )'
   ''
-  # Remove deprecated parameter in setuptools
-  # https://github.com/NixOS/nixpkgs/issues/550403
-  # https://github.com/NVIDIA/cutile-python/pull/98
-  + ''
-    substituteInPlace setup.py \
-      --replace-fail "dry_run=self.dry_run" ""
-  ''
   # Otherwise fails to find libc
   # xla_ffi.cpp:(.text+0x308): undefined reference to `__stack_chk_fail'
   + ''
