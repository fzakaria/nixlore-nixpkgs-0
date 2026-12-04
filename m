From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] windows.pthreads: fix build with LLVM
Date: Fri, 04 Dec 2026 15:37:19 +0000
Message-ID: <597544.patch.7fcc60b1fb47@nixpkgs.nixlore.dev>
In-Reply-To: <597544@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544/commits/7fcc60b1fb4715aff505ea9039bc3ce1ead157da
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM’s `windres` is not wrapped, so it needs the path to MinGW’s headers
added explicitly. Otherwise, it can’t find `winver.h`.
---
 pkgs/os-specific/windows/mingw-w64/pthreads.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/windows/mingw-w64/pthreads.nix b/pkgs/os-specific/windows/mingw-w64/pthreads.nix
index 4e3961c407d0..6802db73e019 100644
--- a/pkgs/os-specific/windows/mingw-w64/pthreads.nix
+++ b/pkgs/os-specific/windows/mingw-w64/pthreads.nix
@@ -13,6 +13,11 @@ stdenv.mkDerivation {
 
   configureFlags = [ (lib.enableFeature withStatic "static") ];
 
+  env = lib.optionalAttrs (stdenv.hostPlatform.useLLVM or false) {
+    # LLVM’s windres does not automatically pick up the libc path from the wrapped compiler.
+    RCFLAGS = "--include-dir=${lib.getInclude stdenv.cc.libc}/include";
+  };
+
   preConfigure = ''
     cd mingw-w64-libraries/winpthreads
   '';
