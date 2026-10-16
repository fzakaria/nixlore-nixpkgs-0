From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] freebsd.mkDerivation: only apply the clang type fixup on FreeBSD
Date: Fri, 16 Oct 2026 21:07:25 +0000
Message-ID: <574986.patch.5ae1e1644f3d@nixpkgs.nixlore.dev>
In-Reply-To: <574986@nixpkgs.nixlore.dev>
References: <574986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574986/commits/5ae1e1644f3d4da69cea8c5f33b174080895e359
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-D_WCHAR_T` etc. defines stop clang's `<stddef.h>` from defining
types that FreeBSD's own headers define. When not building for FreeBSD,
the host's headers are the ones in use, and they may need clang's
definitions or share these guards. On Darwin `_WCHAR_T` is the include
guard of the SDK's `<sys/_types/_wchar_t.h>`, so `wchar_t` ended up
undefined, and `freebsd.makeMinimal` failed:

```
.../MacOSX.sdk/usr/include/stdlib.h:157:18: error: unknown type name 'wchar_t'
```

With gcc on Linux this was never applied, so only Darwin derivations
change.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../bsd/freebsd/pkgs/mkDerivation.nix          | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
index aec5608a1d2c..f6b3d27ed208 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
@@ -58,9 +58,21 @@ lib.makeOverridable (
       buildInputs = compatIfNeeded;
 
       preBuild =
-        lib.optionalString (stdenv'.hasCC && stdenv'.cc.isClang or false && attrs.clangFixup or true) ''
-          export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T_DECLARED -D_SIZE_T -Dsize_t=__SIZE_TYPE__ -D_WCHAR_T"
-        ''
+        # Keep clang's `<stddef.h>` from also defining these types, which
+        # FreeBSD's own headers define. Elsewhere the host's headers rely on
+        # clang's definitions; e.g. on Darwin, `_WCHAR_T` is also the include
+        # guard of the SDK's `<sys/_types/_wchar_t.h>`, which then leaves
+        # `wchar_t` undefined.
+        lib.optionalString
+          (
+            stdenv'.hostPlatform.isFreeBSD
+            && stdenv'.hasCC
+            && stdenv'.cc.isClang or false
+            && attrs.clangFixup or true
+          )
+          ''
+            export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T_DECLARED -D_SIZE_T -Dsize_t=__SIZE_TYPE__ -D_WCHAR_T"
+          ''
         + lib.optionalString (versionData.major == 13) ''
           export NIX_LDFLAGS="$NIX_LDFLAGS --undefined-version"
         ''
