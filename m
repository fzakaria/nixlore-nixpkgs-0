From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] dotnet-sdk_{8..11}: fix cross-compilation
Date: Wed, 28 Oct 2026 16:14:05 +0000
Message-ID: <580113.patch.06bbb66f4f07@nixpkgs.nixlore.dev>
In-Reply-To: <580113@nixpkgs.nixlore.dev>
References: <580113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580113/commits/06bbb66f4f0751e58cec18ec6940da6589961403
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 14f433c5825b2e54d552b1619d1a80a2a6904d74)
---
 .../dotnet/source/clr-cc-cross.patch          |  17 +++
 .../compilers/dotnet/source/default.nix       |  16 +--
 .../dotnet/source/fix-cross-linker.patch      |  12 ++
 .../compilers/dotnet/source/packages.nix      |  38 +++---
 .../compilers/dotnet/source/stage0.nix        |   6 +-
 .../compilers/dotnet/source/stage1.nix        |  12 +-
 .../compilers/dotnet/source/vmr.nix           | 118 ++++++++++++------
 pkgs/development/compilers/dotnet/wrapper.nix |   3 +-
 8 files changed, 154 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/development/compilers/dotnet/source/clr-cc-cross.patch
 create mode 100644 pkgs/development/compilers/dotnet/source/fix-cross-linker.patch

diff --git a/pkgs/development/compilers/dotnet/source/clr-cc-cross.patch b/pkgs/development/compilers/dotnet/source/clr-cc-cross.patch
new file mode 100644
index 000000000000..ee789fd1cf52
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/clr-cc-cross.patch
@@ -0,0 +1,17 @@
+diff --git a/src/arcade/eng/common/native/init-compiler.sh b/src/arcade/eng/common/native/init-compiler.sh
+index 9a0e1f2b456..9922aff7ca5 100644
+--- a/src/arcade/eng/common/native/init-compiler.sh
++++ b/src/arcade/eng/common/native/init-compiler.sh
+@@ -78,6 +78,12 @@ $version
+ EOF
+ }
+ 
++declare -n CLR_CC_FOR_ARCH=CLR_CC_FOR_$build_arch CLR_CXX_FOR_ARCH=CLR_CXX_FOR_$build_arch
++if [[ -n "$CLR_CC_FOR_ARCH" ]]; then
++    CLR_CC="$CLR_CC_FOR_ARCH"
++    CLR_CXX="$CLR_CXX_FOR_ARCH"
++fi
++
+ if [ -z "$CLR_CC" ]; then
+ 
+     # Set default versions
diff --git a/pkgs/development/compilers/dotnet/source/default.nix b/pkgs/development/compilers/dotnet/source/default.nix
index 6326a357fa94..2f721ba39ca9 100644
--- a/pkgs/development/compilers/dotnet/source/default.nix
+++ b/pkgs/development/compilers/dotnet/source/default.nix
@@ -12,7 +12,7 @@
   bootstrapSdkFile ? dir + "/bootstrap-sdk.nix",
   bootstrapSdk ? null,
   depsFile ? dir + "/deps.json",
-  pkgsBuildHost,
+  pkgsBuildBuild,
   buildDotnetSdk,
   withBinary ? true,
   combinePackages,
@@ -42,7 +42,7 @@ let
     artifactsHash
     ;
 
-  artifacts = stdenvNoCC.mkDerivation {
+  artifacts = pkgsBuildBuild.stdenvNoCC.mkDerivation {
     name = lib.nameFromURL artifactsUrl ".tar.gz";
 
     src = fetchurl {
@@ -75,11 +75,13 @@ let
           tarballHash
           depsFile
           ;
-        bootstrapSdk = (buildDotnetSdk bootstrapSdkFile).sdk.overrideAttrs (old: {
-          passthru = old.passthru or { } // {
-            inherit artifacts;
-          };
-        });
+        bootstrapSdk =
+          (pkgsBuildBuild.dotnetCorePackages.buildDotnetSdk bootstrapSdkFile).sdk.overrideAttrs
+            (old: {
+              passthru = old.passthru or { } // {
+                inherit artifacts;
+              };
+            });
       };
 
   fallbackSdk = binary.${"sdk_${suffix.sdk}"};
diff --git a/pkgs/development/compilers/dotnet/source/fix-cross-linker.patch b/pkgs/development/compilers/dotnet/source/fix-cross-linker.patch
new file mode 100644
index 000000000000..6d5b31ec6d81
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/fix-cross-linker.patch
@@ -0,0 +1,12 @@
+diff --git a/src/arcade/eng/common/cross/toolchain.cmake b/src/arcade/eng/common/cross/toolchain.cmake
+index 70b71395e3b..2290d95090d 100644
+--- a/src/arcade/eng/common/cross/toolchain.cmake
++++ b/src/arcade/eng/common/cross/toolchain.cmake
+@@ -250,6 +250,7 @@ else()
+ endif()
+ 
+ # Specify link flags
++locate_toolchain_exec(ld CMAKE_LINKER)
+ 
+ function(add_toolchain_linker_flag Flag)
+   set(Config "${ARGV1}")
diff --git a/pkgs/development/compilers/dotnet/source/packages.nix b/pkgs/development/compilers/dotnet/source/packages.nix
index 4836c3162d55..b87c4dcfe463 100644
--- a/pkgs/development/compilers/dotnet/source/packages.nix
+++ b/pkgs/development/compilers/dotnet/source/packages.nix
@@ -7,6 +7,7 @@
   strip-nondeterminism,
   zip,
   nugetPackageHook,
+  systemToDotnetRid,
   baseName ? "dotnet",
   fallbackTargetPackages ? { },
 }:
@@ -34,14 +35,12 @@ let
         }
       )
     );
-  inherit (vmr) targetRid releaseManifest;
+  inherit (vmr) hostRid releaseManifest;
+  targetRid = systemToDotnetRid stdenvNoCC.targetPlatform.system;
   sdkVersion = releaseManifest.sdkVersion;
   runtimeVersion = releaseManifest.runtimeVersion;
   aspnetcoreVersion = releaseManifest.aspNetCoreVersion or releaseManifest.runtimeVersion;
 
-  # TODO: do this properly
-  hostRid = targetRid;
-
   mkPackage =
     pname: version:
     stdenvNoCC.mkDerivation {
@@ -60,7 +59,7 @@ let
 
         mkdir -p "$out"
 
-        pushd "$src"/lib/Private.SourceBuilt.Artifacts.*.${targetRid}
+        pushd "$src"/lib/Private.SourceBuilt.Artifacts.*.${hostRid}
         pushd ${pname}.${version}.nupkg
 
         xmlstarlet \
@@ -109,19 +108,19 @@ let
   ++ targetPackages.${targetRid};
 
   targetPackages = fallbackTargetPackages // {
-    ${targetRid} = [
-      (mkPackage "Microsoft.AspNetCore.App.Runtime.${targetRid}" aspnetcore.version)
-      (mkPackage "Microsoft.NETCore.App.Host.${targetRid}" runtime.version)
-      (mkPackage "Microsoft.NETCore.App.Runtime.${targetRid}" runtime.version)
-      (mkPackage "runtime.${targetRid}.Microsoft.NETCore.DotNetAppHost" runtime.version)
+    ${hostRid} = [
+      (mkPackage "Microsoft.AspNetCore.App.Runtime.${hostRid}" aspnetcore.version)
+      (mkPackage "Microsoft.NETCore.App.Host.${hostRid}" runtime.version)
+      (mkPackage "Microsoft.NETCore.App.Runtime.${hostRid}" runtime.version)
+      (mkPackage "runtime.${hostRid}.Microsoft.NETCore.DotNetAppHost" runtime.version)
     ]
     ++ lib.optionals (lib.versionOlder runtime.version "9") [
-      (mkPackage "runtime.${targetRid}.Microsoft.NETCore.DotNetHost" runtime.version)
-      (mkPackage "runtime.${targetRid}.Microsoft.NETCore.DotNetHostPolicy" runtime.version)
-      (mkPackage "runtime.${targetRid}.Microsoft.NETCore.DotNetHostResolver" runtime.version)
+      (mkPackage "runtime.${hostRid}.Microsoft.NETCore.DotNetHost" runtime.version)
+      (mkPackage "runtime.${hostRid}.Microsoft.NETCore.DotNetHostPolicy" runtime.version)
+      (mkPackage "runtime.${hostRid}.Microsoft.NETCore.DotNetHostResolver" runtime.version)
     ]
     ++ lib.optionals (lib.versionAtLeast runtime.version "10") [
-      (mkPackage "Microsoft.NETCore.App.Runtime.NativeAOT.${targetRid}" runtime.version)
+      (mkPackage "Microsoft.NETCore.App.Runtime.NativeAOT.${hostRid}" runtime.version)
     ];
   };
 
@@ -147,7 +146,7 @@ let
       runHook preInstall
 
       mkdir -p "$out"/share
-      cp -r "$src"/lib/dotnet-sdk-${sdkVersion}-${targetRid} "$out"/share/dotnet
+      cp -r "$src"/lib/dotnet-sdk-${sdkVersion}-${hostRid} "$out"/share/dotnet
       chmod +w "$out"/share/dotnet
       mkdir "$out"/bin
       ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
@@ -158,7 +157,7 @@ let
     + ''
 
       mkdir -p "$artifacts"
-      cp -r "$src"/lib/Private.SourceBuilt.Artifacts.*.${targetRid}/* "$artifacts"/
+      cp -r "$src"/lib/Private.SourceBuilt.Artifacts.*.${hostRid}/* "$artifacts"/
       chmod +w -R "$artifacts"
 
       local package
@@ -187,7 +186,6 @@ let
 
     passthru = {
       inherit (vmr)
-        targetRid
         hasILCompiler
         ;
 
@@ -215,7 +213,7 @@ let
       runHook preInstall
 
       mkdir -p "$out"/share
-      cp -r "$src/lib/dotnet-runtime-${runtimeVersion}-${targetRid}" "$out"/share/dotnet
+      cp -r "$src/lib/dotnet-runtime-${runtimeVersion}-${hostRid}" "$out"/share/dotnet
       chmod +w "$out"/share/dotnet
       mkdir "$out"/bin
       ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
@@ -239,12 +237,12 @@ let
       runHook preInstall
 
       mkdir -p "$out"/share
-      cp -r "$src/lib/dotnet-runtime-${runtime.version}-${targetRid}" "$out"/share/dotnet
+      cp -r "$src/lib/dotnet-runtime-${runtime.version}-${hostRid}" "$out"/share/dotnet
       chmod +w "$out"/share/dotnet/shared
       mkdir "$out"/bin
       ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
 
-      cp -Tr "$src/lib/aspnetcore-runtime-${aspnetcoreVersion}-${targetRid}"/shared/Microsoft.AspNetCore.App "$out"/share/dotnet/shared/Microsoft.AspNetCore.App
+      cp -Tr "$src/lib/aspnetcore-runtime-${aspnetcoreVersion}-${hostRid}"/shared/Microsoft.AspNetCore.App "$out"/share/dotnet/shared/Microsoft.AspNetCore.App
       chmod +w "$out"/share/dotnet/shared
 
       runHook postInstall
diff --git a/pkgs/development/compilers/dotnet/source/stage0.nix b/pkgs/development/compilers/dotnet/source/stage0.nix
index e675be25c06e..cee2933fc6cf 100644
--- a/pkgs/development/compilers/dotnet/source/stage0.nix
+++ b/pkgs/development/compilers/dotnet/source/stage0.nix
@@ -99,8 +99,8 @@ let
           old.passthru or { }
           // (
             let
-              inherit (vmr) targetRid updateScript;
-              otherRids = lib.remove targetRid (
+              inherit (vmr) hostRid updateScript;
+              otherRids = lib.remove hostRid (
                 map (system: dotnetCorePackages.systemToDotnetRid system) vmr.meta.platforms
               );
 
@@ -195,7 +195,7 @@ let
 
                 combined=$(nix-build ${toString ./combine-deps.nix} \
                   --arg list "[ ''${depsFiles[*]} ]" \
-                  --argstr baseRid ${targetRid} \
+                  --argstr baseRid ${hostRid} \
                   --arg otherRids '${lib.generators.toPretty { multiline = false; } otherRids}')
 
                 jq . "$combined" > deps.json
diff --git a/pkgs/development/compilers/dotnet/source/stage1.nix b/pkgs/development/compilers/dotnet/source/stage1.nix
index 4e286f2475e1..8124cb003853 100644
--- a/pkgs/development/compilers/dotnet/source/stage1.nix
+++ b/pkgs/development/compilers/dotnet/source/stage1.nix
@@ -7,13 +7,21 @@
   tarballHash,
   depsFile,
   bootstrapSdk,
+  pkgsBuildBuild,
 }@args:
 
 let
   mkVMR = callPackage ./vmr.nix;
 
-  stage0 = callPackage ./stage0.nix (
-    args
+  stage0 = pkgsBuildBuild.dotnetCorePackages.callPackage ./stage0.nix (
+    {
+      inherit (args)
+        releaseManifestFile
+        tarballHash
+        depsFile
+        bootstrapSdk
+        ;
+    }
     // {
       baseName = "dotnet-stage0";
     }
diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index ecaf066c67fa..1b46c81ae2f8 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -29,6 +29,8 @@
   unzip,
   yq,
   installShellFiles,
+  runCommand,
+  pkgsBuildHost,
   sigtool,
 
   baseName ? "dotnet",
@@ -47,22 +49,39 @@ let
     isLinux
     isDarwin
     buildPlatform
-    targetPlatform
+    hostPlatform
     ;
   inherit (swiftPackages) swift;
+  isCross = !lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform;
 
   releaseManifest = lib.importJSON releaseManifestFile;
   inherit (releaseManifest) sourceRepository tag;
   release = releaseManifest.${if hasRuntime then "release" else "sdkVersion"};
 
   buildRid = dotnetCorePackages.systemToDotnetRid buildPlatform.system;
-  targetRid = dotnetCorePackages.systemToDotnetRid targetPlatform.system;
-  targetArch = lib.elemAt (lib.splitString "-" targetRid) 1;
-
+  hostRid = dotnetCorePackages.systemToDotnetRid hostPlatform.system;
+  buildArch = lib.elemAt (lib.splitString "-" buildRid) 1;
+  hostArch = lib.elemAt (lib.splitString "-" hostRid) 1;
 
   _icu = if isDarwin then darwin.ICU else icu;
 
   version = release;
+
+  runtimeDeps =
+    hostPlatform:
+    [
+      zlib
+      _icu
+      openssl
+    ]
+    ++ lib.optionals hostPlatform.isLinux [
+      krb5
+      lttng-ust_2_12
+    ]
+    ++ lib.optionals hostPlatform.isDarwin [
+      krb5
+    ];
+
 in
 stdenv.mkDerivation {
   pname = "${baseName}-vmr";
@@ -82,6 +101,13 @@ stdenv.mkDerivation {
     hash = tarballHash;
   };
 
+  depsBuildBuild = lib.optionals isCross (
+    [
+      pkgsBuildHost.llvmPackages_20.stdenv.cc
+    ]
+    ++ runtimeDeps stdenv.buildPlatform
+  );
+
   nativeBuildInputs = [
     # this gets copied into the tree, but we still need the sandbox profile
     bootstrapSdk
@@ -115,18 +141,7 @@ stdenv.mkDerivation {
     sigtool
   ];
 
-  buildInputs = [
-    zlib
-    _icu
-    openssl
-  ]
-  ++ lib.optionals isLinux [
-    krb5
-    lttng-ust_2_12
-  ]
-  ++ lib.optionals isDarwin [
-    krb5
-  ];
+  buildInputs = runtimeDeps stdenv.hostPlatform;
 
   # This is required to fix the error:
   # > CSSM_ModuleLoad(): One or more parameters passed to a function were not valid.
@@ -144,7 +159,10 @@ stdenv.mkDerivation {
   '';
 
   patches =
-    lib.optionals (lib.versionAtLeast version "9" && lib.versionOlder version "10") [
+    lib.optionals isCross (
+      [ ./clr-cc-cross.patch ] ++ lib.optional (lib.versionAtLeast version "11") ./fix-cross-linker.patch
+    )
+    ++ lib.optionals (lib.versionAtLeast version "9" && lib.versionOlder version "10") [
       ./UpdateNuGetConfigPackageSourcesMappings-don-t-add-em.patch
       ./vmr-compiler-opt-v9.patch
     ]
@@ -156,10 +174,12 @@ stdenv.mkDerivation {
     ++ lib.optional (
       lib.versionAtLeast version "10" && lib.versionOlder version "11"
     ) ./Prefer-DOTNET_ROOT-over-directory-traversal-when-fin.patch
-    ++ lib.optionals (lib.versionAtLeast version "11") [
-      ./Prefer-DOTNET_ROOT-over-directory-traversal-when-fin.2.patch
-    ]
-    ++ lib.optional (lib.versionAtLeast version "11" && isDarwin) ./fix-cmake-darwin.patch;
+    ++ lib.optionals (lib.versionAtLeast version "11") (
+      [
+        ./Prefer-DOTNET_ROOT-over-directory-traversal-when-fin.2.patch
+      ]
+      ++ lib.optional isDarwin ./fix-cmake-darwin.patch
+    );
 
   postPatch = ''
     # set the sdk version in global.json to match the bootstrap sdk
@@ -208,6 +228,11 @@ stdenv.mkDerivation {
     substituteInPlace \
       src/runtime/src/native/libs/CMakeLists.txt \
       --replace-fail 'add_compile_options(-Weverything)' 'add_compile_options(-Wall)'
+
+    # fix missing target vendor
+    substituteInPlace \
+      src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.Unix.targets \
+      --replace-fail '$(CrossCompileArch)-linux-' '$(CrossCompileArch)-unknown-linux-'
   ''
   + lib.optionalString (lib.versionAtLeast version "9" && hasRuntime) (
     ''
@@ -215,7 +240,7 @@ stdenv.mkDerivation {
       xmlstarlet ed \
         --inplace \
         -s //Project -t elem -n PropertyGroup \
-        -s \$prev -t elem -n RuntimeIdentifiers -v ${targetRid} \
+        -s \$prev -t elem -n RuntimeIdentifiers -v ${hostRid} \
         src/runtime/src/coreclr/tools/aot/ILCompiler/repro/repro.csproj
 
       # https://github.com/dotnet/runtime/pull/98559#issuecomment-1965338627
@@ -361,7 +386,12 @@ stdenv.mkDerivation {
         src/runtime/src/mono/CMakeLists.txt \
         --replace-fail '/usr/lib/libicucore.dylib' '${darwin.ICU}/lib/libicucore.dylib'
     ''
-  );
+  )
+  + lib.optionalString (isCross && lib.versionOlder version "10") ''
+    # copy the patched script into runtime
+    # v10+ does this itself in UpdateEngCommonFiles
+    cp src/{arcade,runtime}/eng/common/native/init-compiler.sh
+  '';
 
   prepFlags = [
     "--no-artifacts"
@@ -426,6 +456,13 @@ stdenv.mkDerivation {
   // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && lib.versionAtLeast version "11") {
     # error : supplying the --target arm64-apple-macos14.0 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly
     NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING = "1";
+  }
+  // lib.optionalAttrs isCross {
+    TOOLCHAIN = stdenv.hostPlatform.config;
+    ROOTFS_DIR = runCommand "rootfs" { } ''
+      mkdir $out
+      ln -s /nix $out/
+    '';
   };
 
   buildFlags = [
@@ -438,16 +475,21 @@ stdenv.mkDerivation {
   ++ lib.optionals (lib.versionAtLeast version "9") [
     "--source-build"
   ]
-  ++ [
-    "--"
-    "-p:PortableBuild=true"
-  ]
-  ++ lib.optional (targetRid != buildRid) "-p:TargetRid=${targetRid}"
   # https://github.com/dotnet/source-build/issues/5521
   ++ lib.optionals (version == "11.0.0-preview.2") [
     "--branding"
     "repodefault "
-  ];
+  ]
+  ++ lib.optionals (isCross && lib.versionAtLeast version "10") [
+    "--arch"
+    hostArch
+  ]
+  ++ [
+    "--" # msbuild args follow here
+    "-p:PortableBuild=true"
+  ]
+  ++ lib.optional (hostRid != buildRid) "-p:TargetRid=${hostRid}"
+  ++ lib.optional (isCross && !lib.versionAtLeast version "10") "-p:TargetArchitecture=${hostArch}";
 
   buildPhase = ''
     runHook preBuild
@@ -459,8 +501,14 @@ stdenv.mkDerivation {
     # CLR_CC/CXX need to be set to stop the build system from using clang-11,
     # which is unwrapped
     version= \
-    CLR_CC=$(command -v clang) \
-    CLR_CXX=$(command -v clang++) \
+    CLR_CC=$(command -v $CC) \
+    CLR_CXX=$(command -v $CXX) \
+  ''
+  + lib.optionalString isCross ''
+    CLR_CC_FOR_${buildArch}=$(command -v $CC_FOR_BUILD) \
+    CLR_CXX_FOR_${buildArch}=$(command -v $CXX_FOR_BUILD) \
+  ''
+  + ''
       ./build.sh "''${buildFlags[@]}"
 
     runHook postBuild
@@ -473,7 +521,7 @@ stdenv.mkDerivation {
 
   installPhase =
     let
-      assets = if (lib.versionAtLeast version "9") then "assets" else targetArch;
+      assets = if (lib.versionAtLeast version "9") then "assets" else hostArch;
       # 10.0.0-preview.6 ends up creating duplicate files in .nupkgs, for example in
       # Microsoft.Internal.Runtime.AspNetCore.Transport.10.0.0-preview.6.25358.103.nupkg
       #
@@ -499,11 +547,11 @@ stdenv.mkDerivation {
     ''
     # unzip tarballs so we don't break dependency detection
     + lib.optionalString (lib.versionAtLeast version "10") ''
-      find "$out"/lib/Private.SourceBuilt.Artifacts.*.${targetRid}/assets . -name \*.gz -exec gunzip {} \;
+      find "$out"/lib/Private.SourceBuilt.Artifacts.*.${hostRid}/assets . -name \*.gz -exec gunzip {} \;
     ''
     + ''
       local -r unpacked="$PWD/.unpacked"
-      for nupkg in $out/lib/Private.SourceBuilt.Artifacts.*.${targetRid}/{,SourceBuildReferencePackages/}*.nupkg; do
+      for nupkg in $out/lib/Private.SourceBuilt.Artifacts.*.${hostRid}/{,SourceBuildReferencePackages/}*.nupkg; do
           rm -rf "$unpacked"
           unzip ${unzipFlags} "$unpacked" "$nupkg"
           chmod -R +rw "$unpacked"
@@ -535,7 +583,7 @@ stdenv.mkDerivation {
   separateDebugInfo = true;
 
   passthru = {
-    inherit releaseManifest buildRid targetRid;
+    inherit releaseManifest buildRid hostRid;
     icu = _icu;
     # ilcompiler is currently broken: https://github.com/dotnet/source-build/issues/1215
     hasILCompiler = lib.versionAtLeast version "9";
diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
index b81cc38e28df..95151883676b 100644
--- a/pkgs/development/compilers/dotnet/wrapper.nix
+++ b/pkgs/development/compilers/dotnet/wrapper.nix
@@ -115,7 +115,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
               sdk = finalAttrs.finalPackage;
               built = stdenv.mkDerivation {
                 name = "${sdk.name}-test-${name}";
-                buildInputs = [ sdk ] ++ buildInputs ++ lib.optionals usePackageSource sdk.packages;
+                nativeBuildInputs = [ sdk ];
+                buildInputs = buildInputs ++ lib.optionals usePackageSource sdk.packages;
                 # make sure ICU works in a sandbox
                 propagatedSandboxProfile = toString sdk.__propagatedSandboxProfile;
                 unpackPhase =
