From: "gen740" <54583542+gen740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cc-wrapper: add -B libcxx/lib to libcxx-cxxflags for LLVM libc++
Date: Tue, 28 Apr 2026 06:06:03 +0000
Message-ID: <514323.patch.96d91dc24a86@nixpkgs.nixlore.dev>
In-Reply-To: <514323@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323/commits/96d91dc24a86934dc1d5f790ec5cfddc3df31af1
X-GitHub-Login: gen740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add -B${getLib libcxx}/lib to libcxx-cxxflags when using LLVM's
libc++ to ensure the compiler can find the library and its resources.
---
 pkgs/build-support/cc-wrapper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 808fe5db2780..8576ad7d9d14 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -770,6 +770,7 @@ stdenvNoCC.mkDerivation {
     ''
     + optionalString (libcxx.isLLVM or false) ''
       include -cxx-isystem "${getDev libcxx}/include/c++/v1" >> $out/nix-support/libcxx-cxxflags
+      echo "-B${getLib libcxx}/lib" >> $out/nix-support/libcxx-cxxflags
       echo "-stdlib=libc++" >> $out/nix-support/libcxx-ldflags
     ''
     # GCC NG friendly libc++
