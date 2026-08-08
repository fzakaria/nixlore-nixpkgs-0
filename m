From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-tile: fix compilation error caused by deprecated setuptools parameter
Date: Sat, 08 Aug 2026 06:30:33 +0000
Message-ID: <550404.patch.3e4809ea51f6@nixpkgs.nixlore.dev>
In-Reply-To: <550404@nixpkgs.nixlore.dev>
References: <550404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550404/commits/3e4809ea51f6a731bb00c8600b3ddb488285cb7c
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cuda-tile/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/cuda-tile/default.nix b/pkgs/development/python-modules/cuda-tile/default.nix
index 05215d6e3f41..10cfe7e40c15 100644
--- a/pkgs/development/python-modules/cuda-tile/default.nix
+++ b/pkgs/development/python-modules/cuda-tile/default.nix
@@ -50,6 +50,13 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     substituteInPlace pyproject.toml \
       --replace-fail "setuptools==80.10.2" "setuptools"
   ''
+  # Remove deprecated parameter in setuptools
+  # https://github.com/NixOS/nixpkgs/issues/550403
+  # https://github.com/NVIDIA/cutile-python/pull/98
+  + ''
+    substituteInPlace setup.py \
+      --replace-fail "dry_run=self.dry_run" ""
+  ''
   # Otherwise fails to find libc
   # xla_ffi.cpp:(.text+0x308): undefined reference to `__stack_chk_fail'
   + ''
