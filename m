From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.ghc: bypass cc-wrapper for assembler
Date: Fri, 13 Feb 2026 09:33:22 +0000
Message-ID: <490055.patch.7602e4884333@nixpkgs.nixlore.dev>
In-Reply-To: <490055@nixpkgs.nixlore.dev>
References: <490055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490055/commits/7602e4884333c7ae0a08551b7758250ce91baf56
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Point GHC's assembler setting directly at the unwrapped compiler binary,
bypassing the cc-wrapper. The cc-wrapper adds ~20ms overhead per
invocation for flag processing (hardening, include paths, library paths)
that is irrelevant when assembling .s files

This saves around 20ms for each module GHC compiles.
---
 pkgs/development/compilers/ghc/common-hadrian.nix | 15 ++++++++++++++-
 .../ghc/ghc-settings-separate-assembler.patch     |  9 +++++++++
 2 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/ghc/ghc-settings-separate-assembler.patch

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index b54a53be8fd6..bf9da507f6c9 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -315,7 +315,11 @@
       # Fix docs build with Sphinx >= 9 https://gitlab.haskell.org/ghc/ghc/-/issues/26810
       ++ [ ./ghc-9.6-or-later-docs-sphinx-9.patch ]
 
-      ++ (import ./common-llvm-patches.nix { inherit lib version fetchpatch; });
+      ++ (import ./common-llvm-patches.nix { inherit lib version fetchpatch; })
+      # Allow configuring a separate assembler via an optional "assembler command"
+      # settings key in the GHC settings file, falling back to the C compiler.
+      # This is used to bypass the cc-wrapper for assembly (see postInstall).
+      ++ [ ./ghc-settings-separate-assembler.patch ];
 
     stdenv = stdenvNoCC;
   },
@@ -856,6 +860,15 @@ stdenv.mkDerivation (
         "ar command" "${toolPath "ar" installCC}" \
         "ranlib command" "${toolPath "ranlib" installCC}"
     ''
+    # Point the assembler directly at the unwrapped compiler binary, bypassing the
+    # cc-wrapper. The cc-wrapper adds ~20ms overhead per invocation for flag
+    # processing (hardening, include paths, library paths) that is irrelevant when
+    # assembling .s files. Both clang (integrated assembler) and gcc (--with-as
+    # baked in at build time) work without the wrapper for assembly.
+    + ''
+      ghc-settings-edit "$settingsFile" \
+        "assembler command" "${getToolExe installCC.cc (if installCC.isClang then "clang" else "gcc")}"
+    ''
     + lib.optionalString (stdenv.targetPlatform.linker == "cctools") ''
       ghc-settings-edit "$settingsFile" \
         "otool command" "${toolPath "otool" installCC}" \
diff --git a/pkgs/development/compilers/ghc/ghc-settings-separate-assembler.patch b/pkgs/development/compilers/ghc/ghc-settings-separate-assembler.patch
new file mode 100644
index 000000000000..963e93f2cb7e
--- /dev/null
+++ b/pkgs/development/compilers/ghc/ghc-settings-separate-assembler.patch
@@ -0,0 +1,9 @@
+--- a/compiler/GHC/Settings/IO.hs
++++ b/compiler/GHC/Settings/IO.hs
+@@ -156,1 +156,5 @@
+-  let   as_prog  = cc_prog
++  let   as_prog  =
++          case getRawFilePathSetting (escapeArg top_dir)
++                 settingsFile mySettings "assembler command" of
++            Right v -> v
++            Left _  -> cc_prog
