From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages.cuda-tile: fix compilation error caused by deprecated setuptools parameter"
Date: Sun, 09 Aug 2026 17:38:57 +0000
Message-ID: <550856.patch.abb8a9f7e746@nixpkgs.nixlore.dev>
In-Reply-To: <550856@nixpkgs.nixlore.dev>
References: <550856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550856/commits/abb8a9f7e746c572a5cdb4066929fc9476708db4
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3e4809ea51f6a731bb00c8600b3ddb488285cb7c.

This was done in https://github.com/NixOS/nixpkgs/pull/550175 and two
PRs created a race for the same fix, ironically _causing_ a build
failure in trying to fix the build failure.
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
