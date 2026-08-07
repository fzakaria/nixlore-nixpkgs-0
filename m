From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-tile: fix build with newer python
Date: Fri, 07 Aug 2026 13:04:00 +0000
Message-ID: <550175.patch.42a2bdd3bf49@nixpkgs.nixlore.dev>
In-Reply-To: <550175@nixpkgs.nixlore.dev>
References: <550175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550175/commits/42a2bdd3bf49948556cd974631943eeed7269d1f
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

distutils is gone, and while newer setuptools has a shim for
distutils.file_util.copy_file, it does not support the dry_run arg, so
remove as it seems not to be utilized here anyway.
---
 pkgs/development/python-modules/cuda-tile/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cuda-tile/default.nix b/pkgs/development/python-modules/cuda-tile/default.nix
index 05215d6e3f41..639f44217785 100644
--- a/pkgs/development/python-modules/cuda-tile/default.nix
+++ b/pkgs/development/python-modules/cuda-tile/default.nix
@@ -49,6 +49,8 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "setuptools==80.10.2" "setuptools"
+    substituteInPlace setup.py \
+      --replace-fail ' dry_run=self.dry_run)' ' )'
   ''
   # Otherwise fails to find libc
   # xla_ffi.cpp:(.text+0x308): undefined reference to `__stack_chk_fail'
