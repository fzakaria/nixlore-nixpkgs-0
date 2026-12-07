From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtorch-bin: rewrite every libomp reference on darwin
Date: Mon, 07 Dec 2026 20:28:26 +0000
Message-ID: <598913.patch.e4ddf1a524f6@nixpkgs.nixlore.dev>
In-Reply-To: <598913@nixpkgs.nixlore.dev>
References: <598913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598913/commits/e4ddf1a524f6045e069d02e6004ba972928de907
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/by-name/li/libtorch-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libtorch-bin/package.nix b/pkgs/by-name/li/libtorch-bin/package.nix
index ac54b6eb455e..ae053291fe19 100644
--- a/pkgs/by-name/li/libtorch-bin/package.nix
+++ b/pkgs/by-name/li/libtorch-bin/package.nix
@@ -95,9 +95,9 @@ stdenv.mkDerivation {
           otool -L $f
       done
       for f in $out/lib/*.dylib; do
-        if otool -L $f | grep "@rpath/libomp.dylib" >& /dev/null; then
-          install_name_tool -change "@rpath/libomp.dylib" ${llvmPackages.openmp}/lib/libomp.dylib $f
-        fi
+        for omp in $(otool -L "$f" | awk '/libomp\.dylib/ { print $1 }'); do
+          install_name_tool -change "$omp" ${llvmPackages.openmp}/lib/libomp.dylib "$f"
+        done
         install_name_tool -id $out/lib/$(basename $f) $f || true
         for rpath in $(otool -L $f | grep rpath | awk '{print $1}');do
           install_name_tool -change $rpath $out/lib/$(basename $rpath) $f
