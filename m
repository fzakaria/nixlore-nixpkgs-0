From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] git: set SHELL_PATH to `sh`, not `bash`
Date: Mon, 28 Sep 2026 17:43:29 +0000
Message-ID: <567961.patch.945c71b6e5d3@nixpkgs.nixlore.dev>
In-Reply-To: <567961@nixpkgs.nixlore.dev>
References: <567961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567961/commits/945c71b6e5d32f15db9c075c2798bc9d9247a31f
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

t1017, added in git v2.56.0, relies on a POSIX-compliant shell, and
specifically having a command like `echo "thing" >$path` where `$path`
contains spaces not performing word splitting.  Since Nixpkgs uses Bash
as its default shell, that means we need to invoke Bash as `sh` to
enable its POSIX-compliant mode and match upstream's expected behaviour.
---
 pkgs/by-name/gi/git/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index f20fdd8eaf3e..7da2f9faa6cb 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -29,6 +29,7 @@
   makeWrapper,
   libiconv,
   libiconvReal,
+  runtimeShellPackage,
   svnSupport ? false,
   subversionClient,
   perlSupport ? stdenv.buildPlatform == stdenv.hostPlatform,
@@ -244,8 +245,13 @@ stdenv.mkDerivation (finalAttrs: {
     "ZLIB_NG=1"
   ]
   # Git does not allow setting a shell separately for building and run-time.
-  # Therefore lets leave it at the default /bin/sh when cross-compiling
-  ++ lib.optional (stdenv.buildPlatform == stdenv.hostPlatform) "SHELL_PATH=${stdenv.shell}"
+  # Therefore lets leave it at the default /bin/sh when cross-compiling.  When
+  # compiling natively, use `sh`, not `bash`, as Git sometimes relies on
+  # POSIX-compliant behaviour that Bash only offers when invoked with that
+  # name.
+  ++ lib.optional (
+    stdenv.buildPlatform == stdenv.hostPlatform
+  ) "SHELL_PATH=${lib.getExe' runtimeShellPackage "sh"}"
   ++ (if perlSupport then [ "PERL_PATH=${perlPackages.perl}/bin/perl" ] else [ "NO_PERL=1" ])
   ++ (if pythonSupport then [ "PYTHON_PATH=${python3}/bin/python" ] else [ "NO_PYTHON=1" ])
   ++ lib.optionals stdenv.hostPlatform.isSunOS [
