From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dxvk: ask for the `win32` threading model via `threads`
Date: Tue, 03 Nov 2026 22:15:17 +0000
Message-ID: <582849.patch.844be6467bca@nixpkgs.nixlore.dev>
In-Reply-To: <582849@nixpkgs.nixlore.dev>
References: <582849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582849/commits/844be6467bca9884feb299d85016abecfae6d990
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than overriding the monolithic `gcc` with `threadsCross`, take
dxvk's 32- and 64-bit builds from MinGW package sets whose `threads` is
set to `null` in an overlay. Both compilers take their threading library
from there, so this keeps working if MinGW moves to `gccNGPackages`,
where `cc` takes no `threadsCross` argument.

The compiler itself is unchanged. The wrapper no longer propagates
`mcfgthreads`, which the old override left in place though the compiler
did not use it. That means this is better for GCC and GCC NG alike.
`spirv-headers` and `vulkan-headers` now come from those package sets
too, so they are built with the same toolchain as dxvk.

I would normally not use an overlay for a single package, but this is
already an "improper" package because it is wrapping two dependencies
that come from `pkgsCross`, other package sets entirely. I think it is
therefore appropriate in this case.
---
 pkgs/by-name/dx/dxvk/package.nix | 36 +++++++++++++-------------------
 1 file changed, 15 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/dx/dxvk/package.nix b/pkgs/by-name/dx/dxvk/package.nix
index 4232507ea252..fbb0669f9273 100644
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
@@ -9,36 +8,31 @@
 stdenvNoCC.mkDerivation (
   finalAttrs:
   let
+    # No threading library apart from the libc, which on MinGW means the
+    # `win32` model. With GCC NG in the cross case there are multiple packages
+    # consuming `threads` in multiple package sets spliced together, so we are
+    # best off with an overlay rather than extending scopes or overriding
+    # single packages.
     useWin32ThreadModel =
-      stdenv:
-      overrideCC stdenv (
-        stdenv.cc.override (old: {
-          cc = old.cc.override {
-            threadsCross = null;
-          };
-        })
-      );
+      pkgs:
+      pkgs.appendOverlays [
+        (final: prev: { threads = null; })
+      ];
 
-    mingw32Stdenv = useWin32ThreadModel pkgsCross.mingw32.stdenv;
-    mingwW64Stdenv = useWin32ThreadModel pkgsCross.mingwW64.stdenv;
+    pkgsMingw32 = useWin32ThreadModel pkgsCross.mingw32;
+    pkgsMingwW64 = useWin32ThreadModel pkgsCross.mingwW64;
 
     dxvk32 =
       if stdenvNoCC.hostPlatform.isDarwin then
-        pkgsCross.mingw32.dxvk_1.override {
-          stdenv = mingw32Stdenv;
-          enableMoltenVKCompat = true;
-        }
+        pkgsMingw32.dxvk_1.override { enableMoltenVKCompat = true; }
       else
-        pkgsCross.mingw32.dxvk_3.override { stdenv = mingw32Stdenv; };
+        pkgsMingw32.dxvk_3;
 
     dxvk64 =
       if stdenvNoCC.hostPlatform.isDarwin then
-        pkgsCross.mingwW64.dxvk_1.override {
-          stdenv = mingwW64Stdenv;
-          enableMoltenVKCompat = true;
-        }
+        pkgsMingwW64.dxvk_1.override { enableMoltenVKCompat = true; }
       else
-        pkgsCross.mingwW64.dxvk_3.override { stdenv = mingwW64Stdenv; };
+        pkgsMingwW64.dxvk_3;
   in
   {
     pname = "dxvk";
