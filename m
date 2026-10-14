From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dxvk: ask for the `win32` threading model via `threads`
Date: Wed, 14 Oct 2026 12:22:33 +0000
Message-ID: <573992.patch.cfd90372cb72@nixpkgs.nixlore.dev>
In-Reply-To: <573992@nixpkgs.nixlore.dev>
References: <573992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573992/commits/cfd90372cb72bd04eaf360955db6b3ab225fedb3
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than overriding the monolithic `gcc` with `threadsCross`, set the
package set's `threads` to `null` in an overlay. Both compilers take
their threading library from there, so this keeps working if MinGW
moves to `gccNGPackages`, where `cc` takes no `threadsCross` argument.

The compiler itself is unchanged. The wrapper no longer propagates
`mcfgthreads`, which the old override left in place though the compiler
did not use it.
---
 pkgs/by-name/dx/dxvk/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/dx/dxvk/package.nix b/pkgs/by-name/dx/dxvk/package.nix
index 4232507ea252..b795fcd8a745 100644
--- a/pkgs/by-name/dx/dxvk/package.nix
+++ b/pkgs/by-name/dx/dxvk/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenvNoCC,
-  overrideCC,
   pkgsCross,
   bash,
 }:
@@ -9,18 +8,13 @@
 stdenvNoCC.mkDerivation (
   finalAttrs:
   let
-    useWin32ThreadModel =
-      stdenv:
-      overrideCC stdenv (
-        stdenv.cc.override (old: {
-          cc = old.cc.override {
-            threadsCross = null;
-          };
-        })
-      );
+    # No threading library apart from the libc, which on MinGW means the
+    # `win32` model. The compiler is built for the package set it targets, so
+    # this has to be an overlay rather than an override of one package.
+    useWin32ThreadModel = pkgs: (pkgs.appendOverlays [ (final: prev: { threads = null; }) ]).stdenv;
 
-    mingw32Stdenv = useWin32ThreadModel pkgsCross.mingw32.stdenv;
-    mingwW64Stdenv = useWin32ThreadModel pkgsCross.mingwW64.stdenv;
+    mingw32Stdenv = useWin32ThreadModel pkgsCross.mingw32;
+    mingwW64Stdenv = useWin32ThreadModel pkgsCross.mingwW64;
 
     dxvk32 =
       if stdenvNoCC.hostPlatform.isDarwin then
