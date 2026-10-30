From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.libcxx: use private ::__nix ABI namespace
Date: Fri, 30 Oct 2026 02:35:49 +0000
Message-ID: <580779.patch.1373aaa2b07b@nixpkgs.nixlore.dev>
In-Reply-To: <580779@nixpkgs.nixlore.dev>
References: <580779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580779/commits/1373aaa2b07bbde775670393415103ecd3d9471c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM 19 can bind its weak std::__1 streambuf constructor to macOS
libc++, then crash while reading its locale. LLVM 20 happens to avoid
the crash after: https://github.com/llvm/llvm-project/pull/123379

That avoids the crash accidentally. Other symbols can still collide with
macOS libc++. The switch to system libc++ was itself prompted by symbol
leakage: https://github.com/NixOS/nixpkgs/pull/398727

This patch gives llvmPackages.libcxx its own ::__nix namespace.
---
 pkgs/development/compilers/llvm/common/libcxx/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
index 0273026d0e81..2a0f1dd75277 100644
--- a/pkgs/development/compilers/llvm/common/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/common/libcxx/default.nix
@@ -55,6 +55,10 @@ let
     # https://github.com/llvm/llvm-project/issues/55245
     (lib.cmakeBool "LIBCXX_ENABLE_STATIC_ABI_LIBRARY" stdenv.hostPlatform.isWindows)
   ]
+  # Avoid symbol clashes with macOS libc++.
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "LIBCXX_ABI_NAMESPACE" "__nix")
+  ]
   ++ lib.optionals (cxxabi == null) [
     # Include libc++abi symbols within libc++.a for static linking libc++;
     # dynamic linking includes them through libc++.so being a linker script
