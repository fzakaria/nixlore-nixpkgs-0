From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/stdenv/linux: init native LLVM
Date: Thu, 20 Nov 2025 07:04:37 +0000
Message-ID: <463395.patch.f0c1c1f8e038@nixpkgs.nixlore.dev>
In-Reply-To: <463395@nixpkgs.nixlore.dev>
References: <463395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463395/commits/f0c1c1f8e038b283d5d1f322b90e3837f9827744
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/default.nix | 208 ++++++++++++++++++++++++++--------
 1 file changed, 159 insertions(+), 49 deletions(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index db487327d959..f1712a400a58 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -172,6 +172,12 @@ let
       name,
       overrides ? (self: super: { }),
       extraNativeBuildInputs ? [ ],
+      fetchurlBootFunc ?
+        thisStdenv:
+        import ../../build-support/fetchurl/boot.nix {
+          inherit system;
+          inherit (config) rewriteURL;
+        },
     }:
 
     let
@@ -191,10 +197,7 @@ let
         shell = "${bootstrapTools}/bin/bash";
         initialPath = [ bootstrapTools ];
 
-        fetchurlBoot = import ../../build-support/fetchurl/boot.nix {
-          inherit system;
-          inherit (config) rewriteURL;
-        };
+        fetchurlBoot = fetchurlBootFunc thisStdenv;
 
         cc =
           if prevStage.gcc-unwrapped == null then
@@ -236,6 +239,8 @@ let
       stdenv = thisStdenv;
     };
 
+  llvmVersion = "21"; # This needs to be updated when the default LLVM version is changed.
+
 in
 assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
 [
@@ -656,6 +661,15 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                     ;
                 };
               });
+        }
+        // lib.optionalAttrs (localSystem.useLLVM) {
+          # Prevent eval issue
+          cmake = self.cmakeMinimal;
+
+          curl = self.curlMinimal.override {
+            # Prevent eval issue
+            brotliSupport = false;
+          };
         };
       extraNativeBuildInputs = [
         prevStage.patchelf
@@ -681,51 +695,83 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
     stageFun prevStage {
       name = "bootstrap-stage4";
 
-      overrides = self: super: {
-        # Zlib has to be inherited and not rebuilt in this stage,
-        # because gcc (since JAR support) already depends on zlib, and
-        # then if we already have a zlib we want to use that for the
-        # other purposes (binutils and top-level pkgs) too.
-        inherit (prevStage)
-          gettext
-          gnum4
-          bison
-          perl
-          texinfo
-          zlib
-          linuxHeaders
-          libidn2
-          libunistring
-          ;
-        ${localSystem.libc} = prevStage.${localSystem.libc};
-        # Since this is the first fresh build of binutils since stage2, our own runtimeShell will be used.
-        binutils = super.binutils.override {
-          # Build expand-response-params with last stage like below
-          inherit (prevStage) expand-response-params;
-        };
-
-        # To allow users' overrides inhibit dependencies too heavy for
-        # bootstrap, like guile: https://github.com/NixOS/nixpkgs/issues/181188
-        gnumake = super.gnumake.override { inBootstrap = true; };
+      fetchurlBootFunc =
+        thisStdenv:
+        if localSystem.useLLVM then
+          import ../../build-support/fetchurl {
+            inherit lib;
+            stdenvNoCC = prevStage.ccWrapperStdenv or thisStdenv;
+            inherit (prevStage) curl;
+            inherit (config) hashedMirrors rewriteURL;
+          }
+        else
+          import ../../build-support/fetchurl/boot.nix {
+            inherit system;
+            inherit (config) rewriteURL;
+          };
 
-        gcc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
-          nativeTools = false;
-          nativeLibc = false;
-          isGNU = true;
-          inherit (prevStage) expand-response-params;
-          cc = prevStage.gcc-unwrapped;
-          bintools = self.binutils;
-          inherit lib;
-          inherit (self)
-            stdenvNoCC
-            coreutils
-            gnugrep
-            runtimeShell
-            libc
+      overrides =
+        self: super:
+        {
+          # Zlib has to be inherited and not rebuilt in this stage,
+          # because gcc (since JAR support) already depends on zlib, and
+          # then if we already have a zlib we want to use that for the
+          # other purposes (binutils and top-level pkgs) too.
+          inherit (prevStage)
+            gettext
+            gnum4
+            bison
+            perl
+            texinfo
+            zlib
+            linuxHeaders
+            libidn2
+            libunistring
             ;
-          fortify-headers = self.fortify-headers;
+          ${localSystem.libc} = prevStage.${localSystem.libc};
+          # Since this is the first fresh build of binutils since stage2, our own runtimeShell will be used.
+          binutils = super.binutils.override {
+            # Build expand-response-params with last stage like below
+            inherit (prevStage) expand-response-params;
+          };
+
+          llvmPackages = super.llvmPackages.overrideScope (
+            selfLlvmPackages: prevLlvmPackages: {
+              libllvm = prevLlvmPackages.libllvm.override {
+                enablePFM = false;
+              };
+            }
+          );
+
+          # To allow users' overrides inhibit dependencies too heavy for
+          # bootstrap, like guile: https://github.com/NixOS/nixpkgs/issues/181188
+          gnumake = super.gnumake.override { inBootstrap = true; };
+
+          gcc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
+            nativeTools = false;
+            nativeLibc = false;
+            isGNU = true;
+            inherit (prevStage) expand-response-params;
+            cc = prevStage.gcc-unwrapped;
+            bintools = self.binutils;
+            inherit lib;
+            inherit (self)
+              stdenvNoCC
+              coreutils
+              gnugrep
+              runtimeShell
+              libc
+              ;
+            fortify-headers = self.fortify-headers;
+          };
+        }
+        // lib.optionalAttrs (localSystem.useLLVM) {
+          # Remove docs prevents unnecessary dependencies from being built.
+          ninja = super.ninja.override { buildDocs = false; };
+
+          # Disable tests because they use dejagnu, which fails to run.
+          libffi = super.libffi.override { doCheck = false; };
         };
-      };
       extraNativeBuildInputs = [
         prevStage.patchelf
         prevStage.xz
@@ -774,7 +820,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           prevStage.updateAutotoolsGnuConfigScriptsHook
         ];
 
-        cc = prevStage.gcc;
+        cc = if localSystem.useLLVM then prevStage.llvmPackages.clang else prevStage.gcc;
 
         shell = cc.shell;
 
@@ -819,6 +865,9 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               gcc
               fortify-headers
               gcc-unwrapped
+              llvmPackages
+              libffi
+              libxml2
               ;
           in
           # Simple executable tools
@@ -864,7 +913,11 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           ])
           ++ [
             linuxHeaders # propagated from .dev
+          ]
+          ++ lib.optionals (!localSystem.useLLVM) [
             binutils
+          ]
+          ++ [
             gcc
             gcc.cc
             gcc.cc.lib
@@ -872,6 +925,25 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
             gcc.cc.libgcc
             glibc.passthru.libgcc
           ]
+          ++ lib.optionals (localSystem.useLLVM) [
+            libffi.out
+            libxml2.out
+            llvmPackages.compiler-rt
+            llvmPackages.compiler-rt.dev
+            llvmPackages.libcxx
+            llvmPackages.libcxx.dev
+            llvmPackages.libunwind
+            llvmPackages.libunwind.dev
+            llvmPackages.bintools
+            llvmPackages.bintools.bintools
+            llvmPackages.clang
+            llvmPackages.clang.cc
+            llvmPackages.clang.cc.lib
+            llvmPackages.clang.expand-response-params
+            llvmPackages.libllvm
+            llvmPackages.libllvm.lib
+            llvmPackages.lld
+          ]
           ++ lib.optionals (localSystem.libc == "musl") [ fortify-headers ]
           ++ [
             prevStage.updateAutotoolsGnuConfigScriptsHook
@@ -925,8 +997,46 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           }
           // lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) {
             # Need to get rid of these when cross-compiling.
-            inherit (prevStage) binutils binutils-unwrapped;
-            gcc = cc;
+            inherit (prevStage) binutils binutils-unwrapped gcc;
+          }
+          // lib.optionalAttrs (localSystem.useLLVM) {
+            "llvmPackages_${llvmVersion}" =
+              (super."llvmPackages_${llvmVersion}".overrideScope (
+                finalLLVM: _:
+                # These are defined explicitly to make sure that overriding their dependencies using `overrideScope`
+                # still works. `llvmPackages.libcxx` is not included because it’s not part of the Darwin stdenv.
+                {
+                  inherit (prevStage."llvmPackages_${llvmVersion}") libllvm libunwind libcxx;
+                  compiler-rt = prevStage."llvmPackages_${llvmVersion}".compiler-rt.override {
+                    inherit (finalLLVM) libllvm;
+                  };
+                  libclang = prevStage."llvmPackages_${llvmVersion}".libclang.override {
+                    inherit (finalLLVM) libllvm;
+                  };
+                  lld = prevStage."llvmPackages_${llvmVersion}".lld.override {
+                    inherit (finalLLVM) libllvm;
+                  };
+                }
+                # Avoid using the llvm-manpages package from the bootstrap, which won’t build due to needing curl.
+                // {
+                  inherit (super."llvmPackages_${llvmVersion}") llvm-manpages;
+                }
+                // lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) {
+                  # Make sure the following are all the same in the local == target case:
+                  # - clang
+                  # - llvmPackages.stdenv.cc
+                  # - llvmPackages.systemLibcxxClang.
+                  # - llvmPackages.clang
+                  # - stdenv.cc
+                  clangUseLLVM = prevStage."llvmPackages_${llvmVersion}".clangUseLLVM.override {
+                    cc = finalLLVM.clang-unwrapped;
+                  };
+                }
+              ))
+              // {
+                inherit (super."llvmPackages_${llvmVersion}") override;
+                recurseForDerivations = true;
+              };
           };
       };
     }
