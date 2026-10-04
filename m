From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages.clang: move remaining Python scripts to the python output
Date: Sun, 04 Oct 2026 23:50:07 +0000
Message-ID: <570320.patch.7a7cadc180c2@nixpkgs.nixlore.dev>
In-Reply-To: <570320@nixpkgs.nixlore.dev>
References: <570320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570320/commits/7a7cadc180c268087155317cb671e788f91324ea
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary to keep Python out of the Darwin stdnev closure.
---
 pkgs/development/compilers/llvm/common/clang/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 21c6f7f17c54..8b790412390b 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -181,7 +181,7 @@ stdenv.mkDerivation (
       mkdir -p $python/bin $python/share/clang/
     ''
     + ''
-      mv $out/bin/{git-clang-format,scan-view} $python/bin
+      mv $out/bin/{analyze-build,git-clang-format,hmaptool,intercept-build,run-clang-tidy,scan-build-py,scan-view} $python/bin
       if [ -e $out/bin/set-xcode-analyzer ]; then
         mv $out/bin/set-xcode-analyzer $python/bin
       fi
