From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] dotnetCorePackages.dotnet_10_0_2xx.vmr: init at 10.0.200
Date: Tue, 17 Mar 2026 18:14:59 +0000
Message-ID: <500779.patch.d48cfe639dc3@nixpkgs.nixlore.dev>
In-Reply-To: <500779@nixpkgs.nixlore.dev>
References: <500779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500779/commits/d48cfe639dc3d8dcbcc3adf2c2377cbfab1de712
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 97894997a4747a01eae000b0bd6575399354363f)
---
 .../compilers/dotnet/10_0_2xx/default.nix     | 11 ++++
 .../compilers/dotnet/10_0_2xx/deps.json       | 50 ++++++++++++++
 .../dotnet/10_0_2xx/release-info.json         |  5 ++
 .../compilers/dotnet/10_0_2xx/release.json    | 11 ++++
 pkgs/development/compilers/dotnet/default.nix |  2 +-
 pkgs/development/compilers/dotnet/dotnet.nix  | 66 ++++++++++++-------
 pkgs/development/compilers/dotnet/stage0.nix  |  2 +-
 pkgs/development/compilers/dotnet/stage1.nix  | 30 ++++-----
 pkgs/development/compilers/dotnet/vmr.nix     | 43 ++++++++----
 9 files changed, 164 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/development/compilers/dotnet/10_0_2xx/default.nix
 create mode 100644 pkgs/development/compilers/dotnet/10_0_2xx/deps.json
 create mode 100644 pkgs/development/compilers/dotnet/10_0_2xx/release-info.json
 create mode 100644 pkgs/development/compilers/dotnet/10_0_2xx/release.json

diff --git a/pkgs/development/compilers/dotnet/10_0_2xx/default.nix b/pkgs/development/compilers/dotnet/10_0_2xx/default.nix
new file mode 100644
index 000000000000..1cb184e6f305
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/10_0_2xx/default.nix
@@ -0,0 +1,11 @@
+{
+  callPackage,
+  dotnetCorePackages,
+}:
+callPackage ../dotnet.nix {
+  releaseManifestFile = ./release.json;
+  releaseInfoFile = ./release-info.json;
+  bootstrapSdk = dotnetCorePackages.sdk_10_0_1xx;
+  depsFile = ./deps.json;
+  fallbackTargetPackages = dotnetCorePackages.sdk_10_0_2xx-bin.targetPackages;
+}
diff --git a/pkgs/development/compilers/dotnet/10_0_2xx/deps.json b/pkgs/development/compilers/dotnet/10_0_2xx/deps.json
new file mode 100644
index 000000000000..47edd6704841
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/10_0_2xx/deps.json
@@ -0,0 +1,50 @@
+[
+  {
+    "pname": "runtime.linux-arm64.Microsoft.NETCore.ILAsm",
+    "sha256": "2d05f263c9d00515353512119bbf9214bb96c49152a1876bf6b6cf301430cc10",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ilasm/10.0.2/runtime.linux-arm64.microsoft.netcore.ilasm.10.0.2.nupkg",
+    "version": "10.0.2"
+  },
+  {
+    "pname": "runtime.linux-arm64.Microsoft.NETCore.ILDAsm",
+    "sha256": "c37d0c06eb8c38ef8a79077fbe7d681c6c5eb5229675442350ce6b0a7808ffbb",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ildasm/10.0.2/runtime.linux-arm64.microsoft.netcore.ildasm.10.0.2.nupkg",
+    "version": "10.0.2"
+  },
+  {
+    "hash": "sha256-8dFRfjOwAAws++tGYgK+XdRW4X/C9n6P7TOKQ3yDPqI=",
+    "pname": "runtime.linux-x64.Microsoft.NETCore.ILAsm",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ilasm/10.0.2/runtime.linux-x64.microsoft.netcore.ilasm.10.0.2.nupkg",
+    "version": "10.0.2"
+  },
+  {
+    "hash": "sha256-k/8nXEKjeNkO/VrYUXha1n6iX6arVvQiFAOkMje0Lr4=",
+    "pname": "runtime.linux-x64.Microsoft.NETCore.ILDAsm",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ildasm/10.0.2/runtime.linux-x64.microsoft.netcore.ildasm.10.0.2.nupkg",
+    "version": "10.0.2"
+  },
+  {
+    "pname": "runtime.osx-arm64.Microsoft.NETCore.ILAsm",
+    "sha256": "af02db81c6de5d7f880d95e49837eca2ca8d1d1b760dc55cf6634152fd74b790",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ilasm/10.0.2/runtime.osx-arm64.microsoft.netcore.ilasm.10.0.2.nupkg",
+    "version": "10.0.2"
+  },
+  {
+    "pname": "runtime.osx-arm64.Microsoft.NETCore.ILDAsm",
+    "sha256": "5802fdb7301f4275890338111e3e829bf6fc5b52116c11490d20292bcecade7f",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ildasm/10.0.2/runtime.osx-arm64.microsoft.netcore.ildasm.10.0.2.nupkg",
+    "version": "10.0.2"
+  },
+  {
+    "pname": "runtime.osx-x64.Microsoft.NETCore.ILAsm",
+    "sha256": "50adf08fcd63413d5d49cd9263f0259d591091c8eca058a6e0633a79a40e47bb",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.osx-x64.microsoft.netcore.ilasm/10.0.2/runtime.osx-x64.microsoft.netcore.ilasm.10.0.2.nupkg",
+    "version": "10.0.2"
+  },
+  {
+    "pname": "runtime.osx-x64.Microsoft.NETCore.ILDAsm",
+    "sha256": "cf31dd5d9293de4c83cea8821d7dc2ea514a8a24a3d6b5c1fdd25d1e4b41aff3",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.osx-x64.microsoft.netcore.ildasm/10.0.2/runtime.osx-x64.microsoft.netcore.ildasm.10.0.2.nupkg",
+    "version": "10.0.2"
+  }
+]
diff --git a/pkgs/development/compilers/dotnet/10_0_2xx/release-info.json b/pkgs/development/compilers/dotnet/10_0_2xx/release-info.json
new file mode 100644
index 000000000000..34945e5f3bb8
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/10_0_2xx/release-info.json
@@ -0,0 +1,5 @@
+{
+  "tarballHash": "sha256-goXFMhoHd3V4eFevv56YqNfVUDfDfnfmi0roDmaTYHY=",
+  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.10.0.103-servicing.26075.103.centos.10-x64.tar.gz",
+  "artifactsHash": "sha256-cR5qVJhCDC5O5es28aF3KAmD/AFmfuX6P15xh9vH1eM="
+}
diff --git a/pkgs/development/compilers/dotnet/10_0_2xx/release.json b/pkgs/development/compilers/dotnet/10_0_2xx/release.json
new file mode 100644
index 000000000000..3cc95ff44305
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/10_0_2xx/release.json
@@ -0,0 +1,11 @@
+{
+  "release": "10.0.4",
+  "channel": "10.0",
+  "tag": "v10.0.200",
+  "sdkVersion": "10.0.200",
+  "runtimeVersion": "10.0.4",
+  "aspNetCoreVersion": "10.0.4",
+  "sourceRepository": "https://github.com/dotnet/dotnet",
+  "sourceVersion": "40cd698e5cfb2d90f436889726ee01f48d99f3ab",
+  "officialBuildId": "20260219.22"
+}
diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index 7c29449c5985..1f1d89aefd9f 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -175,12 +175,12 @@ pkgs
   sdk_8_0_1xx = if !pkgs.dotnet_8.vmr.meta.broken then pkgs.dotnet_8.sdk else pkgs.sdk_8_0_1xx-bin;
   sdk_9_0_1xx = combineSdk pkgs.dotnet_9.sdk pkgs.sdk_9_0_1xx-bin;
   sdk_10_0_1xx = combineSdk pkgs.dotnet_10.sdk pkgs.sdk_10_0_1xx-bin;
+  sdk_10_0_2xx = combineSdk pkgs.dotnet_10_0_2xx.sdk pkgs.sdk_10_0_2xx-bin;
   sdk_11_0_1xx = combineSdk pkgs.dotnet_11.sdk pkgs.sdk_11_0_1xx-bin;
   # source-built SDK only exists for _1xx feature band
   # https://github.com/dotnet/source-build/issues/3667
   sdk_8_0_4xx = combineSdk sdk_8_0_1xx pkgs.sdk_8_0_4xx-bin;
   sdk_9_0_3xx = combineSdk sdk_9_0_1xx pkgs.sdk_9_0_3xx-bin;
-  sdk_10_0_2xx = combineSdk sdk_10_0_1xx pkgs.sdk_10_0_2xx-bin;
   sdk_8_0 = sdk_8_0_4xx;
   sdk_9_0 = sdk_9_0_3xx;
   sdk_10_0 = sdk_10_0_2xx;
diff --git a/pkgs/development/compilers/dotnet/dotnet.nix b/pkgs/development/compilers/dotnet/dotnet.nix
index f27136912b67..428693e2fa04 100644
--- a/pkgs/development/compilers/dotnet/dotnet.nix
+++ b/pkgs/development/compilers/dotnet/dotnet.nix
@@ -5,7 +5,8 @@
   fetchurl,
   releaseManifestFile,
   releaseInfoFile,
-  bootstrapSdkFile,
+  bootstrapSdkFile ? null,
+  bootstrapSdk ? null,
   allowPrerelease ? false,
   depsFile,
   fallbackTargetPackages,
@@ -13,40 +14,57 @@
   buildDotnetSdk,
 }:
 
+assert bootstrapSdkFile != null || bootstrapSdk != null;
+
 let
   inherit (lib.importJSON releaseInfoFile)
     tarballHash
     artifactsUrl
     artifactsHash
-    bootstrapSdk
     ;
 
-  pkgs = callPackage ./stage1.nix {
-    inherit
-      releaseManifestFile
-      tarballHash
-      depsFile
-      fallbackTargetPackages
-      ;
-    bootstrapSdk = (buildDotnetSdk bootstrapSdkFile).sdk.unwrapped.overrideAttrs (old: {
-      passthru = old.passthru or { } // {
-        artifacts = stdenvNoCC.mkDerivation {
-          name = lib.nameFromURL artifactsUrl ".tar.gz";
+  mkPackages = callPackage ./packages.nix;
 
-          src = fetchurl {
-            url = artifactsUrl;
-            hash = artifactsHash;
-          };
+  vmr =
+    if bootstrapSdk != null then
+      callPackage ./vmr.nix {
+        inherit
+          releaseManifestFile
+          tarballHash
+          ;
+        bootstrapSdk = bootstrapSdk.unwrapped;
+        hasRuntime = false;
+      }
+    else
+      callPackage ./stage1.nix {
+        inherit
+          releaseManifestFile
+          tarballHash
+          depsFile
+          ;
+        bootstrapSdk = (buildDotnetSdk bootstrapSdkFile).sdk.unwrapped.overrideAttrs (old: {
+          passthru = old.passthru or { } // {
+            artifacts = stdenvNoCC.mkDerivation {
+              name = lib.nameFromURL artifactsUrl ".tar.gz";
+
+              src = fetchurl {
+                url = artifactsUrl;
+                hash = artifactsHash;
+              };
 
-          sourceRoot = ".";
+              sourceRoot = ".";
 
-          installPhase = ''
-            mkdir -p $out
-            cp -r * $out/
-          '';
-        };
+              installPhase = ''
+                mkdir -p $out
+                cp -r * $out/
+              '';
+            };
+          };
+        });
       };
-    });
+
+  pkgs = mkPackages {
+    inherit vmr fallbackTargetPackages;
   };
 
 in
diff --git a/pkgs/development/compilers/dotnet/stage0.nix b/pkgs/development/compilers/dotnet/stage0.nix
index 9e5cd658c0d3..ef08f24a024b 100644
--- a/pkgs/development/compilers/dotnet/stage0.nix
+++ b/pkgs/development/compilers/dotnet/stage0.nix
@@ -18,7 +18,6 @@
   releaseManifestFile,
   tarballHash,
   depsFile,
-  fallbackTargetPackages,
   bootstrapSdk,
 }:
 
@@ -44,6 +43,7 @@ let
         tarballHash
         bootstrapSdk
         ;
+      hasRuntime = true;
     }).overrideAttrs
       (old: rec {
         prebuiltPackages = mkNugetDeps {
diff --git a/pkgs/development/compilers/dotnet/stage1.nix b/pkgs/development/compilers/dotnet/stage1.nix
index 056159ff4c4e..71cd8e8873e2 100644
--- a/pkgs/development/compilers/dotnet/stage1.nix
+++ b/pkgs/development/compilers/dotnet/stage1.nix
@@ -7,11 +7,9 @@
   tarballHash,
   depsFile,
   bootstrapSdk,
-  fallbackTargetPackages,
 }@args:
 
 let
-  mkPackages = callPackage ./packages.nix;
   mkVMR = callPackage ./vmr.nix;
 
   stage0 = callPackage ./stage0.nix (
@@ -21,21 +19,15 @@ let
     }
   );
 
-  vmr =
-    (mkVMR {
-      inherit releaseManifestFile tarballHash;
-      bootstrapSdk = stage0.sdk.unwrapped;
-    }).overrideAttrs
-      (old: {
-        passthru = old.passthru or { } // {
-          inherit (stage0.vmr) fetch-drv fetch-deps;
-        };
-      });
-
 in
-mkPackages {
-  inherit vmr fallbackTargetPackages;
-}
-// {
-  stage0 = lib.dontRecurseIntoAttrs stage0;
-}
+(mkVMR {
+  inherit releaseManifestFile tarballHash;
+  bootstrapSdk = stage0.sdk.unwrapped;
+  hasRuntime = true;
+}).overrideAttrs
+  (old: {
+    passthru = old.passthru or { } // {
+      inherit stage0;
+      inherit (stage0.vmr) fetch-drv fetch-deps;
+    };
+  })
diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index 36e1f9e14322..f0a3c97de6a6 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -33,6 +33,7 @@
   bootstrapSdk,
   releaseManifestFile,
   tarballHash,
+  hasRuntime,
 }:
 
 let
@@ -49,7 +50,8 @@ let
   inherit (swiftPackages) swift;
 
   releaseManifest = lib.importJSON releaseManifestFile;
-  inherit (releaseManifest) release sourceRepository tag;
+  inherit (releaseManifest) sourceRepository tag;
+  release = releaseManifest.${if hasRuntime then "release" else "sdkVersion"};
 
   buildRid = dotnetCorePackages.systemToDotnetRid buildPlatform.system;
   targetRid = dotnetCorePackages.systemToDotnetRid targetPlatform.system;
@@ -190,14 +192,14 @@ stdenv.mkDerivation {
       -u //_:Project/_:PropertyGroup/_:BuildNumber -v 0 \
       src/source-build-externals/src/application-insights/.props/_GlobalStaticVersion.props
   ''
-  + ''
+  + lib.optionalString hasRuntime ''
 
     # this fixes compile errors with clang 15 (e.g. darwin)
     substituteInPlace \
       src/runtime/src/native/libs/CMakeLists.txt \
       --replace-fail 'add_compile_options(-Weverything)' 'add_compile_options(-Wall)'
   ''
-  + lib.optionalString (lib.versionAtLeast version "9") (
+  + lib.optionalString (lib.versionAtLeast version "9" && hasRuntime) (
     ''
       # repro.csproj fails to restore due to missing freebsd packages
       xmlstarlet ed \
@@ -247,7 +249,7 @@ stdenv.mkDerivation {
         src/aspnetcore/eng/DotNetBuild.props
     ''
   )
-  + lib.optionalString isLinux (
+  + lib.optionalString (isLinux && hasRuntime) (
     ''
       substituteInPlace \
         src/runtime/src/native/libs/System.Security.Cryptography.Native/opensslshim.c \
@@ -274,7 +276,7 @@ stdenv.mkDerivation {
         --replace-warn 'libicui18nName[64]' 'libicui18nName[256]'
     ''
   )
-  + lib.optionalString isDarwin (
+  + lib.optionalString (isDarwin && hasRuntime) (
     ''
       substituteInPlace \
         src/runtime/src/native/libs/System.Globalization.Native/CMakeLists.txt \
@@ -299,7 +301,7 @@ stdenv.mkDerivation {
         -s \$prev -t elem -n SkipInstallerBuild -v true \
         src/runtime/Directory.Build.props
     ''
-    + lib.optionalString (lib.versionAtLeast version "10") ''
+    + lib.optionalString (lib.versionAtLeast version "10" && hasRuntime) ''
       xmlstarlet ed \
         --inplace \
         -s //Project -t elem -n PropertyGroup \
@@ -321,7 +323,9 @@ stdenv.mkDerivation {
       substituteInPlace \
         src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.targets \
     ''
-    + lib.optionalString (lib.versionAtLeast version "9") "  src/runtime/src/native/managed/native-library.targets \\\n"
+    + lib.optionalString (
+      lib.versionAtLeast version "9" && hasRuntime
+    ) "  src/runtime/src/native/managed/native-library.targets \\\n"
     + ''
         --replace-fail ' -no_code_signature_warning' ""
 
@@ -329,9 +333,11 @@ stdenv.mkDerivation {
       substituteInPlace \
         src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.Unix.targets \
     ''
-    + lib.optionalString (lib.versionOlder version "10") "  src/runtime/src/coreclr/tools/aot/ILCompiler/ILCompiler.csproj \\\n"
+    + lib.optionalString (
+      lib.versionOlder version "10" && hasRuntime
+    ) "  src/runtime/src/coreclr/tools/aot/ILCompiler/ILCompiler.csproj \\\n"
     + "  --replace-fail 'Include=\"-ld_classic\"' \"\"\n"
-    + lib.optionalString (lib.versionOlder version "9") ''
+    + lib.optionalString (lib.versionOlder version "9" && hasRuntime) ''
       # [...]/build.proj(123,5): error : Did not find PDBs for the following SDK files:
       # [...]/build.proj(123,5): error : sdk/8.0.102/System.Resources.Extensions.dll
       # [...]/build.proj(123,5): error : sdk/8.0.102/System.CodeDom.dll
@@ -352,7 +358,6 @@ stdenv.mkDerivation {
     "--no-prebuilts"
     "--with-packages"
     bootstrapSdk.artifacts
-
   ]
   # https://github.com/dotnet/source-build/issues/5286#issuecomment-3097872768
   ++ lib.optional (lib.versionAtLeast version "10") "-p:SkipArcadeSdkImport=true";
@@ -376,11 +381,21 @@ stdenv.mkDerivation {
     ''
     + ''
       ${prepScript} $prepFlags
+    ''
+    + lib.optionalString (!hasRuntime) ''
+      mkdir .shared-components
+      cp -r "${bootstrapSdk.artifacts}"/* .shared-components/
+      chmod +w -R .shared-components/
+      # zip dependencies unzipped in bootstrap installPhase, so they can be found
+      find .shared-components/assets . -name \*.tar -exec gzip -f --fast {} \;
+      buildFlags+=\ --with-shared-components\ "$PWD"/.shared-components
+    ''
+    + ''
 
       runHook postConfigure
     '';
 
-  postConfigure = lib.optionalString (lib.versionAtLeast version "9") ''
+  postConfigure = lib.optionalString (lib.versionAtLeast version "9" && hasRuntime) ''
     # see patch-npm-packages.proj
     typeset -f isScript patchShebangs > src/aspnetcore/patch-shebangs.sh
   '';
@@ -462,6 +477,12 @@ stdenv.mkDerivation {
       done
       popd
 
+    ''
+    # unzip tarballs so we don't break dependency detection
+    + lib.optionalString (lib.versionAtLeast version "10") ''
+      find "$out"/lib/Private.SourceBuilt.Artifacts.*.${targetRid}/assets . -name \*.gz -exec gunzip {} \;
+    ''
+    + ''
       local -r unpacked="$PWD/.unpacked"
       for nupkg in $out/lib/Private.SourceBuilt.Artifacts.*.${targetRid}/{,SourceBuildReferencePackages/}*.nupkg; do
           rm -rf "$unpacked"
