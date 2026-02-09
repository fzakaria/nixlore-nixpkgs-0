From: "Rohit Singh" <Rohit1.Singh@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghc984Binary: fix build on systems with older glibc
Date: Mon, 09 Feb 2026 14:42:07 +0000
Message-ID: <488746.patch.aad5152508ca@nixpkgs.nixlore.dev>
In-Reply-To: <488746@nixpkgs.nixlore.dev>
References: <488746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488746/commits/aad5152508ca0a303a05814757769468f62c391a
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch shebangs in mk/ scripts to prevent them from using the system's
/bin/sh, which can load incompatible libraries via LD_LIBRARY_PATH.
This fixes builds on systems where the system glibc is older than what
nixpkgs dependencies require.
---
 pkgs/development/compilers/ghc/9.8.4-binary.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/compilers/ghc/9.8.4-binary.nix b/pkgs/development/compilers/ghc/9.8.4-binary.nix
index c19b35a51a61..7c2c75a3795f 100644
--- a/pkgs/development/compilers/ghc/9.8.4-binary.nix
+++ b/pkgs/development/compilers/ghc/9.8.4-binary.nix
@@ -321,6 +321,18 @@ stdenv.mkDerivation {
   # fix for `configure: error: Your linker is affected by binutils #16177`
   preConfigure = lib.optionalString stdenv.targetPlatform.isAarch32 "LD=ld.gold";
 
+  # Patch shebangs in mk/ scripts that are executed during install.
+  # Without this, they may invoke the host /bin/sh, which is impurely
+  # mounted into the build environment by Nix.
+  #
+  # When /bin/sh is pulled from the host, its entire runtime closure is used.
+  # If that shell was built against an older glibc than the one in the sandbox,
+  # LD_LIBRARY_PATH can cause it to load incompatible libraries, resulting in
+  # glibc version mismatches
+  postConfigure = ''
+    patchShebangs mk/
+  '';
+
   # GHC has a patched config.sub and bindists' platforms should always work
   dontUpdateAutotoolsGnuConfigScripts = true;
 
