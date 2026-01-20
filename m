From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibcLocales{,Utf8}: signal availability via `meta.platforms`, not `null`
Date: Tue, 20 Jan 2026 03:49:23 +0000
Message-ID: <481844.c3770912656@nixpkgs.nixlore.dev>
In-Reply-To: <481844@nixpkgs.nixlore.dev>
References: <481844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481844#issuecomment-3770912656
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the core of the changes are this; everything else is fixing up the consumers:
```diff
diff --git pkgs/top-level/all-packages.nix pkgs/top-level/all-packages.nix
index 18999d08e654..34bb5c9dce32 100644
--- pkgs/top-level/all-packages.nix
+++ pkgs/top-level/all-packages.nix
@@ -6897,34 +6897,25 @@ with pkgs;
     lib.optionalAttrs (stdenv.hostPlatform.isMinGW && !(stdenv.hostPlatform.useLLVM or false))
       {
         # other possible values: win32 or posix
         model = "mcf";
         # For win32 or posix set this to null
         package = windows.mcfgthreads;
       };

-  # Only supported on Linux and only on glibc
-  glibcLocales =
-    if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu then
-      callPackage ../development/libraries/glibc/locales.nix {
-        stdenv = if (!stdenv.cc.isGNU) then gccStdenv else stdenv;
-        withLinuxHeaders = !stdenv.cc.isGNU;
-      }
-    else
-      null;
-  glibcLocalesUtf8 =
-    if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu then
-      callPackage ../development/libraries/glibc/locales.nix {
-        stdenv = if (!stdenv.cc.isGNU) then gccStdenv else stdenv;
-        withLinuxHeaders = !stdenv.cc.isGNU;
-        allLocales = false;
-      }
-    else
-      null;
+  glibcLocales = callPackage ../development/libraries/glibc/locales.nix {
+    stdenv = if (!stdenv.cc.isGNU) then gccStdenv else stdenv;
+    withLinuxHeaders = !stdenv.cc.isGNU;
+  };
+  glibcLocalesUtf8 = callPackage ../development/libraries/glibc/locales.nix {
+    stdenv = if (!stdenv.cc.isGNU) then gccStdenv else stdenv;
+    withLinuxHeaders = !stdenv.cc.isGNU;
+    allLocales = false;
+  };

   glibcInfo = callPackage ../development/libraries/glibc/info.nix { };

   glibc_multi = callPackage ../development/libraries/glibc/multi.nix {
     # The buildPackages is required for cross-compilation. The pkgsi686Linux set
     # has target and host always set to the same value based on target platform
     # of the current set. We need host to be same as build to correctly get i686
     # variant of glibc.

diff --git pkgs/development/libraries/glibc/locales.nix pkgs/development/libraries/glibc/locales.nix
index 98f04f22dbcd..abfa55c3b108 100644
--- pkgs/development/libraries/glibc/locales.nix
+++ pkgs/development/libraries/glibc/locales.nix
@@ -99,11 +99,14 @@
         cp -v "$TMPDIR/$NIX_STORE/"*"/lib/locale/locale-archive" "$out/lib/locale"
         cp -v ../glibc-2*/localedata/SUPPORTED "$out/share/i18n/SUPPORTED"
       '';

       setupHook = writeText "locales-setup-hook.sh" ''
         export LOCALE_ARCHIVE=@out@/lib/locale/locale-archive
       '';

-      meta.description = "Locale information for the GNU C Library";
+      meta = {
+        description = "Locale information for the GNU C Library";
+        platforms = with lib.systems.inspect; patternLogicalAnd patterns.isLinux patterns.isGnu;
+      };
     }
   )

```
