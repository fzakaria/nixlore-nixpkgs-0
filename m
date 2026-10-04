From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages.clang: drop the Perl version of scan-build
Date: Sun, 04 Oct 2026 23:50:06 +0000
Message-ID: <570320.patch.3129b95d7d23@nixpkgs.nixlore.dev>
In-Reply-To: <570320@nixpkgs.nixlore.dev>
References: <570320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570320/commits/3129b95d7d2374454ee4cdf13557bc6148083b76
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from causing problems with the Darwin bootstrap due to not being
in allowed requisites, the Perl implementation expects to find some of
its commands in `libexec` relative to its location, but `libexec` is in
the lib output of Clang. It probably doesn’t even work.
---
 pkgs/development/compilers/llvm/common/clang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index fd2e4e6ec81b..21c6f7f17c54 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -12,7 +12,6 @@
   release_version,
   version,
   python3,
-  perl,
   buildLlvmPackages,
   fixDarwinDylibNames,
   enableManpages ? false,
@@ -114,7 +113,6 @@ stdenv.mkDerivation (
       libxml2
       libllvm
       python3
-      perl
     ];
 
     strictDeps = true;
@@ -188,6 +186,8 @@ stdenv.mkDerivation (
         mv $out/bin/set-xcode-analyzer $python/bin
       fi
       mv $out/share/clang/*.py $python/share/clang
+      # Delete the Perl implementation of scan-build. It doesn’t even work when libexec is in a separate output.
+      rm -rf $out/bin/scan-build $lib/libexec
     ''
     + lib.optionalString (lib.versionOlder release_version "22") ''
       rm $out/bin/c-index-test
