From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs/stdenv/darwin: bootstrap fuckery 2
Date: Mon, 27 Oct 2025 05:04:58 +0000
Message-ID: <456086.patch.a7e4de43086e@nixpkgs.nixlore.dev>
In-Reply-To: <456086@nixpkgs.nixlore.dev>
References: <456086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456086/commits/a7e4de43086e3ea9437aa5dea336953c804e7165
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 287 +++++++++++++++++----------------
 1 file changed, 146 insertions(+), 141 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 8682282f763c..471ef7ce71ce 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -416,161 +416,166 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
 
       overrides =
         self: super:
-        let
-          overriddenLlvmPackages = overrideLlvmPackages self super (
-            selfLlvmPackages: _: {
-              libclang = self.stdenv.mkDerivation {
-                name = "bootstrap-stage0-clang";
-                version = "boot";
-                outputs = [
-                  "out"
-                  "lib"
-                ];
-                buildCommand = ''
-                  mkdir -p $out/lib
-                  ln -s $out $lib
-                  ln -s ${bootstrapTools}/bin       $out/bin
-                  ln -s ${bootstrapTools}/lib/clang $out/lib
-                  ln -s ${bootstrapTools}/include   $out
-                '';
-                passthru = {
-                  isFromBootstrapFiles = true;
-                  hardeningUnsupportedFlags = [
-                    "fortify3"
-                    "pacret"
-                    "shadowstack"
-                    "stackclashprotection"
-                    "zerocallusedregs"
-                  ];
-                };
-              };
-              libllvm = self.stdenv.mkDerivation {
-                name = "bootstrap-stage0-llvm";
-                outputs = [
-                  "out"
-                  "lib"
-                ];
-                buildCommand = ''
-                  mkdir -p $out/bin $out/lib
-                  ln -s $out $lib
-                  for tool in ${toString super.darwin.binutils-unwrapped.llvm_cmds}; do
-                    cctoolsTool=''${tool//-/_}
-                    toolsrc="${bootstrapTools}/bin/$cctoolsTool"
-                    if [ -e "$toolsrc" ]; then
-                      ln -s "$toolsrc" $out/bin/llvm-$tool
-                    fi
-                  done
-                  ln -s ${bootstrapTools}/bin/dsymutil $out/bin/dsymutil
-                  ln -s ${bootstrapTools}/bin/llvm-readtapi $out/bin/llvm-readtapi
-                  ln -s ${bootstrapTools}/lib/libLLVM* $out/lib
-                '';
-                passthru.isFromBootstrapFiles = true;
-              };
-              llvm-manpages = self.llvmPackages.libllvm;
-              lld = self.stdenv.mkDerivation {
-                name = "bootstrap-stage0-lld";
-                buildCommand = "";
-                passthru = {
-                  isLLVM = true;
-                  isFromBootstrapFiles = true;
-                };
-              };
-              compiler-rt = self.stdenv.mkDerivation {
-                name = "bootstrap-stage0-compiler-rt";
-                buildCommand = ''
-                  mkdir -p $out/lib $out/share
-                  ln -s ${bootstrapTools}/lib/libclang_rt* $out/lib
-                  ln -s ${bootstrapTools}/lib/darwin       $out/lib
-                '';
-                passthru.isFromBootstrapFiles = true;
-              };
-              libcxx = self.stdenv.mkDerivation {
-                name = "bootstrap-stage0-libcxx";
-                buildCommand = ''
-                  mkdir -p $out/lib $out/include
-                  ln -s ${bootstrapTools}/lib/libc++.dylib $out/lib
-                  ln -s ${bootstrapTools}/include/c++      $out/include
-                '';
-                passthru = {
-                  isLLVM = true;
-                  isFromBootstrapFiles = true;
-                };
-              };
-            }
-          );
-        in
-        {
-          # We thread stage0's stdenv through under this name so downstream stages
-          # can use it for wrapping gcc too. This way, downstream stages don't need
-          # to refer to this stage directly, which violates the principle that each
-          # stage should only access the stage that came before it.
-          ccWrapperStdenv = self.stdenv;
-
-          bashNonInteractive = bootstrapTools // {
-            shellPath = "/bin/bash";
-          };
+        mergeDisjointAttrs [
+          {
+            # We thread stage0's stdenv through under this name so downstream stages
+            # can use it for wrapping gcc too. This way, downstream stages don't need
+            # to refer to this stage directly, which violates the principle that each
+            # stage should only access the stage that came before it.
+            ccWrapperStdenv = self.stdenv;
+
+            bashNonInteractive = bootstrapTools // {
+              shellPath = "/bin/bash";
+            };
 
-          coreutils = bootstrapTools;
-          cpio = bootstrapTools;
-          file = null;
-          gnugrep = bootstrapTools;
-          pbzx = bootstrapTools;
+            coreutils = bootstrapTools;
+            cpio = bootstrapTools;
+            file = null;
+            gnugrep = bootstrapTools;
+            pbzx = bootstrapTools;
 
-          jq = bootstrapTools;
+            jq = bootstrapTools;
 
-          cctools = bootstrapTools // {
-            libtool = bootstrapTools;
-            targetPrefix = "";
-            version = "boot";
-          };
+            cctools = bootstrapTools // {
+              libtool = bootstrapTools;
+              targetPrefix = "";
+              version = "boot";
+            };
 
-          ld64 = bootstrapTools // {
-            targetPrefix = "";
-            version = "boot";
-          };
+            ld64 = bootstrapTools // {
+              targetPrefix = "";
+              version = "boot";
+            };
 
-          darwin = super.darwin.overrideScope (
-            selfDarwin: superDarwin: {
-              binutils = super.wrapBintoolsWith {
-                name = "bootstrap-stage0-binutils-wrapper";
+            darwin = super.darwin.overrideScope (
+              selfDarwin: superDarwin: {
+                binutils = super.wrapBintoolsWith {
+                  name = "bootstrap-stage0-binutils-wrapper";
 
-                nativeTools = false;
-                nativeLibc = false;
+                  nativeTools = false;
+                  nativeLibc = false;
 
-                expand-response-params = "";
-                libc = selfDarwin.libSystem;
+                  expand-response-params = "";
+                  libc = selfDarwin.libSystem;
 
-                inherit lib;
-                inherit (self) stdenvNoCC coreutils gnugrep;
-                runtimeShell = self.stdenvNoCC.shell;
+                  inherit lib;
+                  inherit (self) stdenvNoCC coreutils gnugrep;
+                  runtimeShell = self.stdenvNoCC.shell;
 
-                bintools = selfDarwin.binutils-unwrapped;
-              };
+                  bintools = selfDarwin.binutils-unwrapped;
+                };
+
+                binutils-unwrapped =
+                  (superDarwin.binutils-unwrapped.override { enableManpages = false; }).overrideAttrs
+                    (old: {
+                      version = "boot";
+                      __intentionallyOverridingVersion = true; # to avoid a warning suggesting to provide src
+                      passthru = (old.passthru or { }) // {
+                        isFromBootstrapFiles = true;
+                      };
+                    });
+
+                locale = self.stdenv.mkDerivation {
+                  name = "bootstrap-stage0-locale";
+                  buildCommand = ''
+                    mkdir -p $out/share/locale
+                  '';
+                };
 
-              binutils-unwrapped =
-                (superDarwin.binutils-unwrapped.override { enableManpages = false; }).overrideAttrs
-                  (old: {
+                sigtool = bootstrapTools;
+              }
+            );
+          }
+          (
+            let
+              overriddenLlvmPackages = overrideLlvmPackages self super (
+                selfLlvmPackages: _: {
+                  libclang = self.stdenv.mkDerivation {
+                    name = "bootstrap-stage0-clang";
                     version = "boot";
-                    __intentionallyOverridingVersion = true; # to avoid a warning suggesting to provide src
-                    passthru = (old.passthru or { }) // {
+                    outputs = [
+                      "out"
+                      "lib"
+                    ];
+                    buildCommand = ''
+                      mkdir -p $out/lib
+                      ln -s $out $lib
+                      ln -s ${bootstrapTools}/bin       $out/bin
+                      ln -s ${bootstrapTools}/lib/clang $out/lib
+                      ln -s ${bootstrapTools}/include   $out
+                    '';
+                    passthru = {
                       isFromBootstrapFiles = true;
+                      hardeningUnsupportedFlags = [
+                        "fortify3"
+                        "pacret"
+                        "shadowstack"
+                        "stackclashprotection"
+                        "zerocallusedregs"
+                      ];
                     };
-                  });
-
-              locale = self.stdenv.mkDerivation {
-                name = "bootstrap-stage0-locale";
-                buildCommand = ''
-                  mkdir -p $out/share/locale
-                '';
-              };
-
-              sigtool = bootstrapTools;
+                  };
+                  libllvm = self.stdenv.mkDerivation {
+                    name = "bootstrap-stage0-llvm";
+                    outputs = [
+                      "out"
+                      "lib"
+                    ];
+                    buildCommand = ''
+                      mkdir -p $out/bin $out/lib
+                      ln -s $out $lib
+                      for tool in ${toString super.darwin.binutils-unwrapped.llvm_cmds}; do
+                        cctoolsTool=''${tool//-/_}
+                        toolsrc="${bootstrapTools}/bin/$cctoolsTool"
+                        if [ -e "$toolsrc" ]; then
+                          ln -s "$toolsrc" $out/bin/llvm-$tool
+                        fi
+                      done
+                      ln -s ${bootstrapTools}/bin/dsymutil $out/bin/dsymutil
+                      ln -s ${bootstrapTools}/bin/llvm-readtapi $out/bin/llvm-readtapi
+                      ln -s ${bootstrapTools}/lib/libLLVM* $out/lib
+                    '';
+                    passthru.isFromBootstrapFiles = true;
+                  };
+                  llvm-manpages = self.llvmPackages.libllvm;
+                  lld = self.stdenv.mkDerivation {
+                    name = "bootstrap-stage0-lld";
+                    buildCommand = "";
+                    passthru = {
+                      isLLVM = true;
+                      isFromBootstrapFiles = true;
+                    };
+                  };
+                  compiler-rt = self.stdenv.mkDerivation {
+                    name = "bootstrap-stage0-compiler-rt";
+                    buildCommand = ''
+                      mkdir -p $out/lib $out/share
+                      ln -s ${bootstrapTools}/lib/libclang_rt* $out/lib
+                      ln -s ${bootstrapTools}/lib/darwin       $out/lib
+                    '';
+                    passthru.isFromBootstrapFiles = true;
+                  };
+                  libcxx = self.stdenv.mkDerivation {
+                    name = "bootstrap-stage0-libcxx";
+                    buildCommand = ''
+                      mkdir -p $out/lib $out/include
+                      ln -s ${bootstrapTools}/lib/libc++.dylib $out/lib
+                      ln -s ${bootstrapTools}/include/c++      $out/include
+                    '';
+                    passthru = {
+                      isLLVM = true;
+                      isFromBootstrapFiles = true;
+                    };
+                  };
+                }
+              );
+            in
+            {
+              llvmPackages = overriddenLlvmPackages;
+              llvmPackages_21 = overriddenLlvmPackages;
             }
-          );
-
-          llvmPackages = overriddenLlvmPackages;
-          llvmPackages_21 = overriddenLlvmPackages;
-        };
+          )
+        ];
 
       extraPreHook = ''
         stripDebugFlags="-S" # llvm-strip does not support "-p" for Mach-O
