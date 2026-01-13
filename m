From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb: fix build with `hostCpuOnly = true`
Date: Tue, 13 Jan 2026 17:56:25 +0000
Message-ID: <479763.patch.f1f26197f6f3@nixpkgs.nixlore.dev>
In-Reply-To: <479763@nixpkgs.nixlore.dev>
References: <479763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479763/commits/f1f26197f6f33a238ef32dd0f08858aa5e39bb82
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- change `--enable-targets=all` flag from `enableFeature`
back to `optional` string.

Current `enableFeature` flag with `hostCpuOnly = true` changes to
incorrect `--disable-targets=all` and build fails in `configurePhase`

Related to `gdb` refactor where flag changed to `enableFeature`:
https://github.com/NixOS/nixpkgs/commit/51d5cc87917458313c05c965e1c0520cfaf721a1

Fixes build failure of `gdbHostCpuOnly`:
```
configure flags:
--prefix=/nix/store/iwqsff7npq7pxw9nhzcmlr3qzv6fkx4s-gdb-host-cpu-only-17.1
--program-prefix= --enable-werror --enable-64-bit-bfd
--disable-install-libbfd --enable-tui --with-curses --disable-shared
--enable-static --with-system-readline --with-system-zlib --with-expat
--with-libexpat-prefix=/nix/store/6vwhdd1hzqdx5v1z1p5g5n8z5ljvna6f-expat-2.7.3-dev
--with-gmp=/nix/store/fy6kfb982l4aalzlj00fzdmy1i481pjj-gmp-with-cxx-6.3.0-dev
--with-mpfr=/nix/store/g3p48clv29ck5mmhj5qkq6f5yww3kfb6-mpfr-4.2.2-dev
--with-python --without-guile --disable-sim --disable-ubsan
--with-system-gdbinit=/etc/gdb/gdbinit
--with-system-gdbinit-dir=/etc/gdb/gdbinit.d
--with-auto-load-safe-path=\$debugdir:\$datadir/auto-load:/nix/store/j2kgllgds4w7na8zqv1msi0mpvpjxda8-gcc-15.2.0-lib
--with-debuginfod --enable-nls --disable-targets=all
--enable-inprocess-agent --build=x86_64-unknown-linux-gnu
--host=x86_64-unknown-linux-gnu --target=x86_64-unknown-linux-gnu
configure: error: invalid feature name: targets=all
```
---
 pkgs/by-name/gd/gdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
index 8c2aa60df23b..263443259f35 100644
--- a/pkgs/by-name/gd/gdb/package.nix
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -181,7 +181,7 @@ stdenv.mkDerivation (finalAttrs: {
     (withFeatureAs true "auto-load-safe-path" (builtins.concatStringsSep ":" safePaths))
     (withFeature enableDebuginfod "debuginfod")
     (enableFeature (!stdenv.hostPlatform.isMusl) "nls")
-    (enableFeature (!hostCpuOnly) "targets=all")
+    (optional (!hostCpuOnly) "--enable-targets=all")
     (enableFeature (!stdenv.hostPlatform.isStatic) "inprocess-agent")
   ]
   # Workaround for Apple Silicon, "--target" must be "faked", see eg: https://github.com/Homebrew/homebrew-core/pull/209753
