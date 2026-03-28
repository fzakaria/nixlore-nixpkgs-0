From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] dotnet: combine binary and source expressions
Date: Sat, 28 Mar 2026 23:39:19 +0000
Message-ID: <504538.patch.928e583edf9c@nixpkgs.nixlore.dev>
In-Reply-To: <504538@nixpkgs.nixlore.dev>
References: <504538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504538/commits/928e583edf9cdee08afb5f23670a881536e34ae2
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dotnet/10.0.2xx/default.nix     |  11 -
 .../dotnet/10.0.2xx/release-info.json         |   5 -
 .../compilers/dotnet/10.0.2xx/release.json    |  11 -
 .../dotnet/10.0/2xx/release-info.json         |   5 +
 .../compilers/dotnet/10.0/2xx/release.json    |  11 +
 .../compilers/dotnet/10.0/default.nix         |  11 -
 .../compilers/dotnet/11.0/default.nix         |  12 -
 .../compilers/dotnet/8.0/default.nix          |  11 -
 .../compilers/dotnet/9.0/default.nix          |  11 -
 ...gPackageSourcesMappings-don-t-add-em.patch |  30 -
 .../compilers/dotnet/binary/build-dotnet.nix  | 252 ++++++++
 .../compilers/dotnet/binary/sign-apphost.nix  |  11 +
 .../compilers/dotnet/binary/sign-apphost.proj |  17 +
 .../compilers/dotnet/binary/update.sh         | 446 ++++++++++++++
 .../compilers/dotnet/build-dotnet.nix         | 252 --------
 pkgs/development/compilers/dotnet/default.nix | 188 ++----
 pkgs/development/compilers/dotnet/dotnet.nix  |  87 +--
 .../fix-aspnetcore-portable-build.patch       |  25 -
 .../compilers/dotnet/fix-cmake-darwin.patch   |  21 -
 .../compilers/dotnet/fix-prep-script.patch    |  13 -
 .../dotnet/fix-skiperroronprebuilts.patch     |  13 -
 .../development/compilers/dotnet/packages.nix | 267 ---------
 .../compilers/dotnet/patch-npm-packages.proj  |   5 -
 .../dotnet/patch-restored-packages.proj       |   8 -
 .../dotnet/record-downloaded-packages.proj    |  17 -
 .../compilers/dotnet/sign-apphost.nix         |  11 -
 .../compilers/dotnet/sign-apphost.proj        |  17 -
 ...gPackageSourcesMappings-don-t-add-em.patch |  30 +
 .../compilers/dotnet/source/default.nix       | 241 ++++++++
 .../fix-aspnetcore-portable-build.patch       |  25 +
 .../dotnet/source/fix-cmake-darwin.patch      |  21 +
 .../dotnet/source/fix-prep-script.patch       |  13 +
 .../source/fix-skiperroronprebuilts.patch     |  13 +
 .../compilers/dotnet/source/packages.nix      | 267 +++++++++
 .../dotnet/source/patch-npm-packages.proj     |   5 +
 .../source/patch-restored-packages.proj       |   8 +
 .../source/record-downloaded-packages.proj    |  17 +
 .../compilers/dotnet/source/stage0.nix        | 178 ++++++
 .../compilers/dotnet/source/stage1.nix        |  33 ++
 .../dotnet/source/update-dotnet-vmr.sh        | 139 +++++
 .../compilers/dotnet/source/update.nix        |  86 +++
 .../dotnet/source/vmr-compiler-opt-v8.patch   |  49 ++
 .../dotnet/source/vmr-compiler-opt-v9.patch   | 220 +++++++
 .../compilers/dotnet/source/vmr.nix           | 551 ++++++++++++++++++
 pkgs/development/compilers/dotnet/stage0.nix  | 178 ------
 pkgs/development/compilers/dotnet/stage1.nix  |  33 --
 .../compilers/dotnet/update-dotnet-vmr.sh     | 139 -----
 pkgs/development/compilers/dotnet/update.nix  |  86 ---
 pkgs/development/compilers/dotnet/update.sh   | 446 --------------
 .../dotnet/vmr-compiler-opt-v8.patch          |  49 --
 .../dotnet/vmr-compiler-opt-v9.patch          | 220 -------
 pkgs/development/compilers/dotnet/vmr.nix     | 551 ------------------
 52 files changed, 2709 insertions(+), 2657 deletions(-)
 delete mode 100644 pkgs/development/compilers/dotnet/10.0.2xx/default.nix
 delete mode 100644 pkgs/development/compilers/dotnet/10.0.2xx/release-info.json
 delete mode 100644 pkgs/development/compilers/dotnet/10.0.2xx/release.json
 create mode 100644 pkgs/development/compilers/dotnet/10.0/2xx/release-info.json
 create mode 100644 pkgs/development/compilers/dotnet/10.0/2xx/release.json
 delete mode 100644 pkgs/development/compilers/dotnet/10.0/default.nix
 delete mode 100644 pkgs/development/compilers/dotnet/11.0/default.nix
 delete mode 100644 pkgs/development/compilers/dotnet/8.0/default.nix
 delete mode 100644 pkgs/development/compilers/dotnet/9.0/default.nix
 delete mode 100644 pkgs/development/compilers/dotnet/UpdateNuGetConfigPackageSourcesMappings-don-t-add-em.patch
 create mode 100644 pkgs/development/compilers/dotnet/binary/build-dotnet.nix
 create mode 100644 pkgs/development/compilers/dotnet/binary/sign-apphost.nix
 create mode 100644 pkgs/development/compilers/dotnet/binary/sign-apphost.proj
 create mode 100755 pkgs/development/compilers/dotnet/binary/update.sh
 delete mode 100644 pkgs/development/compilers/dotnet/build-dotnet.nix
 delete mode 100644 pkgs/development/compilers/dotnet/fix-aspnetcore-portable-build.patch
 delete mode 100644 pkgs/development/compilers/dotnet/fix-cmake-darwin.patch
 delete mode 100644 pkgs/development/compilers/dotnet/fix-prep-script.patch
 delete mode 100644 pkgs/development/compilers/dotnet/fix-skiperroronprebuilts.patch
 delete mode 100644 pkgs/development/compilers/dotnet/packages.nix
 delete mode 100644 pkgs/development/compilers/dotnet/patch-npm-packages.proj
 delete mode 100644 pkgs/development/compilers/dotnet/patch-restored-packages.proj
 delete mode 100644 pkgs/development/compilers/dotnet/record-downloaded-packages.proj
 delete mode 100644 pkgs/development/compilers/dotnet/sign-apphost.nix
 delete mode 100644 pkgs/development/compilers/dotnet/sign-apphost.proj
 create mode 100644 pkgs/development/compilers/dotnet/source/UpdateNuGetConfigPackageSourcesMappings-don-t-add-em.patch
 create mode 100644 pkgs/development/compilers/dotnet/source/default.nix
 create mode 100644 pkgs/development/compilers/dotnet/source/fix-aspnetcore-portable-build.patch
 create mode 100644 pkgs/development/compilers/dotnet/source/fix-cmake-darwin.patch
 create mode 100644 pkgs/development/compilers/dotnet/source/fix-prep-script.patch
 create mode 100644 pkgs/development/compilers/dotnet/source/fix-skiperroronprebuilts.patch
 create mode 100644 pkgs/development/compilers/dotnet/source/packages.nix
 create mode 100644 pkgs/development/compilers/dotnet/source/patch-npm-packages.proj
 create mode 100644 pkgs/development/compilers/dotnet/source/patch-restored-packages.proj
 create mode 100644 pkgs/development/compilers/dotnet/source/record-downloaded-packages.proj
 create mode 100644 pkgs/development/compilers/dotnet/source/stage0.nix
 create mode 100644 pkgs/development/compilers/dotnet/source/stage1.nix
 create mode 100755 pkgs/development/compilers/dotnet/source/update-dotnet-vmr.sh
 create mode 100644 pkgs/development/compilers/dotnet/source/update.nix
 create mode 100644 pkgs/development/compilers/dotnet/source/vmr-compiler-opt-v8.patch
 create mode 100644 pkgs/development/compilers/dotnet/source/vmr-compiler-opt-v9.patch
 create mode 100644 pkgs/development/compilers/dotnet/source/vmr.nix
 delete mode 100644 pkgs/development/compilers/dotnet/stage0.nix
 delete mode 100644 pkgs/development/compilers/dotnet/stage1.nix
 delete mode 100755 pkgs/development/compilers/dotnet/update-dotnet-vmr.sh
 delete mode 100644 pkgs/development/compilers/dotnet/update.nix
 delete mode 100755 pkgs/development/compilers/dotnet/update.sh
 delete mode 100644 pkgs/development/compilers/dotnet/vmr-compiler-opt-v8.patch
 delete mode 100644 pkgs/development/compilers/dotnet/vmr-compiler-opt-v9.patch
 delete mode 100644 pkgs/development/compilers/dotnet/vmr.nix

diff --git a/pkgs/development/compilers/dotnet/10.0.2xx/default.nix b/pkgs/development/compilers/dotnet/10.0.2xx/default.nix
deleted file mode 100644
index a47eb409fccb..000000000000
--- a/pkgs/development/compilers/dotnet/10.0.2xx/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  callPackage,
-  dotnetCorePackages,
-}:
-callPackage ../dotnet.nix {
-  releaseManifestFile = ./release.json;
-  releaseInfoFile = ./release-info.json;
-  bootstrapSdk = dotnetCorePackages.dotnet_10.sdk;
-  depsFile = ./deps.json;
-  fallbackTargetPackages = dotnetCorePackages.sdk_10_0_2xx-bin.targetPackages;
-}
diff --git a/pkgs/development/compilers/dotnet/10.0.2xx/release-info.json b/pkgs/development/compilers/dotnet/10.0.2xx/release-info.json
deleted file mode 100644
index 585720a4ef47..000000000000
--- a/pkgs/development/compilers/dotnet/10.0.2xx/release-info.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "tarballHash": "sha256-ptjKhN11UPTHG9yaLrQQi3uUlGJjSCOIa7s0PpKBSnU=",
-  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.10.0.103-servicing.26075.103.centos.10-x64.tar.gz",
-  "artifactsHash": "sha256-cR5qVJhCDC5O5es28aF3KAmD/AFmfuX6P15xh9vH1eM="
-}
diff --git a/pkgs/development/compilers/dotnet/10.0.2xx/release.json b/pkgs/development/compilers/dotnet/10.0.2xx/release.json
deleted file mode 100644
index 48f1e150c769..000000000000
--- a/pkgs/development/compilers/dotnet/10.0.2xx/release.json
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  "release": "10.0.5",
-  "channel": "10.0",
-  "tag": "v10.0.201",
-  "sdkVersion": "10.0.201",
-  "runtimeVersion": "10.0.5",
-  "aspNetCoreVersion": "10.0.5",
-  "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "4d3023de605a78ba3e59e50c657eed70f125c68a",
-  "officialBuildId": "20260303.22"
-}
diff --git a/pkgs/development/compilers/dotnet/10.0/2xx/release-info.json b/pkgs/development/compilers/dotnet/10.0/2xx/release-info.json
new file mode 100644
index 000000000000..585720a4ef47
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/10.0/2xx/release-info.json
@@ -0,0 +1,5 @@
+{
+  "tarballHash": "sha256-ptjKhN11UPTHG9yaLrQQi3uUlGJjSCOIa7s0PpKBSnU=",
+  "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.10.0.103-servicing.26075.103.centos.10-x64.tar.gz",
+  "artifactsHash": "sha256-cR5qVJhCDC5O5es28aF3KAmD/AFmfuX6P15xh9vH1eM="
+}
diff --git a/pkgs/development/compilers/dotnet/10.0/2xx/release.json b/pkgs/development/compilers/dotnet/10.0/2xx/release.json
new file mode 100644
index 000000000000..48f1e150c769
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/10.0/2xx/release.json
@@ -0,0 +1,11 @@
+{
+  "release": "10.0.5",
+  "channel": "10.0",
+  "tag": "v10.0.201",
+  "sdkVersion": "10.0.201",
+  "runtimeVersion": "10.0.5",
+  "aspNetCoreVersion": "10.0.5",
+  "sourceRepository": "https://github.com/dotnet/dotnet",
+  "sourceVersion": "4d3023de605a78ba3e59e50c657eed70f125c68a",
+  "officialBuildId": "20260303.22"
+}
diff --git a/pkgs/development/compilers/dotnet/10.0/default.nix b/pkgs/development/compilers/dotnet/10.0/default.nix
deleted file mode 100644
index 6a62a896edca..000000000000
--- a/pkgs/development/compilers/dotnet/10.0/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  callPackage,
-  dotnetCorePackages,
-}:
-callPackage ../dotnet.nix {
-  releaseManifestFile = ./release.json;
-  releaseInfoFile = ./release-info.json;
-  bootstrapSdkFile = ./bootstrap-sdk.nix;
-  depsFile = ./deps.json;
-  fallbackTargetPackages = dotnetCorePackages.sdk_10_0-bin.targetPackages;
-}
diff --git a/pkgs/development/compilers/dotnet/11.0/default.nix b/pkgs/development/compilers/dotnet/11.0/default.nix
deleted file mode 100644
index ad3d2bfb398a..000000000000
--- a/pkgs/development/compilers/dotnet/11.0/default.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  callPackage,
-  dotnetCorePackages,
-}:
-callPackage ../dotnet.nix {
-  releaseManifestFile = ./release.json;
-  releaseInfoFile = ./release-info.json;
-  bootstrapSdkFile = ./bootstrap-sdk.nix;
-  depsFile = ./deps.json;
-  fallbackTargetPackages = dotnetCorePackages.sdk_11_0-bin.targetPackages;
-  allowPrerelease = true;
-}
diff --git a/pkgs/development/compilers/dotnet/8.0/default.nix b/pkgs/development/compilers/dotnet/8.0/default.nix
deleted file mode 100644
index bd2b3754bb93..000000000000
--- a/pkgs/development/compilers/dotnet/8.0/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  callPackage,
-  dotnetCorePackages,
-}:
-callPackage ../dotnet.nix {
-  releaseManifestFile = ./release.json;
-  releaseInfoFile = ./release-info.json;
-  bootstrapSdkFile = ./bootstrap-sdk.nix;
-  depsFile = ./deps.json;
-  fallbackTargetPackages = dotnetCorePackages.sdk_8_0-bin.targetPackages;
-}
diff --git a/pkgs/development/compilers/dotnet/9.0/default.nix b/pkgs/development/compilers/dotnet/9.0/default.nix
deleted file mode 100644
index ef192830f8a3..000000000000
--- a/pkgs/development/compilers/dotnet/9.0/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  callPackage,
-  dotnetCorePackages,
-}:
-callPackage ../dotnet.nix {
-  releaseManifestFile = ./release.json;
-  releaseInfoFile = ./release-info.json;
-  bootstrapSdkFile = ./bootstrap-sdk.nix;
-  depsFile = ./deps.json;
-  fallbackTargetPackages = dotnetCorePackages.sdk_9_0-bin.targetPackages;
-}
diff --git a/pkgs/development/compilers/dotnet/UpdateNuGetConfigPackageSourcesMappings-don-t-add-em.patch b/pkgs/development/compilers/dotnet/UpdateNuGetConfigPackageSourcesMappings-don-t-add-em.patch
deleted file mode 100644
index 089b8b0fcaab..000000000000
--- a/pkgs/development/compilers/dotnet/UpdateNuGetConfigPackageSourcesMappings-don-t-add-em.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-From 93137ea040472f4042dd186427699ad249e7251b Mon Sep 17 00:00:00 2001
-From: David McFarland <corngood@gmail.com>
-Date: Sun, 22 Sep 2024 16:41:07 -0300
-Subject: [PATCH] UpdateNuGetConfigPackageSourcesMappings: don't add empty
- mappings
-
----
- .../UpdateNuGetConfigPackageSourcesMappings.cs              | 6 +++++-
- 1 file changed, 5 insertions(+), 1 deletion(-)
-
-diff --git a/eng/tools/tasks/Microsoft.DotNet.UnifiedBuild.Tasks/UpdateNuGetConfigPackageSourcesMappings.cs b/eng/tools/tasks/Microsoft.DotNet.UnifiedBuild.Tasks/UpdateNuGetConfigPackageSourcesMappings.cs
-index 3b188c1801..9b7050ef46 100644
---- a/eng/tools/tasks/Microsoft.DotNet.UnifiedBuild.Tasks/UpdateNuGetConfigPackageSourcesMappings.cs
-+++ b/eng/tools/tasks/Microsoft.DotNet.UnifiedBuild.Tasks/UpdateNuGetConfigPackageSourcesMappings.cs
-@@ -115,7 +115,11 @@ namespace Microsoft.DotNet.UnifiedBuild.Tasks
-                 // Skip sources with zero package patterns
-                 if (allSourcesPackages[packageSource]?.Count > 0)
-                 {
--                    pkgSrcMappingClearElement.AddAfterSelf(GetPackageMappingsElementForSource(packageSource));
-+                    var pkgSrc = GetPackageMappingsElementForSource(packageSource);
-+                    if (pkgSrc.Elements().Any())
-+                    {
-+                        pkgSrcMappingClearElement.AddAfterSelf(pkgSrc);
-+                    }
-                 }
-             }
- 
--- 
-2.46.0
-
diff --git a/pkgs/development/compilers/dotnet/binary/build-dotnet.nix b/pkgs/development/compilers/dotnet/binary/build-dotnet.nix
new file mode 100644
index 000000000000..c027e206b63b
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/binary/build-dotnet.nix
@@ -0,0 +1,252 @@
+{
+  type,
+  version,
+  srcs,
+  commonPackages ? null,
+  hostPackages ? null,
+  targetPackages ? null,
+  runtime ? null,
+  aspnetcore ? null,
+}:
+
+assert builtins.elem type [
+  "aspnetcore"
+  "runtime"
+  "sdk"
+];
+assert
+  if type == "sdk" then
+    commonPackages != null
+    && hostPackages != null
+    && targetPackages != null
+    && runtime != null
+    && aspnetcore != null
+  else
+    true;
+
+{
+  lib,
+  stdenv,
+  fetchurl,
+  writeText,
+  autoPatchelfHook,
+  makeWrapper,
+  libunwind,
+  icu,
+  libuuid,
+  zlib,
+  libkrb5,
+  openssl,
+  curl,
+  lttng-ust_2_12,
+  testers,
+  runCommand,
+  writeShellScript,
+  mkNugetDeps,
+  callPackage,
+  systemToDotnetRid,
+  xmlstarlet,
+}:
+
+let
+  pname =
+    if type == "aspnetcore" then
+      "aspnetcore-runtime"
+    else if type == "runtime" then
+      "dotnet-runtime"
+    else
+      "dotnet-sdk";
+
+  descriptions = {
+    aspnetcore = "ASP.NET Core Runtime ${version}";
+    runtime = ".NET Runtime ${version}";
+    sdk = ".NET SDK ${version}";
+  };
+
+  mkWrapper = callPackage ../wrapper.nix { };
+
+  hostRid = systemToDotnetRid stdenv.hostPlatform.system;
+  targetRid = systemToDotnetRid stdenv.targetPlatform.system;
+
+  sigtool = callPackage ../sigtool.nix { };
+  signAppHost = callPackage ./sign-apphost.nix { };
+
+  hasILCompiler = lib.versionAtLeast version (if hostRid == "osx-arm64" then "8" else "7");
+
+  extraTargets = writeText "extra.targets" (
+    ''
+      <Project>
+    ''
+    + lib.optionalString hasILCompiler ''
+      <ItemGroup>
+        <CustomLinkerArg Include="-Wl,-rpath,'${
+          lib.makeLibraryPath [
+            icu
+            zlib
+            openssl
+          ]
+        }'" />
+      </ItemGroup>
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      <Import Project="${signAppHost}" />
+    ''
+    + ''
+      </Project>
+    ''
+  );
+
+in
+mkWrapper type (
+  stdenv.mkDerivation (finalAttrs: {
+    inherit pname version;
+
+    # Some of these dependencies are `dlopen()`ed.
+    nativeBuildInputs = [
+      makeWrapper
+    ]
+    ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook
+    ++ lib.optionals (type == "sdk" && stdenv.hostPlatform.isDarwin) [
+      xmlstarlet
+      sigtool
+    ];
+
+    buildInputs = [
+      stdenv.cc.cc
+      zlib
+      icu
+      libkrb5
+      curl
+      xmlstarlet
+    ]
+    ++ lib.optional stdenv.hostPlatform.isLinux lttng-ust_2_12;
+
+    src = fetchurl (
+      srcs.${hostRid} or (throw "Missing source (url and hash) for host RID: ${hostRid}")
+    );
+
+    sourceRoot = ".";
+
+    postPatch =
+      if type == "sdk" then
+        (
+          ''
+            xmlstarlet ed \
+              --inplace \
+              -s //_:Project -t elem -n Import \
+              -i \$prev -t attr -n Project -v "${extraTargets}" \
+              sdk/*/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets
+          ''
+          + lib.optionalString (stdenv.hostPlatform.isDarwin && lib.versionOlder version "10") ''
+            codesign --remove-signature packs/Microsoft.NETCore.App.Host.osx-*/*/runtimes/osx-*/native/{apphost,singlefilehost}
+          ''
+        )
+      else
+        null;
+
+    dontPatchELF = true;
+    noDumpEnvVars = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/share/doc/$pname/$version
+      mv LICENSE.txt $out/share/doc/$pname/$version/
+      mv ThirdPartyNotices.txt $out/share/doc/$pname/$version/
+
+      mkdir -p $out/share/dotnet
+      cp -r ./ $out/share/dotnet
+
+      mkdir -p $out/bin
+      ln -s $out/share/dotnet/dotnet $out/bin/dotnet
+
+      runHook postInstall
+    '';
+
+    # Tell autoPatchelf about runtime dependencies.
+    # (postFixup phase is run before autoPatchelfHook.)
+    postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf \
+        --add-needed libicui18n.so \
+        --add-needed libicuuc.so \
+        $out/share/dotnet/shared/Microsoft.NETCore.App/*/libcoreclr.so \
+        $out/share/dotnet/shared/Microsoft.NETCore.App/*/*System.Globalization.Native.so \
+        $out/share/dotnet/packs/Microsoft.NETCore.App.Host.${hostRid}/*/runtimes/${hostRid}/native/*host
+      patchelf \
+        --add-needed libgssapi_krb5.so \
+        $out/share/dotnet/shared/Microsoft.NETCore.App/*/*System.Net.Security.Native.so \
+        $out/share/dotnet/packs/Microsoft.NETCore.App.Host.${hostRid}/*/runtimes/${hostRid}/native/*host
+      patchelf \
+        --add-needed libssl.so \
+        $out/share/dotnet/shared/Microsoft.NETCore.App/*/*System.Security.Cryptography.Native.OpenSsl.so \
+        $out/share/dotnet/packs/Microsoft.NETCore.App.Host.${hostRid}/*/runtimes/${hostRid}/native/*host
+    '';
+
+    # fixes: Could not load ICU data. UErrorCode: 2
+    propagatedSandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      (allow file-read* (subpath "/usr/share/icu"))
+      (allow file-read* (subpath "/private/var/db/mds/system"))
+      (allow mach-lookup (global-name "com.apple.SecurityServer")
+                         (global-name "com.apple.system.opendirectoryd.membership"))
+    '';
+
+    passthru = {
+      inherit icu hasILCompiler;
+    }
+    // lib.optionalAttrs (type == "sdk") (
+      let
+        # force evaluation of the SDK package to ensure evaluation failures
+        # (e.g. due to vulnerabilities) propagate to the nuget packages
+        forceSDKEval = builtins.seq finalAttrs.finalPackage.drvPath;
+      in
+      {
+        packages = map forceSDKEval (
+          commonPackages ++ hostPackages.${hostRid} ++ targetPackages.${targetRid}
+        );
+        targetPackages = lib.mapAttrs (_: map forceSDKEval) targetPackages;
+        inherit runtime aspnetcore;
+
+        updateScript =
+          let
+            majorVersion = lib.concatStringsSep "." (lib.take 2 (lib.splitVersion version));
+          in
+          [
+            ./update.sh
+            majorVersion
+          ];
+      }
+    );
+
+    meta = {
+      description = builtins.getAttr type descriptions;
+      homepage = "https://dotnet.github.io/";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        kuznero
+        mdarocha
+        corngood
+      ];
+      mainProgram = "dotnet";
+      platforms = lib.filter (
+        platform:
+        let
+          e = builtins.tryEval (systemToDotnetRid platform);
+        in
+        e.success && srcs ? "${e.value}"
+      ) lib.platforms.all;
+      sourceProvenance = with lib.sourceTypes; [
+        binaryBytecode
+        binaryNativeCode
+      ];
+      knownVulnerabilities =
+        lib.optionals
+          (lib.elem (lib.head (lib.splitVersion version)) [
+            "6"
+            "7"
+          ])
+          [
+            "Dotnet SDK ${version} is EOL, please use 8.0 (LTS) or 9.0 (Current)"
+          ];
+    };
+  })
+)
diff --git a/pkgs/development/compilers/dotnet/binary/sign-apphost.nix b/pkgs/development/compilers/dotnet/binary/sign-apphost.nix
new file mode 100644
index 000000000000..0b73540a29e1
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/binary/sign-apphost.nix
@@ -0,0 +1,11 @@
+{
+  replaceVars,
+  callPackage,
+}:
+let
+  sigtool = callPackage ../sigtool.nix { };
+
+in
+replaceVars ./sign-apphost.proj {
+  codesign = "${sigtool}/bin/codesign";
+}
diff --git a/pkgs/development/compilers/dotnet/binary/sign-apphost.proj b/pkgs/development/compilers/dotnet/binary/sign-apphost.proj
new file mode 100644
index 000000000000..ee7e86248330
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/binary/sign-apphost.proj
@@ -0,0 +1,17 @@
+<Project>
+  <Target Name="SignAppHost" AfterTargets="_CreateAppHost"
+          Condition="'$(AppHostIntermediatePath)' != ''
+                     and ($(RuntimeIdentifier.StartsWith('osx')) or $(AppHostRuntimeIdentifier.StartsWith('osx')))">
+    <Exec Command='@codesign@ -f -s - "$(AppHostIntermediatePath)" 2>&amp;1'/>
+  </Target>
+  <Target Name="UnsignBundle" BeforeTargets="GenerateSingleFileBundle"
+          Condition="'$(PublishedSingleFileName)' != ''
+                     and ($(RuntimeIdentifier.StartsWith('osx')) or $(AppHostRuntimeIdentifier.StartsWith('osx')))">
+    <Exec Command='@codesign@ --remove-signature "@(FilesToBundle)" 2>&amp;1' Condition="'%(FilesToBundle.RelativePath)' == '$(PublishedSingleFileName)'"/>
+  </Target>
+  <Target Name="SignBundle" AfterTargets="GenerateSingleFileBundle"
+          Condition="'$(PublishedSingleFilePath)' != ''
+                     and ($(RuntimeIdentifier.StartsWith('osx')) or $(AppHostRuntimeIdentifier.StartsWith('osx')))">
+    <Exec Command='@codesign@ -f -s - "$(PublishedSingleFilePath)" 2>&amp;1'/>
+  </Target>
+</Project>
diff --git a/pkgs/development/compilers/dotnet/binary/update.sh b/pkgs/development/compilers/dotnet/binary/update.sh
new file mode 100755
index 000000000000..aff85a32ecad
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/binary/update.sh
@@ -0,0 +1,446 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p curl jq nix gnused nixfmt
+# shellcheck shell=bash
+
+set -Eeuo pipefail
+shopt -s inherit_errexit
+
+trap 'exit 1' ERR
+
+rids=({linux-{,musl-}{arm,arm64,x64},osx-{arm64,x64},win-{arm64,x64,x86}})
+
+release () {
+    local content="$1"
+    local version="$2"
+
+    jq -er '.releases[] | select(."release-version" == "'"$version"'")' <<< "$content"
+}
+
+release_files () {
+    local release="$1"
+    local expr="$2"
+
+    jq -er '[('"$expr"').files[] | select(.name | test("^.*.tar.gz$"))]' <<< "$release"
+}
+
+release_platform_attr () {
+    local release_files="$1"
+    local platform="$2"
+    local attr="$3"
+
+    jq -r '.[] | select((.rid == "'"$platform"'") and (.name | contains("-composite-") or contains("-pack-") | not)) | ."'"$attr"'"' <<< "$release_files"
+}
+
+platform_sources () {
+    local release_files="$1"
+
+    echo "srcs = {"
+    for rid in "${rids[@]}"; do
+        local url hash
+
+        url=$(release_platform_attr "$release_files" "$rid" url)
+        hash=$(release_platform_attr "$release_files" "$rid" hash)
+
+        [[ -z "$url" || -z "$hash" ]] && continue
+
+        hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 "$hash")
+
+        echo "      $rid = {
+        url = \"$url\";
+        hash = \"$hash\";
+      };"
+    done
+    echo "    };"
+}
+
+nuget_index="$(curl -fsSL "https://api.nuget.org/v3/index.json")"
+
+get_nuget_resource() {
+    jq -er '.resources[] | select(."@type" == "'"$1"'")."@id"' <<<"$nuget_index"
+}
+
+nuget_package_base_url="$(get_nuget_resource "PackageBaseAddress/3.0.0")"
+nuget_registration_base_url="$(get_nuget_resource "RegistrationsBaseUrl/3.6.0")"
+
+generate_package_list() {
+    local version="$1" indent="$2"
+    shift 2
+    local pkgs=( "$@" ) pkg url hash catalog_url catalog hash_algorithm
+
+    for pkg in "${pkgs[@]}"; do
+        url=${nuget_package_base_url}${pkg,,}/${version,,}/${pkg,,}.${version,,}.nupkg
+
+        if hash=$(curl -s --head "$url" -o /dev/null -w '%header{x-ms-meta-sha512}') && [[ -n "$hash" ]]; then
+            # Undocumented fast path for nuget.org
+            # https://github.com/NuGet/NuGetGallery/issues/9433#issuecomment-1472286080
+            hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 "$hash")
+        elif {
+            catalog_url=$(curl -sL --compressed "${nuget_registration_base_url}${pkg,,}/${version,,}.json" | jq -r ".catalogEntry") && [[ -n "$catalog_url" ]] &&
+            catalog=$(curl -sL "$catalog_url") && [[ -n "$catalog" ]] &&
+            hash_algorithm="$(jq -er '.packageHashAlgorithm' <<<"$catalog")"&& [[ -n "$hash_algorithm" ]] &&
+            hash=$(jq -er '.packageHash' <<<"$catalog") && [[ -n "$hash" ]]
+        }; then
+            # Documented but slower path (requires 2 requests)
+            hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo "${hash_algorithm,,}" "$hash")
+        elif hash=$(nix-prefetch-url "$url" --type sha512); then
+            # Fallback to downloading and hashing locally
+            echo "Failed to fetch hash from nuget for $url, falling back to downloading locally" >&2
+            hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 "$hash")
+        else
+            echo "Failed to fetch hash for $url" >&2
+            exit 1
+        fi
+
+        echo "$indent(fetchNupkg { pname = \"${pkg}\"; version = \"${version}\"; hash = \"${hash}\"; })"
+    done
+}
+
+versionAtLeast () {
+    local cur_version=$1 min_version=$2
+    printf "%s\0%s" "$min_version" "$cur_version" | sort -zVC
+}
+
+# These packages are implicitly references by the build process,
+# based on the specific project configurations (RIDs, used features, etc.)
+# They are always referenced with the same version as the SDK used for building.
+# Since we lock nuget dependencies, when these packages are included in the generated
+# lock files (deps.nix), every update of SDK required those lock files to be
+# updated to reflect the new versions of these packages - otherwise, the build
+# would fail due to missing dependencies.
+#
+# Moving them to a separate list stored alongside the SDK package definitions,
+# and implicitly including them along in buildDotnetModule allows us
+# to make updating .NET SDK packages a lot easier - we now just update
+# the versions of these packages in one place, and all packages that
+# use buildDotnetModule continue building with the new .NET version without changes.
+#
+# Keep in mind that there is no canonical list of these implicitly
+# referenced packages - this list was created based on looking into
+# the deps.nix files of existing packages, and which dependencies required
+# updating after a SDK version bump.
+#
+# Due to this, make sure to check if new SDK versions introduce any new packages.
+# This should not happend in minor or bugfix updates, but probably happens
+# with every new major .NET release.
+aspnetcore_packages () {
+    local version=$1
+    local pkgs=(
+        Microsoft.AspNetCore.App.Ref
+    )
+
+    if versionAtLeast "$version" 10; then
+        pkgs+=(
+            Microsoft.AspNetCore.App.Internal.Assets
+        )
+    fi
+
+    generate_package_list "$version" '    ' "${pkgs[@]}"
+}
+
+aspnetcore_target_packages () {
+    local version=$1
+    local rid=$2
+    local pkgs=(
+        "Microsoft.AspNetCore.App.Runtime.$rid"
+    )
+
+    generate_package_list "$version" '      ' "${pkgs[@]}"
+}
+
+netcore_packages () {
+    local version=$1
+    local pkgs=(
+        Microsoft.NETCore.DotNetAppHost
+        Microsoft.NETCore.App.Ref
+    )
+
+    if ! versionAtLeast "$version" 9; then
+        pkgs+=(
+            Microsoft.NETCore.DotNetHost
+            Microsoft.NETCore.DotNetHostPolicy
+            Microsoft.NETCore.DotNetHostResolver
+        )
+    fi
+
+    if versionAtLeast "$version" 7; then
+        pkgs+=(
+            Microsoft.DotNet.ILCompiler
+        )
+    fi
+
+    if versionAtLeast "$version" 8; then
+        pkgs+=(
+            Microsoft.NET.ILLink.Tasks
+        )
+    fi
+
+    generate_package_list "$version" '    ' "${pkgs[@]}"
+}
+
+netcore_host_packages () {
+    local version=$1
+    local rid=$2
+    local pkgs=(
+        "Microsoft.NETCore.App.Crossgen2.$rid"
+    )
+
+    local min_ilcompiler=
+    case "$rid" in
+        linux-musl-arm) ;;
+        linux-arm) ;;
+        win-x86) ;;
+        osx-arm64) min_ilcompiler=8 ;;
+        *) min_ilcompiler=7 ;;
+    esac
+
+    if [[ -n "$min_ilcompiler" ]] && versionAtLeast "$version" "$min_ilcompiler"; then
+        pkgs+=(
+            "runtime.$rid.Microsoft.DotNet.ILCompiler"
+        )
+    fi
+
+    generate_package_list "$version" '      ' "${pkgs[@]}"
+}
+
+netcore_target_packages () {
+    local version=$1
+    local rid=$2
+    local pkgs=(
+        "Microsoft.NETCore.App.Host.$rid"
+        "Microsoft.NETCore.App.Runtime.$rid"
+        "runtime.$rid.Microsoft.NETCore.DotNetAppHost"
+    )
+
+    if ! versionAtLeast "$version" 9; then
+        pkgs+=(
+            "runtime.$rid.Microsoft.NETCore.DotNetHost"
+            "runtime.$rid.Microsoft.NETCore.DotNetHostPolicy"
+            "runtime.$rid.Microsoft.NETCore.DotNetHostResolver"
+        )
+        case "$rid" in
+            linux-musl-arm*) ;;
+            win-arm64) ;;
+            *) pkgs+=(
+                     "Microsoft.NETCore.App.Runtime.Mono.$rid"
+                 ) ;;
+        esac
+    fi
+
+    if versionAtLeast "$version" 10; then
+        pkgs+=(
+            "Microsoft.NETCore.App.Runtime.NativeAOT.$rid"
+        )
+    fi
+
+    generate_package_list "$version" '      ' "${pkgs[@]}"
+}
+
+usage () {
+    echo "Usage: $pname [[--sdk] [-o output] sem-version] ...
+Get updated dotnet src (platform - url & sha512) expressions for specified versions
+
+Exit codes:
+  0 Success
+  1 Failure
+  2 Release not found
+
+Examples:
+  $pname 6.0.14 7.0.201    - specific x.y.z versions
+  $pname 6.0 7.0           - latest x.y versions
+" >&2
+}
+
+update() {
+    local -r sem_version=$1 sdk=$2
+    local output=$3
+
+    local patch_specified=false
+    # Check if a patch was specified as an argument.
+    # If so, generate file for the specific version.
+    # If only x.y version was provided, get the latest patch
+    # version of the given x.y version.
+    if [[ "$sem_version" =~ ^[0-9]{1,}\.[0-9]{1,}\.[0-9]{1,} ]]; then
+        patch_specified=true
+    elif [[ ! "$sem_version" =~ ^[0-9]{1,}\.[0-9]{1,}$ ]]; then
+        usage
+        return 1
+    fi
+
+    : ${output:="$(realpath "$(dirname "${BASH_SOURCE[0]}")")"/$sem_version/releases.nix}
+    echo "Generating $output"
+
+    # Make sure the x.y version is properly passed to .NET release metadata url.
+    # Then get the json file and parse it to find the latest patch release.
+    local major_minor content major_minor_patch
+    major_minor=$(sed 's/^\([0-9]*\.[0-9]*\).*$/\1/' <<< "$sem_version")
+    content=$(curl -fsSL https://dotnetcli.blob.core.windows.net/dotnet/release-metadata/"$major_minor"/releases.json)
+    if [[ -n $sdk ]]; then
+        trap '' ERR
+        major_minor_patch=$(
+            jq -er --arg version "$sem_version" '
+                .releases[] |
+                select(.sdks[].version == $version) |
+                ."release-version"' <<< "$content" || if [[ $? == 4 ]]; then exit 2; else exit 1; fi)
+        trap 'exit 1' ERR
+    else
+        major_minor_patch=$([ "$patch_specified" == true ] && echo "$sem_version" || jq -er '."latest-release"' <<< "$content")
+    fi
+    local major_minor_underscore=${major_minor/./_}
+
+    local release_content aspnetcore_version runtime_version
+    local -a sdk_versions
+
+    release_content=$(release "$content" "$major_minor_patch")
+    aspnetcore_version=$(jq -er '."aspnetcore-runtime".version' <<< "$release_content")
+    runtime_version=$(jq -er '.runtime.version' <<< "$release_content")
+
+    if [[ -n $sdk ]]; then
+        sdk_versions=("$sem_version")
+    else
+        mapfile -t sdk_versions < <(jq -er '.sdks[] | .version' <<< "$release_content" | sort -rn)
+    fi
+
+    # If patch was not specified, check if the package is already the latest version
+    # If it is, exit early
+    if [ "$patch_specified" == false ] && [ -f "$output" ]; then
+        local -a versions
+        IFS= readarray -d '' versions < <(
+            nix-instantiate --eval --json -E "{ output }: with (import output {
+                buildAspNetCore = { ... }: {};
+                buildNetSdk = { version, ... }: { inherit version; };
+                buildNetRuntime = { version, ... }: { inherit version; };
+                fetchNupkg = { ... }: {};
+            }); (x: builtins.deepSeq x x) [
+                runtime_${major_minor_underscore}.version
+                sdk_${major_minor_underscore}.version
+            ]" --argstr output "$output" | jq -e --raw-output0 .[])
+        if [[ "${versions[0]}" == "$major_minor_patch" && "${versions[1]}" == "${sdk_versions[0]}" ]]; then
+            echo "Nothing to update."
+            return
+        fi
+    fi
+
+    local aspnetcore_files runtime_files
+    aspnetcore_files="$(release_files "$release_content" .\"aspnetcore-runtime\")"
+    runtime_files="$(release_files "$release_content" .runtime)"
+
+    local channel_version support_phase
+    channel_version=$(jq -er '."channel-version"' <<< "$content")
+    support_phase=$(jq -er '."support-phase"' <<< "$content")
+
+    local aspnetcore_sources runtime_sources
+    aspnetcore_sources="$(platform_sources "$aspnetcore_files")"
+    runtime_sources="$(platform_sources "$runtime_files")"
+
+    result=$(mktemp -t dotnet-XXXXXX.nix)
+    trap "rm -f $result" TERM INT EXIT
+
+    (
+        echo "{ buildAspNetCore, buildNetRuntime, buildNetSdk, fetchNupkg }:
+
+# v$channel_version ($support_phase)
+
+let
+  commonPackages = ["
+        aspnetcore_packages "${aspnetcore_version}"
+        netcore_packages "${runtime_version}"
+        echo "  ];
+
+  hostPackages = {"
+        for rid in "${rids[@]}"; do
+            echo "    $rid = ["
+            netcore_host_packages "${runtime_version}" "$rid"
+            echo "    ];"
+        done
+        echo "  };
+
+  targetPackages = {"
+        for rid in "${rids[@]}"; do
+            echo "    $rid = ["
+            aspnetcore_target_packages "${aspnetcore_version}" "$rid"
+            netcore_target_packages "${runtime_version}" "$rid"
+            echo "    ];"
+        done
+        echo "  };
+
+in rec {
+  release_$major_minor_underscore = \"$major_minor_patch\";
+
+  aspnetcore_$major_minor_underscore = buildAspNetCore {
+    version = \"${aspnetcore_version}\";
+    $aspnetcore_sources
+  };
+
+  runtime_$major_minor_underscore = buildNetRuntime {
+    version = \"${runtime_version}\";
+    $runtime_sources
+  };"
+
+        local -A feature_bands
+        unset latest_sdk
+
+        for sdk_version in "${sdk_versions[@]}"; do
+            local sdk_base_version=${sdk_version%-*}
+            local feature_band=${sdk_base_version:0:-2}xx
+            # sometimes one release has e.g. both 8.0.202 and 8.0.203
+            [[ ! ${feature_bands[$feature_band]+true} ]] || continue
+            feature_bands[$feature_band]=$sdk_version
+            local sdk_files sdk_sources
+            sdk_files="$(release_files "$release_content" ".sdks[] | select(.version == \"$sdk_version\")")"
+            sdk_sources="$(platform_sources "$sdk_files")"
+            local sdk_attrname=sdk_${feature_band//./_}
+            [[ -v latest_sdk ]] || local latest_sdk=$sdk_attrname
+
+            echo "
+  $sdk_attrname = buildNetSdk {
+    version = \"${sdk_version}\";
+    $sdk_sources
+    inherit commonPackages hostPackages targetPackages;
+    runtime = runtime_$major_minor_underscore;
+    aspnetcore = aspnetcore_$major_minor_underscore;
+  };"
+        done
+
+        if [[ -n $sdk ]]; then
+            echo "
+  sdk = sdk_$major_minor_underscore;
+"
+        fi
+
+        echo "
+  sdk_$major_minor_underscore = $latest_sdk;
+}"
+        )> "$result"
+
+    nixfmt "$result"
+    cp "$result" "$output"
+    echo "Generated $output"
+}
+
+main () {
+    local pname sdk output
+    pname=$(basename "$0")
+
+        sdk=
+        output=
+
+        while [ $# -gt 0 ]; do
+            case $1 in
+                --sdk)
+                    shift
+                    sdk=1
+                    ;;
+                -o)
+                    shift
+                    output=$1
+                    shift
+                    ;;
+                *)
+                    update "$1" "$sdk" "$output"
+                    shift
+                    ;;
+            esac
+        done
+}
+
+main "$@"
diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
deleted file mode 100644
index 13e47c95b320..000000000000
--- a/pkgs/development/compilers/dotnet/build-dotnet.nix
+++ /dev/null
@@ -1,252 +0,0 @@
-{
-  type,
-  version,
-  srcs,
-  commonPackages ? null,
-  hostPackages ? null,
-  targetPackages ? null,
-  runtime ? null,
-  aspnetcore ? null,
-}:
-
-assert builtins.elem type [
-  "aspnetcore"
-  "runtime"
-  "sdk"
-];
-assert
-  if type == "sdk" then
-    commonPackages != null
-    && hostPackages != null
-    && targetPackages != null
-    && runtime != null
-    && aspnetcore != null
-  else
-    true;
-
-{
-  lib,
-  stdenv,
-  fetchurl,
-  writeText,
-  autoPatchelfHook,
-  makeWrapper,
-  libunwind,
-  icu,
-  libuuid,
-  zlib,
-  libkrb5,
-  openssl,
-  curl,
-  lttng-ust_2_12,
-  testers,
-  runCommand,
-  writeShellScript,
-  mkNugetDeps,
-  callPackage,
-  systemToDotnetRid,
-  xmlstarlet,
-}:
-
-let
-  pname =
-    if type == "aspnetcore" then
-      "aspnetcore-runtime"
-    else if type == "runtime" then
-      "dotnet-runtime"
-    else
-      "dotnet-sdk";
-
-  descriptions = {
-    aspnetcore = "ASP.NET Core Runtime ${version}";
-    runtime = ".NET Runtime ${version}";
-    sdk = ".NET SDK ${version}";
-  };
-
-  mkWrapper = callPackage ./wrapper.nix { };
-
-  hostRid = systemToDotnetRid stdenv.hostPlatform.system;
-  targetRid = systemToDotnetRid stdenv.targetPlatform.system;
-
-  sigtool = callPackage ./sigtool.nix { };
-  signAppHost = callPackage ./sign-apphost.nix { };
-
-  hasILCompiler = lib.versionAtLeast version (if hostRid == "osx-arm64" then "8" else "7");
-
-  extraTargets = writeText "extra.targets" (
-    ''
-      <Project>
-    ''
-    + lib.optionalString hasILCompiler ''
-      <ItemGroup>
-        <CustomLinkerArg Include="-Wl,-rpath,'${
-          lib.makeLibraryPath [
-            icu
-            zlib
-            openssl
-          ]
-        }'" />
-      </ItemGroup>
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      <Import Project="${signAppHost}" />
-    ''
-    + ''
-      </Project>
-    ''
-  );
-
-in
-mkWrapper type (
-  stdenv.mkDerivation (finalAttrs: {
-    inherit pname version;
-
-    # Some of these dependencies are `dlopen()`ed.
-    nativeBuildInputs = [
-      makeWrapper
-    ]
-    ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook
-    ++ lib.optionals (type == "sdk" && stdenv.hostPlatform.isDarwin) [
-      xmlstarlet
-      sigtool
-    ];
-
-    buildInputs = [
-      stdenv.cc.cc
-      zlib
-      icu
-      libkrb5
-      curl
-      xmlstarlet
-    ]
-    ++ lib.optional stdenv.hostPlatform.isLinux lttng-ust_2_12;
-
-    src = fetchurl (
-      srcs.${hostRid} or (throw "Missing source (url and hash) for host RID: ${hostRid}")
-    );
-
-    sourceRoot = ".";
-
-    postPatch =
-      if type == "sdk" then
-        (
-          ''
-            xmlstarlet ed \
-              --inplace \
-              -s //_:Project -t elem -n Import \
-              -i \$prev -t attr -n Project -v "${extraTargets}" \
-              sdk/*/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets
-          ''
-          + lib.optionalString (stdenv.hostPlatform.isDarwin && lib.versionOlder version "10") ''
-            codesign --remove-signature packs/Microsoft.NETCore.App.Host.osx-*/*/runtimes/osx-*/native/{apphost,singlefilehost}
-          ''
-        )
-      else
-        null;
-
-    dontPatchELF = true;
-    noDumpEnvVars = true;
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/share/doc/$pname/$version
-      mv LICENSE.txt $out/share/doc/$pname/$version/
-      mv ThirdPartyNotices.txt $out/share/doc/$pname/$version/
-
-      mkdir -p $out/share/dotnet
-      cp -r ./ $out/share/dotnet
-
-      mkdir -p $out/bin
-      ln -s $out/share/dotnet/dotnet $out/bin/dotnet
-
-      runHook postInstall
-    '';
-
-    # Tell autoPatchelf about runtime dependencies.
-    # (postFixup phase is run before autoPatchelfHook.)
-    postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-      patchelf \
-        --add-needed libicui18n.so \
-        --add-needed libicuuc.so \
-        $out/share/dotnet/shared/Microsoft.NETCore.App/*/libcoreclr.so \
-        $out/share/dotnet/shared/Microsoft.NETCore.App/*/*System.Globalization.Native.so \
-        $out/share/dotnet/packs/Microsoft.NETCore.App.Host.${hostRid}/*/runtimes/${hostRid}/native/*host
-      patchelf \
-        --add-needed libgssapi_krb5.so \
-        $out/share/dotnet/shared/Microsoft.NETCore.App/*/*System.Net.Security.Native.so \
-        $out/share/dotnet/packs/Microsoft.NETCore.App.Host.${hostRid}/*/runtimes/${hostRid}/native/*host
-      patchelf \
-        --add-needed libssl.so \
-        $out/share/dotnet/shared/Microsoft.NETCore.App/*/*System.Security.Cryptography.Native.OpenSsl.so \
-        $out/share/dotnet/packs/Microsoft.NETCore.App.Host.${hostRid}/*/runtimes/${hostRid}/native/*host
-    '';
-
-    # fixes: Could not load ICU data. UErrorCode: 2
-    propagatedSandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
-      (allow file-read* (subpath "/usr/share/icu"))
-      (allow file-read* (subpath "/private/var/db/mds/system"))
-      (allow mach-lookup (global-name "com.apple.SecurityServer")
-                         (global-name "com.apple.system.opendirectoryd.membership"))
-    '';
-
-    passthru = {
-      inherit icu hasILCompiler;
-    }
-    // lib.optionalAttrs (type == "sdk") (
-      let
-        # force evaluation of the SDK package to ensure evaluation failures
-        # (e.g. due to vulnerabilities) propagate to the nuget packages
-        forceSDKEval = builtins.seq finalAttrs.finalPackage.drvPath;
-      in
-      {
-        packages = map forceSDKEval (
-          commonPackages ++ hostPackages.${hostRid} ++ targetPackages.${targetRid}
-        );
-        targetPackages = lib.mapAttrs (_: map forceSDKEval) targetPackages;
-        inherit runtime aspnetcore;
-
-        updateScript =
-          let
-            majorVersion = lib.concatStringsSep "." (lib.take 2 (lib.splitVersion version));
-          in
-          [
-            ./update.sh
-            majorVersion
-          ];
-      }
-    );
-
-    meta = {
-      description = builtins.getAttr type descriptions;
-      homepage = "https://dotnet.github.io/";
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [
-        kuznero
-        mdarocha
-        corngood
-      ];
-      mainProgram = "dotnet";
-      platforms = lib.filter (
-        platform:
-        let
-          e = builtins.tryEval (systemToDotnetRid platform);
-        in
-        e.success && srcs ? "${e.value}"
-      ) lib.platforms.all;
-      sourceProvenance = with lib.sourceTypes; [
-        binaryBytecode
-        binaryNativeCode
-      ];
-      knownVulnerabilities =
-        lib.optionals
-          (lib.elem (lib.head (lib.splitVersion version)) [
-            "6"
-            "7"
-          ])
-          [
-            "Dotnet SDK ${version} is EOL, please use 8.0 (LTS) or 9.0 (Current)"
-          ];
-    };
-  })
-)
diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index ab80554a81ca..60b43dd7aef3 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -14,7 +14,7 @@
 }:
 
 let
-  pkgs = makeScopeWithSplicing' {
+  scope = makeScopeWithSplicing' {
     otherSplices = generateSplicesForMkScope "dotnetCorePackages";
     f = (
       self:
@@ -23,8 +23,10 @@ let
 
         fetchNupkg = callPackage ../../../build-support/dotnet/fetch-nupkg { };
 
-        buildDotnet = attrs: callPackage (import ./build-dotnet.nix attrs) { };
         buildDotnetSdk =
+          let
+            buildDotnet = attrs: callPackage (import ./binary/build-dotnet.nix attrs) { };
+          in
           version:
           import version {
             inherit fetchNupkg;
@@ -33,17 +35,6 @@ let
             buildNetSdk = attrs: buildDotnet (attrs // { type = "sdk"; });
           };
 
-        dotnet-bin = lib.mergeAttrsList (
-          map buildDotnetSdk [
-            ./6.0/releases.nix
-            ./7.0/releases.nix
-            ./8.0/releases.nix
-            ./9.0/releases.nix
-            ./10.0/releases.nix
-            ./11.0/releases.nix
-          ]
-        );
-
         runtimeIdentifierMap = {
           "x86_64-linux" = "linux-x64";
           "aarch64-linux" = "linux-arm64";
@@ -54,24 +45,16 @@ let
         };
 
       in
-      lib.optionalAttrs config.allowAliases (
-        {
-          # EOL
-          sdk_2_1 = throw "Dotnet SDK 2.1 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
-          sdk_2_2 = throw "Dotnet SDK 2.2 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
-          sdk_3_0 = throw "Dotnet SDK 3.0 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
-          sdk_3_1 = throw "Dotnet SDK 3.1 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
-          sdk_5_0 = throw "Dotnet SDK 5.0 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
-        }
-        // dotnet-bin
-      )
-      // lib.mapAttrs' (k: v: lib.nameValuePair "${k}-bin" v) dotnet-bin
-      // {
-        inherit callPackage fetchNupkg buildDotnetSdk;
+      {
+        inherit
+          callPackage
+          fetchNupkg
+          buildDotnetSdk
+          ;
 
         generate-dotnet-sdk = writeScriptBin "generate-dotnet-sdk" (
           # Don't include current nixpkgs in the exposed version. We want to make the script runnable without nixpkgs repo.
-          builtins.replaceStrings [ " -I nixpkgs=./." ] [ "" ] (builtins.readFile ./update.sh)
+          builtins.replaceStrings [ " -I nixpkgs=./." ] [ "" ] (builtins.readFile ./binary/update.sh)
         );
 
         # Convert a "stdenv.hostPlatform.system" to a dotnet RID
@@ -90,112 +73,59 @@ let
         mkNugetSource = callPackage ../../../build-support/dotnet/make-nuget-source { };
         mkNugetDeps = callPackage ../../../build-support/dotnet/make-nuget-deps { };
         addNuGetDeps = callPackage ../../../build-support/dotnet/add-nuget-deps { };
-
-        dotnet_8 = lib.recurseIntoAttrs (callPackage ./8.0 { });
-        dotnet_9 = lib.recurseIntoAttrs (callPackage ./9.0 { });
-        dotnet_10 = lib.recurseIntoAttrs (callPackage ./10.0 { });
-        dotnet_10_0_2xx = lib.recurseIntoAttrs (callPackage ./10.0.2xx { });
-        dotnet_11 = lib.recurseIntoAttrs (callPackage ./11.0 { });
       }
     );
   };
 
-  # combine an SDK with the runtime/packages from a base SDK
-  combineSdk =
-    base: fallback:
-    if (fallback.runtime.version != base.runtime.version) then
-      throw "combineSdk: unable to combine ${fallback.name} with ${base.name} because runtime versions don't match (${fallback.runtime.version} != ${base.runtime.version})"
-    else if base.meta.broken then
-      fallback
-    else
+  callPackage = scope.callPackage;
+
+  pkgs =
+    scope
+    // (
       let
-        withBaseRuntimes =
-          if fallback.version == base.version then
-            base.unwrapped
-          else
-            (pkgs.combinePackages [
-              base.runtime
-              base.aspnetcore
-              fallback
-            ]).unwrapped.overrideAttrs
-              (old: {
-                name = fallback.unwrapped.name;
-                # resolve symlinks so DOTNET_ROOT is self-contained
-                postBuild = ''
-                  mv "$out"/share/dotnet{,~}
-                  cp -Lr "$out"/share/dotnet{~,}
-                  rm -r "$out"/share/dotnet~
-                ''
-                + old.postBuild;
-                passthru = old.passthru // {
-                  inherit (base)
-                    runtime
-                    aspnetcore
-                    ;
-                  inherit (fallback.unwrapped)
-                    pname
-                    version
-                    ;
-                };
-              });
-
-        withFallbackPackages = withBaseRuntimes.overrideAttrs (old: {
-          passthru =
-            old.passthru
-            // (
-              let
-                hostRid = pkgs.systemToDotnetRid base.stdenv.hostPlatform.system;
-                hasILCompiler = base.hasILCompiler || fallback.hasILCompiler;
-                packageName = "runtime.${hostRid}.Microsoft.DotNet.ILCompiler";
-                mergePackages =
-                  a: b:
-                  let
-                    names = lib.genAttrs' a (p: lib.nameValuePair p.pname null);
-                  in
-                  a ++ lib.filter (p: !lib.hasAttr p.pname names) b;
-                packages = mergePackages base.packages fallback.packages;
-                targetPackages = lib.mapAttrs (
-                  name: value: mergePackages value fallback.targetPackages.${name}
-                ) base.targetPackages;
-              in
-              {
-                inherit hasILCompiler packages targetPackages;
-              }
-            );
-        });
-      in
-      pkgs.callPackage ./wrapper.nix { } "sdk" withFallbackPackages;
+        dotnet_6 = callPackage ./dotnet.nix {
+          dir = ./6.0;
+          withVMR = false;
+        };
+
+        dotnet_7 = callPackage ./dotnet.nix {
+          dir = ./7.0;
+          withVMR = false;
+        };
+
+        dotnet_8 = callPackage ./dotnet.nix {
+          dir = ./8.0;
+        };
+
+        dotnet_9 = callPackage ./dotnet.nix {
+          dir = ./9.0;
+        };
+
+        dotnet_10 = callPackage ./dotnet.nix {
+          dir = ./10.0;
+        };
 
+        dotnet_11 = callPackage ./dotnet.nix {
+          dir = ./11.0;
+          allowPrerelease = true;
+        };
+      in
+      lib.optionalAttrs config.allowAliases {
+        # EOL
+        sdk_2_1 = throw "Dotnet SDK 2.1 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
+        sdk_2_2 = throw "Dotnet SDK 2.2 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
+        sdk_3_0 = throw "Dotnet SDK 3.0 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
+        sdk_3_1 = throw "Dotnet SDK 3.1 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
+        sdk_5_0 = throw "Dotnet SDK 5.0 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
+      }
+      // lib.mergeAttrsList [
+        dotnet_6
+        dotnet_7
+        dotnet_8
+        dotnet_9
+        dotnet_10
+        dotnet_11
+      ]
+    );
 in
 pkgs
-// rec {
-  # use binary SDK here to avoid downgrading feature band
-  # combining sdk_8 results in a broken ilcompiler
-  sdk_8_0_1xx = if !pkgs.dotnet_8.vmr.meta.broken then pkgs.dotnet_8.sdk else pkgs.sdk_8_0_1xx-bin;
-  sdk_9_0_1xx = combineSdk pkgs.dotnet_9.sdk pkgs.sdk_9_0_1xx-bin;
-  sdk_10_0_1xx = combineSdk pkgs.dotnet_10.sdk pkgs.sdk_10_0_1xx-bin;
-  sdk_10_0_2xx = combineSdk pkgs.dotnet_10_0_2xx.sdk pkgs.sdk_10_0_2xx-bin;
-  sdk_11_0_1xx = combineSdk pkgs.dotnet_11.sdk pkgs.sdk_11_0_1xx-bin;
-  # source-built SDK only exists for _1xx feature band
-  # https://github.com/dotnet/source-build/issues/3667
-  sdk_8_0_4xx = combineSdk sdk_8_0_1xx pkgs.sdk_8_0_4xx-bin;
-  sdk_9_0_3xx = combineSdk sdk_9_0_1xx pkgs.sdk_9_0_3xx-bin;
-  sdk_8_0 = sdk_8_0_4xx;
-  sdk_9_0 = sdk_9_0_3xx;
-  sdk_10_0 = sdk_10_0_2xx;
-  sdk_11_0 = sdk_11_0_1xx;
-  sdk_8_0-source = if !pkgs.dotnet_8.vmr.meta.broken then pkgs.dotnet_8.sdk else pkgs.sdk_8_0_1xx-bin;
-  sdk_9_0-source = if !pkgs.dotnet_9.vmr.meta.broken then pkgs.dotnet_9.sdk else pkgs.sdk_9_0_1xx-bin;
-  sdk_10_0-source =
-    if !pkgs.dotnet_10.vmr.meta.broken then pkgs.dotnet_10_0_2xx.sdk else pkgs.sdk_10_0_2xx-bin;
-  sdk_11_0-source =
-    if !pkgs.dotnet_11.vmr.meta.broken then pkgs.dotnet_11.sdk else pkgs.sdk_11_0_1xx-bin;
-  runtime_8_0 = sdk_8_0.runtime;
-  runtime_9_0 = sdk_9_0.runtime;
-  runtime_10_0 = sdk_10_0.runtime;
-  runtime_11_0 = sdk_11_0.runtime;
-  aspnetcore_8_0 = sdk_8_0.aspnetcore;
-  aspnetcore_9_0 = sdk_9_0.aspnetcore;
-  aspnetcore_10_0 = sdk_10_0.aspnetcore;
-  aspnetcore_11_0 = sdk_11_0.aspnetcore;
-}
diff --git a/pkgs/development/compilers/dotnet/dotnet.nix b/pkgs/development/compilers/dotnet/dotnet.nix
index 428693e2fa04..e223a926bf4d 100644
--- a/pkgs/development/compilers/dotnet/dotnet.nix
+++ b/pkgs/development/compilers/dotnet/dotnet.nix
@@ -1,85 +1,22 @@
 {
-  stdenvNoCC,
+  config,
   callPackage,
   lib,
-  fetchurl,
-  releaseManifestFile,
-  releaseInfoFile,
-  bootstrapSdkFile ? null,
-  bootstrapSdk ? null,
-  allowPrerelease ? false,
-  depsFile,
-  fallbackTargetPackages,
-  pkgsBuildHost,
+  dir ? null,
+  releasesFile ? dir + "/releases.nix",
   buildDotnetSdk,
-}:
-
-assert bootstrapSdkFile != null || bootstrapSdk != null;
+  withVMR ? true,
+  ...
+}@attrs:
 
 let
-  inherit (lib.importJSON releaseInfoFile)
-    tarballHash
-    artifactsUrl
-    artifactsHash
-    ;
-
-  mkPackages = callPackage ./packages.nix;
-
-  vmr =
-    if bootstrapSdk != null then
-      callPackage ./vmr.nix {
-        inherit
-          releaseManifestFile
-          tarballHash
-          ;
-        bootstrapSdk = bootstrapSdk.unwrapped;
-        hasRuntime = false;
-      }
-    else
-      callPackage ./stage1.nix {
-        inherit
-          releaseManifestFile
-          tarballHash
-          depsFile
-          ;
-        bootstrapSdk = (buildDotnetSdk bootstrapSdkFile).sdk.unwrapped.overrideAttrs (old: {
-          passthru = old.passthru or { } // {
-            artifacts = stdenvNoCC.mkDerivation {
-              name = lib.nameFromURL artifactsUrl ".tar.gz";
-
-              src = fetchurl {
-                url = artifactsUrl;
-                hash = artifactsHash;
-              };
-
-              sourceRoot = ".";
-
-              installPhase = ''
-                mkdir -p $out
-                cp -r * $out/
-              '';
-            };
-          };
-        });
-      };
+  binary = buildDotnetSdk releasesFile;
 
-  pkgs = mkPackages {
-    inherit vmr fallbackTargetPackages;
-  };
+  sourcePackages = lib.optionalAttrs withVMR (callPackage ./source (attrs // { inherit binary; }));
 
+  pkgs =
+    lib.optionalAttrs config.allowAliases binary
+    // lib.mapAttrs' (k: v: lib.nameValuePair "${k}-bin" v) binary
+    // sourcePackages;
 in
 pkgs
-// {
-  vmr = pkgs.vmr.overrideAttrs (old: {
-    passthru = old.passthru // {
-      updateScript = pkgsBuildHost.callPackage ./update.nix {
-        inherit
-          releaseManifestFile
-          releaseInfoFile
-          bootstrapSdkFile
-          allowPrerelease
-          ;
-      };
-    };
-  });
-}
diff --git a/pkgs/development/compilers/dotnet/fix-aspnetcore-portable-build.patch b/pkgs/development/compilers/dotnet/fix-aspnetcore-portable-build.patch
deleted file mode 100644
index 47c6f997a811..000000000000
--- a/pkgs/development/compilers/dotnet/fix-aspnetcore-portable-build.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From ebc2540f8d0aba2e5ec2f0d5f5889100475ad93e Mon Sep 17 00:00:00 2001
-From: David McFarland <corngood@gmail.com>
-Date: Mon, 1 Jan 2024 12:45:41 -0400
-Subject: [PATCH] fix aspnetcore portable build
-
-https://github.com/dotnet/installer/pull/15163#issuecomment-1873396096
----
- repo-projects/aspnetcore.proj | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/repo-projects/aspnetcore.proj b/repo-projects/aspnetcore.proj
-index e3f4b1664a..947532add9 100644
---- a/repo-projects/aspnetcore.proj
-+++ b/repo-projects/aspnetcore.proj
-@@ -8,6 +8,7 @@
-     <OverrideTargetRid Condition="'$(TargetOS)' == 'Windows_NT'">win-$(Platform)</OverrideTargetRid>
-     <_portableRidOverridden Condition="'$(TargetRid)' != '$(OverrideTargetRid)'">true</_portableRidOverridden>
-     <_portableRidOverridden Condition="'$(TargetRid)' == '$(OverrideTargetRid)'">false</_portableRidOverridden>
-+    <_portableRidOverridden Condition="'$(PortableBuild)' != ''">$(PortableBuild)</_portableRidOverridden>
- 
-     <!-- StandardSourceBuildArgs include -publish which is not supported by the aspnetcore build script. -->
-     <BuildCommandArgs>$(StandardSourceBuildArgs.Replace('--publish', ''))</BuildCommandArgs>
--- 
-2.40.1
-
diff --git a/pkgs/development/compilers/dotnet/fix-cmake-darwin.patch b/pkgs/development/compilers/dotnet/fix-cmake-darwin.patch
deleted file mode 100644
index 84167b51bd32..000000000000
--- a/pkgs/development/compilers/dotnet/fix-cmake-darwin.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-Fixes:
-
-  CMake Error at src/runtime/eng/native/functions.cmake:668 (add_executable):
-    Feature 'RESCAN', specified through generator-expression '$<LINK_GROUP>' to
-    link target 'ilasm', is not supported for the 'CXX' link language.
-  Call Stack (most recent call first):
-    ilasm/CMakeLists.txt:73 (add_executable_clr)
-
-diff --git a/src/runtime/eng/native/configurecompiler.cmake b/src/runtime/eng/native/configurecompiler.cmake
-index 8f3d6ad671d..f43a4a7a5f3 100644
---- a/src/runtime/eng/native/configurecompiler.cmake
-+++ b/src/runtime/eng/native/configurecompiler.cmake
-@@ -34,7 +34,7 @@ if (CLR_CMAKE_HOST_UNIX)
-     endif()
- endif()
- 
--if (CMAKE_CXX_COMPILER_ID STREQUAL "AppleClang")
-+if (CMAKE_CXX_COMPILER_ID STREQUAL "Clang")
-     # enable $<LINK_GROUP:RESCAN> on AppleClang as a no-op
-     set(CMAKE_LINK_GROUP_USING_RESCAN "" "")
-     set(CMAKE_LINK_GROUP_USING_RESCAN_SUPPORTED ON)
diff --git a/pkgs/development/compilers/dotnet/fix-prep-script.patch b/pkgs/development/compilers/dotnet/fix-prep-script.patch
deleted file mode 100644
index 11fdd997b04d..000000000000
--- a/pkgs/development/compilers/dotnet/fix-prep-script.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/prep-source-build.sh b/prep-source-build.sh
-index 1db309bf2c5..8d938b66e04 100755
---- a/prep-source-build.sh
-+++ b/prep-source-build.sh
-@@ -249,7 +249,7 @@ if [ "$removeBinaries" == true ]; then
-   fi
- 
-   # Initialize source-only toolset for binary detection (includes custom SDK setup, MSBuild resolver, and source-built resolver)
--  source_only_toolset_init "$customSdkDir" "$psbDir" "true" "" "/p:DotNetBuildSourceOnly=true"
-+  source_only_toolset_init "$customSdkDir" "$psbDir" "true" "" "/p:DotNetBuildSourceOnly=true" "/p:CustomPreviouslySourceBuiltPackagesPath=$psbDir"
- 
-   "$_InitializeBuildTool" build \
-     "$REPO_ROOT/eng/init-detect-binaries.proj" \
diff --git a/pkgs/development/compilers/dotnet/fix-skiperroronprebuilts.patch b/pkgs/development/compilers/dotnet/fix-skiperroronprebuilts.patch
deleted file mode 100644
index 0001eab7eb1b..000000000000
--- a/pkgs/development/compilers/dotnet/fix-skiperroronprebuilts.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/eng/finish-source-only.proj b/eng/finish-source-only.proj
-index f1ff97926ea..b7d9f12d1e6 100644
---- a/eng/finish-source-only.proj
-+++ b/eng/finish-source-only.proj
-@@ -135,7 +135,7 @@
-       <PrebuiltErrorMessage>$(PrebuiltErrorMessage)See https://aka.ms/dotnet/prebuilts for guidance on what prebuilts are and how to eliminate them.</PrebuiltErrorMessage>
-     </PropertyGroup>
- 
--    <Error Condition="'@(DetectedPrebuiltPackage)' != ''" Text="$(PrebuiltErrorMessage)" />
-+    <Error Condition="'@(DetectedPrebuiltPackage)' != '' and '$(SkipErrorOnPrebuilts)' != 'true'" Text="$(PrebuiltErrorMessage)" />
- 
-     <MakeDir Directories="$(BaseIntermediateOutputPath)" />
-     <Touch Files="$(BaseIntermediateOutputPath)ReportPrebuiltUsage.complete" AlwaysCreate="true">
diff --git a/pkgs/development/compilers/dotnet/packages.nix b/pkgs/development/compilers/dotnet/packages.nix
deleted file mode 100644
index 6be556fe204c..000000000000
--- a/pkgs/development/compilers/dotnet/packages.nix
+++ /dev/null
@@ -1,267 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  callPackage,
-  vmr,
-  xmlstarlet,
-  strip-nondeterminism,
-  zip,
-  nugetPackageHook,
-  baseName ? "dotnet",
-  fallbackTargetPackages ? { },
-}:
-
-let
-  mkWrapper = callPackage ./wrapper.nix { };
-  mkCommon =
-    type: args:
-    mkWrapper type (
-      stdenvNoCC.mkDerivation (
-        args
-        // {
-          outputs = args.outputs or [ "out" ] ++ [ "man" ];
-          postFixup = args.postFixup or "" + ''
-            ln -s ${vmr.man} $man
-          '';
-          propagatedSandboxProfile = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
-            (allow file-read* (subpath "/private/var/db/mds/system"))
-            (allow mach-lookup (global-name "com.apple.SecurityServer")
-                              (global-name "com.apple.system.opendirectoryd.membership"))
-          '';
-        }
-      )
-    );
-  inherit (vmr) targetRid releaseManifest;
-  sdkVersion = releaseManifest.sdkVersion;
-  runtimeVersion = releaseManifest.runtimeVersion;
-  aspnetcoreVersion = releaseManifest.aspNetCoreVersion or releaseManifest.runtimeVersion;
-
-  # TODO: do this properly
-  hostRid = targetRid;
-
-  mkPackage =
-    pname: version:
-    stdenvNoCC.mkDerivation {
-      inherit pname version;
-
-      src = vmr;
-      dontUnpack = true;
-
-      nativeBuildInputs = [
-        xmlstarlet
-        nugetPackageHook
-      ];
-
-      installPhase = ''
-        runHook preInstall
-
-        mkdir -p "$out"
-
-        pushd "$src"/lib/Private.SourceBuilt.Artifacts.*.${targetRid}
-        pushd ${pname}.${version}.nupkg
-
-        xmlstarlet \
-          sel -t \
-          -m /_:package/_:metadata \
-          -v _:id -nl \
-          -v _:version -nl \
-          *.nuspec | (
-          read id
-          read version
-          id=''${id,,}
-          version=''${version,,}
-          mkdir -p "$out"/share/nuget/packages/"$id"
-          cp -r . "$out"/share/nuget/packages/"$id"/"$version"
-          cd "$out"/share/nuget/packages/"$id"/"$version"
-          chmod +w .
-          for dir in tools runtimes/*/native; do
-            [[ ! -d "$dir" ]] || chmod -R +x "$dir"
-          done
-          echo {} > .nupkg.metadata
-        )
-
-        popd
-        popd
-
-        runHook postInstall
-      '';
-    };
-
-  packages = [
-    (mkPackage "Microsoft.AspNetCore.App.Ref" aspnetcore.version)
-    (mkPackage "Microsoft.NETCore.DotNetAppHost" runtime.version)
-    (mkPackage "Microsoft.NETCore.App.Ref" runtime.version)
-    (mkPackage "Microsoft.DotNet.ILCompiler" runtime.version)
-    (mkPackage "Microsoft.NET.ILLink.Tasks" runtime.version)
-    (mkPackage "Microsoft.NETCore.App.Crossgen2.${hostRid}" runtime.version)
-  ]
-  ++ lib.optional vmr.hasILCompiler (
-    mkPackage "runtime.${hostRid}.Microsoft.DotNet.ILCompiler" runtime.version
-  )
-  ++ lib.optionals (lib.versionOlder runtime.version "9") [
-    (mkPackage "Microsoft.NETCore.DotNetHost" runtime.version)
-    (mkPackage "Microsoft.NETCore.DotNetHostPolicy" runtime.version)
-    (mkPackage "Microsoft.NETCore.DotNetHostResolver" runtime.version)
-  ]
-  ++ targetPackages.${targetRid};
-
-  targetPackages = fallbackTargetPackages // {
-    ${targetRid} = [
-      (mkPackage "Microsoft.AspNetCore.App.Runtime.${targetRid}" aspnetcore.version)
-      (mkPackage "Microsoft.NETCore.App.Host.${targetRid}" runtime.version)
-      (mkPackage "Microsoft.NETCore.App.Runtime.${targetRid}" runtime.version)
-      (mkPackage "runtime.${targetRid}.Microsoft.NETCore.DotNetAppHost" runtime.version)
-    ]
-    ++ lib.optionals (lib.versionOlder runtime.version "9") [
-      (mkPackage "runtime.${targetRid}.Microsoft.NETCore.DotNetHost" runtime.version)
-      (mkPackage "runtime.${targetRid}.Microsoft.NETCore.DotNetHostPolicy" runtime.version)
-      (mkPackage "runtime.${targetRid}.Microsoft.NETCore.DotNetHostResolver" runtime.version)
-    ]
-    ++ lib.optionals (lib.versionAtLeast runtime.version "10") [
-      (mkPackage "Microsoft.NETCore.App.Runtime.NativeAOT.${targetRid}" runtime.version)
-    ];
-  };
-
-  sdk = mkCommon "sdk" {
-    pname = "${baseName}-sdk";
-    version = sdkVersion;
-
-    src = vmr;
-    dontUnpack = true;
-
-    nativeBuildInputs = [
-      xmlstarlet
-      strip-nondeterminism
-      zip
-    ];
-
-    outputs = [
-      "out"
-      "artifacts"
-    ];
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p "$out"/share
-      cp -r "$src"/lib/dotnet-sdk-${sdkVersion}-${targetRid} "$out"/share/dotnet
-      chmod +w "$out"/share/dotnet
-      mkdir "$out"/bin
-      ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
-
-      mkdir -p "$artifacts"
-      cp -r "$src"/lib/Private.SourceBuilt.Artifacts.*.${targetRid}/* "$artifacts"/
-      chmod +w -R "$artifacts"
-
-      local package
-
-      for package in "$artifacts"/{,SourceBuildReferencePackages/}*.nupkg; do
-        echo packing "$package" to artifacts
-        (cd "$package" && zip -rq0 "$package.tmp" .)
-        strip-nondeterminism --type zip "$package.tmp"
-        rm -r "$package"
-        mv "$package.tmp" "$package"
-      done
-
-      runHook postInstall
-    '';
-
-    ${
-      if stdenvNoCC.hostPlatform.isDarwin && lib.versionAtLeast sdkVersion "10" then
-        "postInstall"
-      else
-        null
-    } =
-      ''
-        mkdir -p "$out"/nix-support
-        cp "$src"/nix-support/manual-sdk-deps "$out"/nix-support/manual-sdk-deps
-      '';
-
-    passthru = {
-      inherit (vmr) icu targetRid hasILCompiler;
-
-      inherit
-        packages
-        targetPackages
-        runtime
-        aspnetcore
-        ;
-    };
-
-    meta = vmr.meta // {
-      mainProgram = "dotnet";
-    };
-  };
-
-  runtime = mkCommon "runtime" {
-    pname = "${baseName}-runtime";
-    version = runtimeVersion;
-
-    src = vmr;
-    dontUnpack = true;
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p "$out"/share
-      cp -r "$src/lib/dotnet-runtime-${runtimeVersion}-${targetRid}" "$out"/share/dotnet
-      chmod +w "$out"/share/dotnet
-      mkdir "$out"/bin
-      ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
-
-      runHook postInstall
-    '';
-
-    passthru = {
-      inherit (vmr) icu;
-    };
-
-    meta = vmr.meta // {
-      mainProgram = "dotnet";
-    };
-  };
-
-  aspnetcore = mkCommon "aspnetcore" {
-    pname = "${baseName}-aspnetcore-runtime";
-    version = aspnetcoreVersion;
-
-    src = vmr;
-    dontUnpack = true;
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p "$out"/share
-      cp -r "$src/lib/dotnet-runtime-${runtime.version}-${targetRid}" "$out"/share/dotnet
-      chmod +w "$out"/share/dotnet/shared
-      mkdir "$out"/bin
-      ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
-
-      cp -Tr "$src/lib/aspnetcore-runtime-${aspnetcoreVersion}-${targetRid}"/shared/Microsoft.AspNetCore.App "$out"/share/dotnet/shared/Microsoft.AspNetCore.App
-      chmod +w "$out"/share/dotnet/shared
-
-      runHook postInstall
-    '';
-
-    passthru = {
-      inherit (vmr) icu;
-    };
-
-    meta = vmr.meta // {
-      mainProgram = "dotnet";
-    };
-  };
-in
-{
-  inherit
-    vmr
-    sdk
-    runtime
-    aspnetcore
-    ;
-
-  packages = lib.recurseIntoAttrs (
-    # recursion can't handle . in the attribute names
-    lib.genAttrs' packages (p: lib.nameValuePair (lib.replaceString "." "-" p.pname) p)
-  );
-}
diff --git a/pkgs/development/compilers/dotnet/patch-npm-packages.proj b/pkgs/development/compilers/dotnet/patch-npm-packages.proj
deleted file mode 100644
index 1096799f6f64..000000000000
--- a/pkgs/development/compilers/dotnet/patch-npm-packages.proj
+++ /dev/null
@@ -1,5 +0,0 @@
-<Project>
-  <Target Name="PatchNpmPackages" AfterTargets="RestoreNpmPackages">
-    <Exec Command="source '$(RepoRoot)/patch-shebangs.sh' &amp;&amp; patchShebangs %24(find '$(RepoRoot)' -name node_modules -type d) 2>&amp;1"/>
-  </Target>
-</Project>
diff --git a/pkgs/development/compilers/dotnet/patch-restored-packages.proj b/pkgs/development/compilers/dotnet/patch-restored-packages.proj
deleted file mode 100644
index 17afb946565f..000000000000
--- a/pkgs/development/compilers/dotnet/patch-restored-packages.proj
+++ /dev/null
@@ -1,8 +0,0 @@
-<Project>
-  <Target Name="PatchIlasm" AfterTargets="ResolveIlToolPaths">
-    <Exec Command="patch-nupkgs '$(NUGET_PACKAGES)' 2>&amp;1"/>
-  </Target>
-  <Target Name="PatchCrossgen" AfterTargets="Restore;_PrepareForReadyToRunCompilation;PrepareForCrossGen">
-    <Exec Command="patch-nupkgs '$(NUGET_PACKAGES)' 2>&amp;1"/>
-  </Target>
-</Project>
diff --git a/pkgs/development/compilers/dotnet/record-downloaded-packages.proj b/pkgs/development/compilers/dotnet/record-downloaded-packages.proj
deleted file mode 100644
index f5483f3b9d70..000000000000
--- a/pkgs/development/compilers/dotnet/record-downloaded-packages.proj
+++ /dev/null
@@ -1,17 +0,0 @@
-<Project>
-  <Target Name="NuGetToNix"
-    BeforeTargets="CopyInnerBuildRestoredPackages">
-    <ItemGroup>
-      <!-- dotnet 8 -->
-      <_NuGetToNixPackageCache Include="$(ProjectDirectory)artifacts/source-build/self/package-cache/"/>
-      <!-- dotnet 9 -->
-      <_NuGetToNixPackageCache Include="$(ProjectDirectory)artifacts/sb/package-cache/"/>
-      <!-- dotnet 10 -->
-      <_NuGetToNixPackageCache Include="$(RepoArtifactsPackageCache)"/>
-    </ItemGroup>
-    <Exec
-      Command="nuget-to-json '@(_NuGetToNixPackageCache)' >'$(ProjectDirectory)deps.json'"
-      WorkingDirectory="$(ProjectDirectory)"
-      Condition="Exists('%(Identity)')"/>
-  </Target>
-</Project>
diff --git a/pkgs/development/compilers/dotnet/sign-apphost.nix b/pkgs/development/compilers/dotnet/sign-apphost.nix
deleted file mode 100644
index e69adc5f3660..000000000000
--- a/pkgs/development/compilers/dotnet/sign-apphost.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  replaceVars,
-  callPackage,
-}:
-let
-  sigtool = callPackage ./sigtool.nix { };
-
-in
-replaceVars ./sign-apphost.proj {
-  codesign = "${sigtool}/bin/codesign";
-}
diff --git a/pkgs/development/compilers/dotnet/sign-apphost.proj b/pkgs/development/compilers/dotnet/sign-apphost.proj
deleted file mode 100644
index ee7e86248330..000000000000
--- a/pkgs/development/compilers/dotnet/sign-apphost.proj
+++ /dev/null
@@ -1,17 +0,0 @@
-<Project>
-  <Target Name="SignAppHost" AfterTargets="_CreateAppHost"
-          Condition="'$(AppHostIntermediatePath)' != ''
-                     and ($(RuntimeIdentifier.StartsWith('osx')) or $(AppHostRuntimeIdentifier.StartsWith('osx')))">
-    <Exec Command='@codesign@ -f -s - "$(AppHostIntermediatePath)" 2>&amp;1'/>
-  </Target>
-  <Target Name="UnsignBundle" BeforeTargets="GenerateSingleFileBundle"
-          Condition="'$(PublishedSingleFileName)' != ''
-                     and ($(RuntimeIdentifier.StartsWith('osx')) or $(AppHostRuntimeIdentifier.StartsWith('osx')))">
-    <Exec Command='@codesign@ --remove-signature "@(FilesToBundle)" 2>&amp;1' Condition="'%(FilesToBundle.RelativePath)' == '$(PublishedSingleFileName)'"/>
-  </Target>
-  <Target Name="SignBundle" AfterTargets="GenerateSingleFileBundle"
-          Condition="'$(PublishedSingleFilePath)' != ''
-                     and ($(RuntimeIdentifier.StartsWith('osx')) or $(AppHostRuntimeIdentifier.StartsWith('osx')))">
-    <Exec Command='@codesign@ -f -s - "$(PublishedSingleFilePath)" 2>&amp;1'/>
-  </Target>
-</Project>
diff --git a/pkgs/development/compilers/dotnet/source/UpdateNuGetConfigPackageSourcesMappings-don-t-add-em.patch b/pkgs/development/compilers/dotnet/source/UpdateNuGetConfigPackageSourcesMappings-don-t-add-em.patch
new file mode 100644
index 000000000000..089b8b0fcaab
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/UpdateNuGetConfigPackageSourcesMappings-don-t-add-em.patch
@@ -0,0 +1,30 @@
+From 93137ea040472f4042dd186427699ad249e7251b Mon Sep 17 00:00:00 2001
+From: David McFarland <corngood@gmail.com>
+Date: Sun, 22 Sep 2024 16:41:07 -0300
+Subject: [PATCH] UpdateNuGetConfigPackageSourcesMappings: don't add empty
+ mappings
+
+---
+ .../UpdateNuGetConfigPackageSourcesMappings.cs              | 6 +++++-
+ 1 file changed, 5 insertions(+), 1 deletion(-)
+
+diff --git a/eng/tools/tasks/Microsoft.DotNet.UnifiedBuild.Tasks/UpdateNuGetConfigPackageSourcesMappings.cs b/eng/tools/tasks/Microsoft.DotNet.UnifiedBuild.Tasks/UpdateNuGetConfigPackageSourcesMappings.cs
+index 3b188c1801..9b7050ef46 100644
+--- a/eng/tools/tasks/Microsoft.DotNet.UnifiedBuild.Tasks/UpdateNuGetConfigPackageSourcesMappings.cs
++++ b/eng/tools/tasks/Microsoft.DotNet.UnifiedBuild.Tasks/UpdateNuGetConfigPackageSourcesMappings.cs
+@@ -115,7 +115,11 @@ namespace Microsoft.DotNet.UnifiedBuild.Tasks
+                 // Skip sources with zero package patterns
+                 if (allSourcesPackages[packageSource]?.Count > 0)
+                 {
+-                    pkgSrcMappingClearElement.AddAfterSelf(GetPackageMappingsElementForSource(packageSource));
++                    var pkgSrc = GetPackageMappingsElementForSource(packageSource);
++                    if (pkgSrc.Elements().Any())
++                    {
++                        pkgSrcMappingClearElement.AddAfterSelf(pkgSrc);
++                    }
+                 }
+             }
+ 
+-- 
+2.46.0
+
diff --git a/pkgs/development/compilers/dotnet/source/default.nix b/pkgs/development/compilers/dotnet/source/default.nix
new file mode 100644
index 000000000000..7a9672da606d
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/default.nix
@@ -0,0 +1,241 @@
+{
+  config,
+  stdenvNoCC,
+  callPackage,
+  lib,
+  fetchurl,
+  dir ? null,
+  releaseManifestFile ? dir + "/release.json",
+  releaseInfoFile ? dir + "/release-info.json",
+  bootstrapSdkFile ? dir + "/bootstrap-sdk.nix",
+  bootstrapSdk ? null,
+  allowPrerelease ? false,
+  depsFile ? dir + "/deps.json",
+  pkgsBuildHost,
+  buildDotnetSdk,
+  withBinary ? true,
+  combinePackages,
+  systemToDotnetRid,
+  binary,
+}@attrs:
+
+assert bootstrapSdk != null || bootstrapSdkFile != null;
+
+let
+  inherit (lib.importJSON releaseManifestFile)
+    sdkVersion
+    ;
+
+  suffix =
+    let
+      parts = lib.take 3 (lib.splitVersion sdkVersion);
+      patch = lib.elemAt parts 2;
+      band = lib.substring 0 (lib.stringLength patch - 2) patch;
+      major = lib.elemAt parts 0;
+      channel = lib.concatStringsSep "_" (lib.take 2 parts);
+      sdk = lib.concatStringsSep "_" (lib.replaceElemAt parts 2 "${band}xx");
+    in
+    {
+      source = if band == "1" then major else sdk;
+      inherit major channel sdk;
+    };
+
+  releaseInfo = (lib.importJSON releaseInfoFile);
+  inherit (releaseInfo)
+    tarballHash
+    artifactsUrl
+    artifactsHash
+    ;
+
+  artifacts = stdenvNoCC.mkDerivation {
+    name = lib.nameFromURL artifactsUrl ".tar.gz";
+
+    src = fetchurl {
+      url = artifactsUrl;
+      hash = artifactsHash;
+    };
+
+    sourceRoot = ".";
+
+    installPhase = ''
+      mkdir -p $out
+      cp -r * $out/
+    '';
+  };
+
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
+            inherit artifacts;
+          };
+        });
+      };
+
+  fallbackSdk = binary.${"sdk_${suffix.sdk}"};
+  fallbackTargetPackages = fallbackSdk.targetPackages;
+
+  vmrPackages =
+    let
+      pkgs = callPackage ./packages.nix {
+        inherit vmr fallbackTargetPackages;
+      };
+    in
+    lib.recurseIntoAttrs (
+      pkgs
+      // {
+        vmr = pkgs.vmr.overrideAttrs (old: {
+          passthru = old.passthru // {
+            updateScript = pkgsBuildHost.callPackage ./update.nix {
+              inherit
+                releaseManifestFile
+                releaseInfoFile
+                bootstrapSdkFile
+                allowPrerelease
+                ;
+            };
+          };
+        });
+      }
+    );
+
+  source =
+    vmrPackages
+    // lib.optionalAttrs vmr.meta.broken rec {
+      sdk = fallbackSdk;
+      inherit (sdk) runtime aspnetcore;
+    };
+
+  # combine an SDK with the runtime/packages from a base SDK
+  combineSdk =
+    base: fallback:
+    if (fallback.runtime.version != base.runtime.version) then
+      throw "combineSdk: unable to combine ${fallback.name} with ${base.name} because runtime versions don't match (${fallback.runtime.version} != ${base.runtime.version})"
+    else if base.meta.broken then
+      fallback
+    else
+      let
+        withBaseRuntimes =
+          if fallback.version == base.version then
+            base.unwrapped
+          else
+            (combinePackages [
+              base.runtime
+              base.aspnetcore
+              fallback
+            ]).unwrapped.overrideAttrs
+              (old: {
+                name = fallback.unwrapped.name;
+                # resolve symlinks so DOTNET_ROOT is self-contained
+                postBuild = ''
+                  mv "$out"/share/dotnet{,~}
+                  cp -Lr "$out"/share/dotnet{~,}
+                  rm -r "$out"/share/dotnet~
+                ''
+                + old.postBuild;
+                passthru = old.passthru // {
+                  inherit (base)
+                    runtime
+                    aspnetcore
+                    ;
+                  inherit (fallback.unwrapped)
+                    pname
+                    version
+                    hasILCompiler
+                    ;
+                };
+              });
+
+        withFallbackPackages = withBaseRuntimes.overrideAttrs (old: {
+          passthru =
+            old.passthru
+            // (
+              let
+                hostRid = systemToDotnetRid base.stdenv.hostPlatform.system;
+                hasILCompiler = base.hasILCompiler || withBaseRuntimes.hasILCompiler;
+                packageName = "runtime.${hostRid}.Microsoft.DotNet.ILCompiler";
+                mergePackages =
+                  a: b:
+                  let
+                    names = lib.genAttrs' a (p: lib.nameValuePair p.pname null);
+                  in
+                  a ++ lib.filter (p: !lib.hasAttr p.pname names) b;
+                packages = mergePackages base.packages fallback.packages;
+                targetPackages = lib.mapAttrs (
+                  name: value: mergePackages value fallback.targetPackages.${name}
+                ) base.targetPackages;
+              in
+              {
+                inherit hasILCompiler packages targetPackages;
+              }
+            );
+        });
+      in
+      callPackage ../wrapper.nix { } "sdk" withFallbackPackages;
+in
+{
+  "dotnet_${suffix.source}" = vmrPackages;
+}
+// (
+  let
+    combined = lib.mapAttrs (s: v: combineSdk source.sdk v) (
+      if withBinary then
+        lib.filterAttrs (n: _: lib.substring 0 4 n == "sdk_") binary
+      else
+        {
+          "sdk_${suffix.sdk}" = binary.${"sdk_${suffix.sdk}"};
+        }
+        //
+          lib.optionalAttrs (lib.versionAtLeast source.sdk.version binary.${"sdk_${suffix.channel}"}.version)
+            {
+              "sdk_${suffix.channel}" = binary.${"sdk_${suffix.channel}"};
+            }
+    );
+  in
+  combined
+  // {
+    "sdk_${suffix.channel}-source" = source.sdk;
+    "runtime_${suffix.channel}" = source.runtime;
+    "aspnetcore_${suffix.channel}" = source.aspnetcore;
+  }
+)
+// lib.optionalAttrs withBinary (
+  lib.mergeAttrsList (
+    map
+      (
+        featureBand:
+        callPackage ./default.nix (
+          attrs
+          // {
+            dir = dir + "/${featureBand}";
+            withBinary = false;
+            bootstrapSdk = vmrPackages.sdk;
+          }
+        )
+      )
+      (
+        lib.filter (x: x != "1xx") (
+          map (x: lib.elemAt x 2) (
+            lib.filter (x: x != null && lib.versionAtLeast (lib.elemAt x 0) "10") (
+              map (lib.match "sdk_(.*)_(.*)_(.*)") (lib.attrNames binary)
+            )
+          )
+        )
+      )
+  )
+)
diff --git a/pkgs/development/compilers/dotnet/source/fix-aspnetcore-portable-build.patch b/pkgs/development/compilers/dotnet/source/fix-aspnetcore-portable-build.patch
new file mode 100644
index 000000000000..47c6f997a811
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/fix-aspnetcore-portable-build.patch
@@ -0,0 +1,25 @@
+From ebc2540f8d0aba2e5ec2f0d5f5889100475ad93e Mon Sep 17 00:00:00 2001
+From: David McFarland <corngood@gmail.com>
+Date: Mon, 1 Jan 2024 12:45:41 -0400
+Subject: [PATCH] fix aspnetcore portable build
+
+https://github.com/dotnet/installer/pull/15163#issuecomment-1873396096
+---
+ repo-projects/aspnetcore.proj | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/repo-projects/aspnetcore.proj b/repo-projects/aspnetcore.proj
+index e3f4b1664a..947532add9 100644
+--- a/repo-projects/aspnetcore.proj
++++ b/repo-projects/aspnetcore.proj
+@@ -8,6 +8,7 @@
+     <OverrideTargetRid Condition="'$(TargetOS)' == 'Windows_NT'">win-$(Platform)</OverrideTargetRid>
+     <_portableRidOverridden Condition="'$(TargetRid)' != '$(OverrideTargetRid)'">true</_portableRidOverridden>
+     <_portableRidOverridden Condition="'$(TargetRid)' == '$(OverrideTargetRid)'">false</_portableRidOverridden>
++    <_portableRidOverridden Condition="'$(PortableBuild)' != ''">$(PortableBuild)</_portableRidOverridden>
+ 
+     <!-- StandardSourceBuildArgs include -publish which is not supported by the aspnetcore build script. -->
+     <BuildCommandArgs>$(StandardSourceBuildArgs.Replace('--publish', ''))</BuildCommandArgs>
+-- 
+2.40.1
+
diff --git a/pkgs/development/compilers/dotnet/source/fix-cmake-darwin.patch b/pkgs/development/compilers/dotnet/source/fix-cmake-darwin.patch
new file mode 100644
index 000000000000..84167b51bd32
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/fix-cmake-darwin.patch
@@ -0,0 +1,21 @@
+Fixes:
+
+  CMake Error at src/runtime/eng/native/functions.cmake:668 (add_executable):
+    Feature 'RESCAN', specified through generator-expression '$<LINK_GROUP>' to
+    link target 'ilasm', is not supported for the 'CXX' link language.
+  Call Stack (most recent call first):
+    ilasm/CMakeLists.txt:73 (add_executable_clr)
+
+diff --git a/src/runtime/eng/native/configurecompiler.cmake b/src/runtime/eng/native/configurecompiler.cmake
+index 8f3d6ad671d..f43a4a7a5f3 100644
+--- a/src/runtime/eng/native/configurecompiler.cmake
++++ b/src/runtime/eng/native/configurecompiler.cmake
+@@ -34,7 +34,7 @@ if (CLR_CMAKE_HOST_UNIX)
+     endif()
+ endif()
+ 
+-if (CMAKE_CXX_COMPILER_ID STREQUAL "AppleClang")
++if (CMAKE_CXX_COMPILER_ID STREQUAL "Clang")
+     # enable $<LINK_GROUP:RESCAN> on AppleClang as a no-op
+     set(CMAKE_LINK_GROUP_USING_RESCAN "" "")
+     set(CMAKE_LINK_GROUP_USING_RESCAN_SUPPORTED ON)
diff --git a/pkgs/development/compilers/dotnet/source/fix-prep-script.patch b/pkgs/development/compilers/dotnet/source/fix-prep-script.patch
new file mode 100644
index 000000000000..11fdd997b04d
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/fix-prep-script.patch
@@ -0,0 +1,13 @@
+diff --git a/prep-source-build.sh b/prep-source-build.sh
+index 1db309bf2c5..8d938b66e04 100755
+--- a/prep-source-build.sh
++++ b/prep-source-build.sh
+@@ -249,7 +249,7 @@ if [ "$removeBinaries" == true ]; then
+   fi
+ 
+   # Initialize source-only toolset for binary detection (includes custom SDK setup, MSBuild resolver, and source-built resolver)
+-  source_only_toolset_init "$customSdkDir" "$psbDir" "true" "" "/p:DotNetBuildSourceOnly=true"
++  source_only_toolset_init "$customSdkDir" "$psbDir" "true" "" "/p:DotNetBuildSourceOnly=true" "/p:CustomPreviouslySourceBuiltPackagesPath=$psbDir"
+ 
+   "$_InitializeBuildTool" build \
+     "$REPO_ROOT/eng/init-detect-binaries.proj" \
diff --git a/pkgs/development/compilers/dotnet/source/fix-skiperroronprebuilts.patch b/pkgs/development/compilers/dotnet/source/fix-skiperroronprebuilts.patch
new file mode 100644
index 000000000000..0001eab7eb1b
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/fix-skiperroronprebuilts.patch
@@ -0,0 +1,13 @@
+diff --git a/eng/finish-source-only.proj b/eng/finish-source-only.proj
+index f1ff97926ea..b7d9f12d1e6 100644
+--- a/eng/finish-source-only.proj
++++ b/eng/finish-source-only.proj
+@@ -135,7 +135,7 @@
+       <PrebuiltErrorMessage>$(PrebuiltErrorMessage)See https://aka.ms/dotnet/prebuilts for guidance on what prebuilts are and how to eliminate them.</PrebuiltErrorMessage>
+     </PropertyGroup>
+ 
+-    <Error Condition="'@(DetectedPrebuiltPackage)' != ''" Text="$(PrebuiltErrorMessage)" />
++    <Error Condition="'@(DetectedPrebuiltPackage)' != '' and '$(SkipErrorOnPrebuilts)' != 'true'" Text="$(PrebuiltErrorMessage)" />
+ 
+     <MakeDir Directories="$(BaseIntermediateOutputPath)" />
+     <Touch Files="$(BaseIntermediateOutputPath)ReportPrebuiltUsage.complete" AlwaysCreate="true">
diff --git a/pkgs/development/compilers/dotnet/source/packages.nix b/pkgs/development/compilers/dotnet/source/packages.nix
new file mode 100644
index 000000000000..d804fa7032bc
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/packages.nix
@@ -0,0 +1,267 @@
+{
+  stdenvNoCC,
+  lib,
+  callPackage,
+  vmr,
+  xmlstarlet,
+  strip-nondeterminism,
+  zip,
+  nugetPackageHook,
+  baseName ? "dotnet",
+  fallbackTargetPackages ? { },
+}:
+
+let
+  mkWrapper = callPackage ../wrapper.nix { };
+  mkCommon =
+    type: args:
+    mkWrapper type (
+      stdenvNoCC.mkDerivation (
+        args
+        // {
+          outputs = args.outputs or [ "out" ] ++ [ "man" ];
+          postFixup = args.postFixup or "" + ''
+            ln -s ${vmr.man} $man
+          '';
+          propagatedSandboxProfile = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
+            (allow file-read* (subpath "/private/var/db/mds/system"))
+            (allow mach-lookup (global-name "com.apple.SecurityServer")
+                              (global-name "com.apple.system.opendirectoryd.membership"))
+          '';
+        }
+      )
+    );
+  inherit (vmr) targetRid releaseManifest;
+  sdkVersion = releaseManifest.sdkVersion;
+  runtimeVersion = releaseManifest.runtimeVersion;
+  aspnetcoreVersion = releaseManifest.aspNetCoreVersion or releaseManifest.runtimeVersion;
+
+  # TODO: do this properly
+  hostRid = targetRid;
+
+  mkPackage =
+    pname: version:
+    stdenvNoCC.mkDerivation {
+      inherit pname version;
+
+      src = vmr;
+      dontUnpack = true;
+
+      nativeBuildInputs = [
+        xmlstarlet
+        nugetPackageHook
+      ];
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p "$out"
+
+        pushd "$src"/lib/Private.SourceBuilt.Artifacts.*.${targetRid}
+        pushd ${pname}.${version}.nupkg
+
+        xmlstarlet \
+          sel -t \
+          -m /_:package/_:metadata \
+          -v _:id -nl \
+          -v _:version -nl \
+          *.nuspec | (
+          read id
+          read version
+          id=''${id,,}
+          version=''${version,,}
+          mkdir -p "$out"/share/nuget/packages/"$id"
+          cp -r . "$out"/share/nuget/packages/"$id"/"$version"
+          cd "$out"/share/nuget/packages/"$id"/"$version"
+          chmod +w .
+          for dir in tools runtimes/*/native; do
+            [[ ! -d "$dir" ]] || chmod -R +x "$dir"
+          done
+          echo {} > .nupkg.metadata
+        )
+
+        popd
+        popd
+
+        runHook postInstall
+      '';
+    };
+
+  packages = [
+    (mkPackage "Microsoft.AspNetCore.App.Ref" aspnetcore.version)
+    (mkPackage "Microsoft.NETCore.DotNetAppHost" runtime.version)
+    (mkPackage "Microsoft.NETCore.App.Ref" runtime.version)
+    (mkPackage "Microsoft.DotNet.ILCompiler" runtime.version)
+    (mkPackage "Microsoft.NET.ILLink.Tasks" runtime.version)
+    (mkPackage "Microsoft.NETCore.App.Crossgen2.${hostRid}" runtime.version)
+  ]
+  ++ lib.optional vmr.hasILCompiler (
+    mkPackage "runtime.${hostRid}.Microsoft.DotNet.ILCompiler" runtime.version
+  )
+  ++ lib.optionals (lib.versionOlder runtime.version "9") [
+    (mkPackage "Microsoft.NETCore.DotNetHost" runtime.version)
+    (mkPackage "Microsoft.NETCore.DotNetHostPolicy" runtime.version)
+    (mkPackage "Microsoft.NETCore.DotNetHostResolver" runtime.version)
+  ]
+  ++ targetPackages.${targetRid};
+
+  targetPackages = fallbackTargetPackages // {
+    ${targetRid} = [
+      (mkPackage "Microsoft.AspNetCore.App.Runtime.${targetRid}" aspnetcore.version)
+      (mkPackage "Microsoft.NETCore.App.Host.${targetRid}" runtime.version)
+      (mkPackage "Microsoft.NETCore.App.Runtime.${targetRid}" runtime.version)
+      (mkPackage "runtime.${targetRid}.Microsoft.NETCore.DotNetAppHost" runtime.version)
+    ]
+    ++ lib.optionals (lib.versionOlder runtime.version "9") [
+      (mkPackage "runtime.${targetRid}.Microsoft.NETCore.DotNetHost" runtime.version)
+      (mkPackage "runtime.${targetRid}.Microsoft.NETCore.DotNetHostPolicy" runtime.version)
+      (mkPackage "runtime.${targetRid}.Microsoft.NETCore.DotNetHostResolver" runtime.version)
+    ]
+    ++ lib.optionals (lib.versionAtLeast runtime.version "10") [
+      (mkPackage "Microsoft.NETCore.App.Runtime.NativeAOT.${targetRid}" runtime.version)
+    ];
+  };
+
+  sdk = mkCommon "sdk" {
+    pname = "${baseName}-sdk";
+    version = sdkVersion;
+
+    src = vmr;
+    dontUnpack = true;
+
+    nativeBuildInputs = [
+      xmlstarlet
+      strip-nondeterminism
+      zip
+    ];
+
+    outputs = [
+      "out"
+      "artifacts"
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out"/share
+      cp -r "$src"/lib/dotnet-sdk-${sdkVersion}-${targetRid} "$out"/share/dotnet
+      chmod +w "$out"/share/dotnet
+      mkdir "$out"/bin
+      ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
+
+      mkdir -p "$artifacts"
+      cp -r "$src"/lib/Private.SourceBuilt.Artifacts.*.${targetRid}/* "$artifacts"/
+      chmod +w -R "$artifacts"
+
+      local package
+
+      for package in "$artifacts"/{,SourceBuildReferencePackages/}*.nupkg; do
+        echo packing "$package" to artifacts
+        (cd "$package" && zip -rq0 "$package.tmp" .)
+        strip-nondeterminism --type zip "$package.tmp"
+        rm -r "$package"
+        mv "$package.tmp" "$package"
+      done
+
+      runHook postInstall
+    '';
+
+    ${
+      if stdenvNoCC.hostPlatform.isDarwin && lib.versionAtLeast sdkVersion "10" then
+        "postInstall"
+      else
+        null
+    } =
+      ''
+        mkdir -p "$out"/nix-support
+        cp "$src"/nix-support/manual-sdk-deps "$out"/nix-support/manual-sdk-deps
+      '';
+
+    passthru = {
+      inherit (vmr) icu targetRid hasILCompiler;
+
+      inherit
+        packages
+        targetPackages
+        runtime
+        aspnetcore
+        ;
+    };
+
+    meta = vmr.meta // {
+      mainProgram = "dotnet";
+    };
+  };
+
+  runtime = mkCommon "runtime" {
+    pname = "${baseName}-runtime";
+    version = runtimeVersion;
+
+    src = vmr;
+    dontUnpack = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out"/share
+      cp -r "$src/lib/dotnet-runtime-${runtimeVersion}-${targetRid}" "$out"/share/dotnet
+      chmod +w "$out"/share/dotnet
+      mkdir "$out"/bin
+      ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
+
+      runHook postInstall
+    '';
+
+    passthru = {
+      inherit (vmr) icu;
+    };
+
+    meta = vmr.meta // {
+      mainProgram = "dotnet";
+    };
+  };
+
+  aspnetcore = mkCommon "aspnetcore" {
+    pname = "${baseName}-aspnetcore-runtime";
+    version = aspnetcoreVersion;
+
+    src = vmr;
+    dontUnpack = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out"/share
+      cp -r "$src/lib/dotnet-runtime-${runtime.version}-${targetRid}" "$out"/share/dotnet
+      chmod +w "$out"/share/dotnet/shared
+      mkdir "$out"/bin
+      ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
+
+      cp -Tr "$src/lib/aspnetcore-runtime-${aspnetcoreVersion}-${targetRid}"/shared/Microsoft.AspNetCore.App "$out"/share/dotnet/shared/Microsoft.AspNetCore.App
+      chmod +w "$out"/share/dotnet/shared
+
+      runHook postInstall
+    '';
+
+    passthru = {
+      inherit (vmr) icu;
+    };
+
+    meta = vmr.meta // {
+      mainProgram = "dotnet";
+    };
+  };
+in
+{
+  inherit
+    vmr
+    sdk
+    runtime
+    aspnetcore
+    ;
+
+  packages = lib.recurseIntoAttrs (
+    # recursion can't handle . in the attribute names
+    lib.genAttrs' packages (p: lib.nameValuePair (lib.replaceString "." "-" p.pname) p)
+  );
+}
diff --git a/pkgs/development/compilers/dotnet/source/patch-npm-packages.proj b/pkgs/development/compilers/dotnet/source/patch-npm-packages.proj
new file mode 100644
index 000000000000..1096799f6f64
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/patch-npm-packages.proj
@@ -0,0 +1,5 @@
+<Project>
+  <Target Name="PatchNpmPackages" AfterTargets="RestoreNpmPackages">
+    <Exec Command="source '$(RepoRoot)/patch-shebangs.sh' &amp;&amp; patchShebangs %24(find '$(RepoRoot)' -name node_modules -type d) 2>&amp;1"/>
+  </Target>
+</Project>
diff --git a/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj b/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj
new file mode 100644
index 000000000000..17afb946565f
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj
@@ -0,0 +1,8 @@
+<Project>
+  <Target Name="PatchIlasm" AfterTargets="ResolveIlToolPaths">
+    <Exec Command="patch-nupkgs '$(NUGET_PACKAGES)' 2>&amp;1"/>
+  </Target>
+  <Target Name="PatchCrossgen" AfterTargets="Restore;_PrepareForReadyToRunCompilation;PrepareForCrossGen">
+    <Exec Command="patch-nupkgs '$(NUGET_PACKAGES)' 2>&amp;1"/>
+  </Target>
+</Project>
diff --git a/pkgs/development/compilers/dotnet/source/record-downloaded-packages.proj b/pkgs/development/compilers/dotnet/source/record-downloaded-packages.proj
new file mode 100644
index 000000000000..f5483f3b9d70
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/record-downloaded-packages.proj
@@ -0,0 +1,17 @@
+<Project>
+  <Target Name="NuGetToNix"
+    BeforeTargets="CopyInnerBuildRestoredPackages">
+    <ItemGroup>
+      <!-- dotnet 8 -->
+      <_NuGetToNixPackageCache Include="$(ProjectDirectory)artifacts/source-build/self/package-cache/"/>
+      <!-- dotnet 9 -->
+      <_NuGetToNixPackageCache Include="$(ProjectDirectory)artifacts/sb/package-cache/"/>
+      <!-- dotnet 10 -->
+      <_NuGetToNixPackageCache Include="$(RepoArtifactsPackageCache)"/>
+    </ItemGroup>
+    <Exec
+      Command="nuget-to-json '@(_NuGetToNixPackageCache)' >'$(ProjectDirectory)deps.json'"
+      WorkingDirectory="$(ProjectDirectory)"
+      Condition="Exists('%(Identity)')"/>
+  </Target>
+</Project>
diff --git a/pkgs/development/compilers/dotnet/source/stage0.nix b/pkgs/development/compilers/dotnet/source/stage0.nix
new file mode 100644
index 000000000000..ef08f24a024b
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/stage0.nix
@@ -0,0 +1,178 @@
+{
+  stdenv,
+  callPackage,
+  lib,
+  writeShellScript,
+  mkNugetDeps,
+  nix,
+  cacert,
+  nuget-to-json,
+  jq,
+  dotnetCorePackages,
+  xmlstarlet,
+  patchNupkgs,
+  symlinkJoin,
+  openssl,
+
+  baseName ? "dotnet",
+  releaseManifestFile,
+  tarballHash,
+  depsFile,
+  bootstrapSdk,
+}:
+
+let
+  mkPackages = callPackage ./packages.nix;
+  mkVMR = callPackage ./vmr.nix;
+
+  sdkPackages = symlinkJoin {
+    name = "${bootstrapSdk.name}-packages";
+    paths = map (
+      p:
+      p.override {
+        installable = true;
+      }
+    ) bootstrapSdk.packages;
+  };
+
+  vmr =
+    (mkVMR {
+      inherit
+        baseName
+        releaseManifestFile
+        tarballHash
+        bootstrapSdk
+        ;
+      hasRuntime = true;
+    }).overrideAttrs
+      (old: rec {
+        prebuiltPackages = mkNugetDeps {
+          name = "dotnet-vmr-deps";
+          sourceFile = depsFile;
+          installable = true;
+        };
+
+        nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [
+          xmlstarlet
+          patchNupkgs
+        ];
+
+        postPatch = old.postPatch or "" + ''
+          xmlstarlet ed \
+            --inplace \
+            -s //Project -t elem -n Import \
+            -i \$prev -t attr -n Project -v "${./patch-restored-packages.proj}" \
+            src/*/Directory.Build.targets
+        '';
+
+        postConfigure = old.postConfigure or "" + ''
+          [[ ! -v prebuiltPackages ]] || \
+            ln -sf "$prebuiltPackages"/share/nuget/source/*/*/*.nupkg prereqs/packages/prebuilt/
+          ln -sf "${sdkPackages}"/share/nuget/source/*/*/*.nupkg prereqs/packages/prebuilt/
+        '';
+
+        buildFlags =
+          old.buildFlags
+          ++ lib.optionals (lib.versionAtLeast old.version "9") [
+            # We need to set this as long as we have something in deps.json. Currently
+            # that's the portable ilasm/ildasm which aren't in the centos sourcebuilt
+            # artifacts.
+            "-p:SkipErrorOnPrebuilts=true"
+          ]
+          ++ lib.optionals (lib.versionAtLeast old.version "10") [
+            # eng/finish-source-only.proj(134,5): error : 2 new packages used not in baseline! See report at artifacts/log/Release/baseline-comparison.xml for more information. Package IDs are:
+            # eng/finish-source-only.proj(134,5): error : runtime.placeholder-rid.Microsoft.NETCore.ILAsm.10.0.0-preview.6.25302.104
+            # eng/finish-source-only.proj(134,5): error : runtime.placeholder-rid.Microsoft.NETCore.ILDAsm.10.0.0-preview.6.25302.104
+            # eng/finish-source-only.proj(134,5): error : Prebuilt usages are different from the baseline. If detected changes are acceptable, update baseline with:
+            #
+            # ValidateUsageAgainstBaseline is called with ContinueOnError=true,
+            # which demotes the above errors to warnings, but as of SDK 10, all
+            # warnings are promoted back to errors by default.
+            "--warnAsError"
+            "false"
+          ];
+
+        passthru =
+          old.passthru or { }
+          // (
+            let
+              inherit (vmr) targetRid updateScript;
+              otherRids = lib.remove targetRid (
+                map (system: dotnetCorePackages.systemToDotnetRid system) vmr.meta.platforms
+              );
+
+              pkg = vmr.overrideAttrs (old: {
+                nativeBuildInputs = old.nativeBuildInputs ++ [
+                  nix
+                  cacert
+                  nuget-to-json
+                  jq
+                ];
+                postPatch = old.postPatch or "" + ''
+                  xmlstarlet ed \
+                    --inplace \
+                    -s //Project -t elem -n Import \
+                    -i \$prev -t attr -n Project -v "${./record-downloaded-packages.proj}" \
+                    repo-projects/Directory.Build.targets
+
+                  # make nuget-client use the standard arcade package-cache dir, which
+                  # is where we scan for dependencies
+                  xmlstarlet ed \
+                    --inplace \
+                    -s //Project -t elem -n ItemGroup \
+                    -s \$prev -t elem -n EnvironmentVariables \
+                    -i \$prev -t attr -n Include -v 'NUGET_PACKAGES=$(ProjectDirectory)artifacts/sb/package-cache/' \
+                    repo-projects/nuget-client.proj
+
+                  # https://github.com/dotnet/dotnet/pull/546
+                  for proj in arcade nuget-client; do
+                    xmlstarlet ed \
+                      --inplace \
+                      -s //Project -t elem -n PropertyGroup \
+                      -s \$prev -t elem -n NoWarn -v '$(NoWarn);NU1901' \
+                      src/$proj/Directory.Build.props
+                  done
+                '';
+                buildFlags = [ "--online" ] ++ old.buildFlags;
+                prebuiltPackages = null;
+              });
+
+              drv = builtins.unsafeDiscardOutputDependency pkg.drvPath;
+            in
+            {
+              fetch-drv = drv;
+              fetch-deps = writeShellScript "fetch-dotnet-sdk-deps" ''
+                ${nix}/bin/nix-shell --pure --run 'source /dev/stdin' "${drv}" << 'EOF'
+                set -e
+
+                tmp=$(mktemp -d)
+                trap 'rm -fr "$tmp"' EXIT
+
+                HOME=$tmp/.home
+                cd "$tmp"
+
+                phases="''${prePhases[*]:-} unpackPhase patchPhase ''${preConfigurePhases[*]:-} \
+                  configurePhase ''${preBuildPhases[*]:-} buildPhase checkPhase" \
+                  genericBuild
+
+                # intentionally after calling stdenv
+                set -Eeuo pipefail
+                shopt -s nullglob
+
+                depsFiles=(./src/*/deps.json)
+
+                combined=$(nix-build ${toString ./combine-deps.nix} \
+                  --arg list "[ ''${depsFiles[*]} ]" \
+                  --argstr baseRid ${targetRid} \
+                  --arg otherRids '${lib.generators.toPretty { multiline = false; } otherRids}')
+
+                jq . "$combined" > deps.json
+
+                mv deps.json "${toString prebuiltPackages.sourceFile}"
+                EOF
+              '';
+            }
+          );
+      });
+in
+mkPackages { inherit baseName vmr; }
diff --git a/pkgs/development/compilers/dotnet/source/stage1.nix b/pkgs/development/compilers/dotnet/source/stage1.nix
new file mode 100644
index 000000000000..71cd8e8873e2
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/stage1.nix
@@ -0,0 +1,33 @@
+{
+  stdenv,
+  lib,
+  callPackage,
+
+  releaseManifestFile,
+  tarballHash,
+  depsFile,
+  bootstrapSdk,
+}@args:
+
+let
+  mkVMR = callPackage ./vmr.nix;
+
+  stage0 = callPackage ./stage0.nix (
+    args
+    // {
+      baseName = "dotnet-stage0";
+    }
+  );
+
+in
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
diff --git a/pkgs/development/compilers/dotnet/source/update-dotnet-vmr.sh b/pkgs/development/compilers/dotnet/source/update-dotnet-vmr.sh
new file mode 100755
index 000000000000..7746fbb5a525
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/update-dotnet-vmr.sh
@@ -0,0 +1,139 @@
+#! @nix@/bin/nix-shell
+#! nix-shell -i @runtimeShell@ --pure @drv@ --keep UPDATE_NIX_ATTR_PATH
+set -euo pipefail
+
+tag=${1-}
+
+if [[ -n $tag ]]; then
+    query=$(cat <<EOF
+        map(
+            select(
+                (.tag_name == "$tag"))) |
+        first
+EOF
+    )
+else
+    query=$(cat <<EOF
+        map(
+            select(
+                @prereleaseExpr@
+                .draft == false and
+                (.tag_name | startswith("v@sdkVersionPrefix@")))) |
+        first
+EOF
+    )
+fi
+
+query="$query "$(cat <<EOF
+    | (
+        .tag_name,
+        (.assets |
+            .[] |
+            select(.name == "release.json") |
+            .browser_download_url),
+        (.assets |
+            .[] |
+            select(.name | endswith(".tar.gz.sig")) |
+            .browser_download_url))
+EOF
+)
+
+(
+    curl -fsSL https://api.github.com/repos/dotnet/dotnet/releases | \
+    jq -er "$query" \
+) | (
+    read tagName
+    read releaseUrl
+    read sigUrl
+
+    # TMPDIR might be really long, which breaks gpg
+    tmp="$(TMPDIR=/tmp mktemp -d)"
+    trap 'rm -rf "$tmp"' EXIT
+
+    cd "$tmp"
+
+    curl -fsSL "$releaseUrl" -o release.json
+
+    if [[ -z $tag && "$tagName" == "@tag@" ]]; then
+        >&2 echo "release is already $tagName"
+        exit
+    fi
+
+    tarballUrl=https://github.com/dotnet/dotnet/archive/refs/tags/$tagName.tar.gz
+
+    mapfile -t prefetch < <(nix-prefetch-url --print-path "$tarballUrl")
+    tarballHash=$(nix-hash --to-sri --type sha256 "${prefetch[0]}")
+    tarball=${prefetch[1]}
+
+    # recent dotnet 10 releases don't have a signature for the github tarball
+    if [[ ! $sigUrl = */dotnet-source-* ]]; then
+      curl -fssL "$sigUrl" -o release.sig
+
+      (
+          export GNUPGHOME=$PWD/.gnupg
+          mkdir -m 700 -p $GNUPGHOME
+          trap 'gpgconf --kill all' EXIT
+          gpg --no-autostart --batch --import @releaseKey@
+          gpg --no-autostart --batch --verify release.sig "$tarball"
+      )
+    fi
+
+    tar --strip-components=1 --no-wildcards-match-slash --wildcards -xzf "$tarball" \*/eng/Versions.props \*/global.json \*/prep\*.sh
+    artifactsVersion=$(xq -r '.Project.PropertyGroup |
+        map(select(.PrivateSourceBuiltArtifactsVersion))
+        | .[] | .PrivateSourceBuiltArtifactsVersion' eng/Versions.props)
+
+    if [[ "$artifactsVersion" != "" ]]; then
+        artifactVar=$(grep ^defaultArtifactsRid= prep-source-build.sh)
+        eval "$artifactVar"
+
+        artifactsFile=Private.SourceBuilt.Artifacts.$artifactsVersion.$defaultArtifactsRid.tar.gz
+        artifactsUrl=@dotnetBuildUrl@/$artifactsFile
+
+        curl -fsSL "$artifactsUrl" --head || {
+          [[ $? == 22 ]]
+          artifactsUrl=https://ci.dot.net/public/source-build/$artifactsFile
+        }
+    else
+        artifactsUrl=$(xq -r '.Project.PropertyGroup |
+            map(select(.PrivateSourceBuiltArtifactsUrl))
+            | .[] | .PrivateSourceBuiltArtifactsUrl' eng/Versions.props)
+        artifactsUrl="${artifactsUrl/dotnetcli.azureedge.net/builds.dotnet.microsoft.com}"
+    fi
+
+    artifactsHash=$(nix-prefetch-url "$artifactsUrl")
+    artifactsHash=$(nix-hash --to-sri --type sha256 "$artifactsHash")
+
+    sdkVersion=$(jq -er .tools.dotnet global.json)
+
+    # below needs to be run in nixpkgs because toOutputPath uses relative paths
+    cd -
+
+    cp "$tmp"/release.json "@releaseManifestFile@"
+
+    jq --null-input \
+        --arg _0 "$tarballHash" \
+        --arg _1 "$artifactsUrl" \
+        --arg _2 "$artifactsHash" \
+        '{
+            "tarballHash": $_0,
+            "artifactsUrl": $_1,
+            "artifactsHash": $_2,
+        }' > "@releaseInfoFile@"
+
+    if [[ -n @bootstrapSdkFile@ ]]; then
+        updateSDK() {
+            @updateScript@ \
+                -o @bootstrapSdkFile@ --sdk "$1" >&2
+        }
+
+        updateSDK "$sdkVersion" || if [[ $? == 2 ]]; then
+            >&2 echo "WARNING: bootstrap sdk missing, attempting to bootstrap with self"
+            updateSDK "$(jq -er .sdkVersion "$tmp"/release.json)"
+        else
+            exit 1
+        fi
+    fi
+
+    $(nix-build -A $UPDATE_NIX_ATTR_PATH.fetch-deps --no-out-link) >&2
+)
diff --git a/pkgs/development/compilers/dotnet/source/update.nix b/pkgs/development/compilers/dotnet/source/update.nix
new file mode 100644
index 000000000000..d40c18bbcf08
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/update.nix
@@ -0,0 +1,86 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchurl,
+  writeScript,
+  nix,
+  runtimeShell,
+  curl,
+  cacert,
+  jq,
+  yq,
+  gnupg,
+  replaceVarsWith,
+
+  releaseManifestFile,
+  releaseInfoFile,
+  bootstrapSdkFile,
+  allowPrerelease,
+}:
+
+let
+  inherit (lib.importJSON releaseManifestFile) channel tag sdkVersion;
+
+  # version including up to the sdk feature band
+  sdkVersionPrefix =
+    let
+      parts = lib.take 3 (lib.splitVersion sdkVersion);
+      patch = lib.elemAt parts 2;
+      band = lib.substring 0 (lib.stringLength patch - 2) patch;
+    in
+    lib.concatStringsSep "." (lib.replaceElemAt parts 2 band);
+
+  pkg = stdenvNoCC.mkDerivation {
+    name = "update-dotnet-vmr-env";
+
+    nativeBuildInputs = [
+      nix
+      curl
+      cacert
+      jq
+      yq
+      gnupg
+    ];
+  };
+
+  releaseKey = fetchurl {
+    url = "https://dotnet.microsoft.com/download/dotnet/release-key-2023.asc";
+    hash = "sha256-F668QB55md0GQvoG0jeA66Fb2RbrsRhFTzTbXIX3GUo=";
+  };
+
+  drv = builtins.unsafeDiscardOutputDependency pkg.drvPath;
+
+  toOutputPath =
+    path:
+    let
+      root = ../../../..;
+    in
+    lib.path.removePrefix root path;
+
+in
+replaceVarsWith {
+  src = ./update-dotnet-vmr.sh;
+
+  replacements = {
+    inherit
+      nix
+      runtimeShell
+      drv
+      sdkVersionPrefix
+      tag
+      releaseKey
+      ;
+    prereleaseExpr = lib.optionalString (!allowPrerelease) ".prerelease == false and";
+    dotnetBuildUrl =
+      "https://builds.dotnet.microsoft.com/"
+      + (
+        if lib.versionAtLeast channel "10" then "dotnet/source-build" else "source-built-artifacts/assets"
+      );
+    releaseManifestFile = toOutputPath releaseManifestFile;
+    releaseInfoFile = toOutputPath releaseInfoFile;
+    updateScript = lib.escapeShellArg (toOutputPath ./update.sh);
+    bootstrapSdkFile = lib.escapeShellArg (lib.mapNullable toOutputPath bootstrapSdkFile);
+  };
+
+  isExecutable = true;
+}
diff --git a/pkgs/development/compilers/dotnet/source/vmr-compiler-opt-v8.patch b/pkgs/development/compilers/dotnet/source/vmr-compiler-opt-v8.patch
new file mode 100644
index 000000000000..f1d45e0a0137
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/vmr-compiler-opt-v8.patch
@@ -0,0 +1,49 @@
+diff --git a/src/runtime/src/native/corehost/corehost.cpp b/src/runtime/src/native/corehost/corehost.cpp
+index 5edc2fbf5d5..1b3f5b1a23a 100644
+--- a/src/runtime/src/native/corehost/corehost.cpp
++++ b/src/runtime/src/native/corehost/corehost.cpp
+@@ -40,14 +40,27 @@
+ #define EMBED_HASH_LO_PART_UTF8 "74e592c2fa383d4a3960714caef0c4f2"
+ #define EMBED_HASH_FULL_UTF8    (EMBED_HASH_HI_PART_UTF8 EMBED_HASH_LO_PART_UTF8) // NUL terminated
+ 
++// This avoids compiler optimization which cause EMBED_HASH_HI_PART_UTF8 EMBED_HASH_LO_PART_UTF8
++// to be placed adjacent causing them to match EMBED_HASH_FULL_UTF8 when searched for replacing.
++// See https://github.com/dotnet/runtime/issues/109611 for more details.
++static bool compare_memory_nooptimization(volatile const char* a, volatile const char* b, size_t length)
++{
++    for (size_t i = 0; i < length; i++)
++    {
++        if (*a++ != *b++)
++            return false;
++    }
++    return true;
++}
++
+ bool is_exe_enabled_for_execution(pal::string_t* app_dll)
+ {
+     constexpr int EMBED_SZ = sizeof(EMBED_HASH_FULL_UTF8) / sizeof(EMBED_HASH_FULL_UTF8[0]);
+     constexpr int EMBED_MAX = (EMBED_SZ > 1025 ? EMBED_SZ : 1025); // 1024 DLL name length, 1 NUL
+ 
+     // Contains the EMBED_HASH_FULL_UTF8 value at compile time or the managed DLL name replaced by "dotnet build".
+-    // Must not be 'const' because std::string(&embed[0]) below would bind to a const string ctor plus length
+-    // where length is determined at compile time (=64) instead of the actual length of the string at runtime.
++    // Must not be 'const' because strlen below could be determined at compile time (=64) instead of the actual
++    // length of the string at runtime.
+     static char embed[EMBED_MAX] = EMBED_HASH_FULL_UTF8;     // series of NULs followed by embed hash string
+ 
+     static const char hi_part[] = EMBED_HASH_HI_PART_UTF8;
+@@ -64,10 +77,10 @@ bool is_exe_enabled_for_execution(pal::string_t* app_dll)
+     size_t hi_len = (sizeof(hi_part) / sizeof(hi_part[0])) - 1;
+     size_t lo_len = (sizeof(lo_part) / sizeof(lo_part[0])) - 1;
+ 
+-    std::string binding(&embed[0]);
+-    if ((binding.size() >= (hi_len + lo_len)) &&
+-        binding.compare(0, hi_len, &hi_part[0]) == 0 &&
+-        binding.compare(hi_len, lo_len, &lo_part[0]) == 0)
++    size_t binding_len = strlen(&embed[0]);
++    if ((binding_len >= (hi_len + lo_len))
++         && compare_memory_nooptimization(&embed[0], hi_part, hi_len) == 0
++         && compare_memory_nooptimization(&embed[hi_len], lo_part, lo_len))
+     {
+         trace::error(_X("This executable is not bound to a managed DLL to execute. The binding value is: '%s'"), app_dll->c_str());
+         return false;
diff --git a/pkgs/development/compilers/dotnet/source/vmr-compiler-opt-v9.patch b/pkgs/development/compilers/dotnet/source/vmr-compiler-opt-v9.patch
new file mode 100644
index 000000000000..cffa4be25310
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/vmr-compiler-opt-v9.patch
@@ -0,0 +1,220 @@
+From 4e333377f97ab8f0f47ba7606844c34cb61d1db0 Mon Sep 17 00:00:00 2001
+From: Omair Majid <omajid@redhat.com>
+Date: Mon, 9 Dec 2024 17:44:10 -0500
+Subject: [PATCH 1/4] Avoid all compiler optimization on embedded apphost hash
+
+We assume that there is a single copy of the apphost hash in the apphost
+binary. And that it hasn't been modified by the compiler. However, the
+compiler can optimize the hash multiple ways, including re-ordering
+elements of the hash  or duplicating the contents of the hash. This can
+currently happen under certain compiler versions and optimization flags.
+
+Try and avoid that by marking the hash as a volatile string and
+implementing comparisons/copying/initialization that respects that.
+
+Fixes: #109611
+---
+ src/runtime/src/native/corehost/corehost.cpp | 31 ++++++++++++++++++++++++++-----
+ 1 file changed, 26 insertions(+), 5 deletions(-)
+
+diff --git a/src/runtime/src/native/corehost/corehost.cpp b/src/runtime/src/native/corehost/corehost.cpp
+index 6de7acfbd08576..6d40a337d574a2 100644
+--- a/src/runtime/src/native/corehost/corehost.cpp
++++ b/src/runtime/src/native/corehost/corehost.cpp
+@@ -40,6 +40,24 @@
+ #define EMBED_HASH_LO_PART_UTF8 "74e592c2fa383d4a3960714caef0c4f2"
+ #define EMBED_HASH_FULL_UTF8    (EMBED_HASH_HI_PART_UTF8 EMBED_HASH_LO_PART_UTF8) // NUL terminated
+ 
++void to_non_volatile(volatile const char* cstr, char* output, size_t length)
++{
++    for (size_t i = 0; i < length; i++)
++    {
++        output[i] = cstr[i];
++    }
++}
++
++bool compare_memory_nooptimization(volatile const char* a, volatile const char* b, size_t length)
++{
++    for (size_t i = 0; i < length; i++)
++    {
++        if (*a++ != *b++)
++            return false;
++    }
++    return true;
++}
++
+ bool is_exe_enabled_for_execution(pal::string_t* app_dll)
+ {
+     constexpr int EMBED_SZ = sizeof(EMBED_HASH_FULL_UTF8) / sizeof(EMBED_HASH_FULL_UTF8[0]);
+@@ -48,18 +66,21 @@ bool is_exe_enabled_for_execution(pal::string_t* app_dll)
+     // Contains the EMBED_HASH_FULL_UTF8 value at compile time or the managed DLL name replaced by "dotnet build".
+     // Must not be 'const' because std::string(&embed[0]) below would bind to a const string ctor plus length
+     // where length is determined at compile time (=64) instead of the actual length of the string at runtime.
+-    static char embed[EMBED_MAX] = EMBED_HASH_FULL_UTF8;     // series of NULs followed by embed hash string
++    volatile static char embed[EMBED_MAX] = EMBED_HASH_FULL_UTF8;     // series of NULs followed by embed hash string
+ 
+     static const char hi_part[] = EMBED_HASH_HI_PART_UTF8;
+     static const char lo_part[] = EMBED_HASH_LO_PART_UTF8;
+ 
+-    if (!pal::clr_palstring(embed, app_dll))
++    char working_copy_embed[EMBED_MAX];
++    to_non_volatile(embed, working_copy_embed, EMBED_MAX);
++
++    if (!pal::clr_palstring(&working_copy_embed[0], app_dll))
+     {
+         trace::error(_X("The managed DLL bound to this executable could not be retrieved from the executable image."));
+         return false;
+     }
+ 
+-    std::string binding(&embed[0]);
++    std::string binding(&working_copy_embed[0]);
+ 
+     // Check if the path exceeds the max allowed size
+     if (binding.size() > EMBED_MAX - 1) // -1 for null terminator
+@@ -74,8 +95,8 @@ bool is_exe_enabled_for_execution(pal::string_t* app_dll)
+     size_t hi_len = (sizeof(hi_part) / sizeof(hi_part[0])) - 1;
+     size_t lo_len = (sizeof(lo_part) / sizeof(lo_part[0])) - 1;
+     if (binding.size() >= (hi_len + lo_len)
+-        && binding.compare(0, hi_len, &hi_part[0]) == 0
+-        && binding.compare(hi_len, lo_len, &lo_part[0]) == 0)
++        && compare_memory_nooptimization(binding.c_str(), hi_part, hi_len)
++        && compare_memory_nooptimization(binding.substr(hi_len).c_str(), lo_part, lo_len))
+     {
+         trace::error(_X("This executable is not bound to a managed DLL to execute. The binding value is: '%s'"), app_dll->c_str());
+         return false;
+
+From 2c67debff3f84519b7b5cba49232aaa2396a9f3e Mon Sep 17 00:00:00 2001
+From: Aaron R Robinson <arobins@microsoft.com>
+Date: Wed, 26 Mar 2025 20:40:51 -0700
+Subject: [PATCH 2/4] Apply feedback
+
+---
+ src/runtime/src/native/corehost/corehost.cpp | 20 ++++++--------------
+ 1 file changed, 6 insertions(+), 14 deletions(-)
+
+diff --git a/src/runtime/src/native/corehost/corehost.cpp b/src/runtime/src/native/corehost/corehost.cpp
+index 6d40a337d574a2..9d2648c0ba84fa 100644
+--- a/src/runtime/src/native/corehost/corehost.cpp
++++ b/src/runtime/src/native/corehost/corehost.cpp
+@@ -40,14 +40,9 @@
+ #define EMBED_HASH_LO_PART_UTF8 "74e592c2fa383d4a3960714caef0c4f2"
+ #define EMBED_HASH_FULL_UTF8    (EMBED_HASH_HI_PART_UTF8 EMBED_HASH_LO_PART_UTF8) // NUL terminated
+ 
+-void to_non_volatile(volatile const char* cstr, char* output, size_t length)
+-{
+-    for (size_t i = 0; i < length; i++)
+-    {
+-        output[i] = cstr[i];
+-    }
+-}
+-
++// This is a workaround for a compiler workaround that
++// causes issues with inserting multiple static strings.
++// See https://github.com/dotnet/runtime/issues/109611 for more details.
+ bool compare_memory_nooptimization(volatile const char* a, volatile const char* b, size_t length)
+ {
+     for (size_t i = 0; i < length; i++)
+@@ -66,21 +61,18 @@ bool is_exe_enabled_for_execution(pal::string_t* app_dll)
+     // Contains the EMBED_HASH_FULL_UTF8 value at compile time or the managed DLL name replaced by "dotnet build".
+     // Must not be 'const' because std::string(&embed[0]) below would bind to a const string ctor plus length
+     // where length is determined at compile time (=64) instead of the actual length of the string at runtime.
+-    volatile static char embed[EMBED_MAX] = EMBED_HASH_FULL_UTF8;     // series of NULs followed by embed hash string
++    static char embed[EMBED_MAX] = EMBED_HASH_FULL_UTF8;     // series of NULs followed by embed hash string
+ 
+     static const char hi_part[] = EMBED_HASH_HI_PART_UTF8;
+     static const char lo_part[] = EMBED_HASH_LO_PART_UTF8;
+ 
+-    char working_copy_embed[EMBED_MAX];
+-    to_non_volatile(embed, working_copy_embed, EMBED_MAX);
+-
+-    if (!pal::clr_palstring(&working_copy_embed[0], app_dll))
++    if (!pal::clr_palstring(embed, app_dll))
+     {
+         trace::error(_X("The managed DLL bound to this executable could not be retrieved from the executable image."));
+         return false;
+     }
+ 
+-    std::string binding(&working_copy_embed[0]);
++    std::string binding(&embed[0]);
+ 
+     // Check if the path exceeds the max allowed size
+     if (binding.size() > EMBED_MAX - 1) // -1 for null terminator
+
+From 854143d39e7725d82547032f1ab47ea5da062b9f Mon Sep 17 00:00:00 2001
+From: Aaron R Robinson <arobins@microsoft.com>
+Date: Thu, 27 Mar 2025 19:04:09 -0700
+Subject: [PATCH 3/4] Feedback
+
+---
+ src/runtime/src/native/corehost/corehost.cpp | 16 ++++++++--------
+ 1 file changed, 8 insertions(+), 8 deletions(-)
+
+diff --git a/src/runtime/src/native/corehost/corehost.cpp b/src/runtime/src/native/corehost/corehost.cpp
+index 9d2648c0ba84fa..36902ccfa56c04 100644
+--- a/src/runtime/src/native/corehost/corehost.cpp
++++ b/src/runtime/src/native/corehost/corehost.cpp
+@@ -40,10 +40,10 @@
+ #define EMBED_HASH_LO_PART_UTF8 "74e592c2fa383d4a3960714caef0c4f2"
+ #define EMBED_HASH_FULL_UTF8    (EMBED_HASH_HI_PART_UTF8 EMBED_HASH_LO_PART_UTF8) // NUL terminated
+ 
+-// This is a workaround for a compiler workaround that
+-// causes issues with inserting multiple static strings.
++// This avoids compiler optimization which cause EMBED_HASH_HI_PART_UTF8 EMBED_HASH_LO_PART_UTF8
++// to be placed adjacent causing them to match EMBED_HASH_FULL_UTF8 when searched for replacing.
+ // See https://github.com/dotnet/runtime/issues/109611 for more details.
+-bool compare_memory_nooptimization(volatile const char* a, volatile const char* b, size_t length)
++static bool compare_memory_nooptimization(volatile const char* a, volatile const char* b, size_t length)
+ {
+     for (size_t i = 0; i < length; i++)
+     {
+@@ -72,10 +72,10 @@ bool is_exe_enabled_for_execution(pal::string_t* app_dll)
+         return false;
+     }
+ 
+-    std::string binding(&embed[0]);
++    size_t binding_len = strlen(&embed[0]);
+ 
+     // Check if the path exceeds the max allowed size
+-    if (binding.size() > EMBED_MAX - 1) // -1 for null terminator
++    if (binding_len > EMBED_MAX - 1) // -1 for null terminator
+     {
+         trace::error(_X("The managed DLL bound to this executable is longer than the max allowed length (%d)"), EMBED_MAX - 1);
+         return false;
+@@ -86,9 +86,9 @@ bool is_exe_enabled_for_execution(pal::string_t* app_dll)
+     // So use two parts of the string that will be unaffected by the edit.
+     size_t hi_len = (sizeof(hi_part) / sizeof(hi_part[0])) - 1;
+     size_t lo_len = (sizeof(lo_part) / sizeof(lo_part[0])) - 1;
+-    if (binding.size() >= (hi_len + lo_len)
+-        && compare_memory_nooptimization(binding.c_str(), hi_part, hi_len)
+-        && compare_memory_nooptimization(binding.substr(hi_len).c_str(), lo_part, lo_len))
++    if (binding_len >= (hi_len + lo_len)
++        && compare_memory_nooptimization(&embed[0], hi_part, hi_len)
++        && compare_memory_nooptimization(&embed[hi_len], lo_part, lo_len))
+     {
+         trace::error(_X("This executable is not bound to a managed DLL to execute. The binding value is: '%s'"), app_dll->c_str());
+         return false;
+
+From 842d62e499ce6511abf948cf5da8023cc6be8212 Mon Sep 17 00:00:00 2001
+From: Aaron R Robinson <arobins@microsoft.com>
+Date: Fri, 28 Mar 2025 15:44:47 -0700
+Subject: [PATCH 4/4] Feedback
+
+---
+ src/runtime/src/native/corehost/corehost.cpp | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/runtime/src/native/corehost/corehost.cpp b/src/runtime/src/native/corehost/corehost.cpp
+index 36902ccfa56c04..54eb128cb486bb 100644
+--- a/src/runtime/src/native/corehost/corehost.cpp
++++ b/src/runtime/src/native/corehost/corehost.cpp
+@@ -59,8 +59,8 @@ bool is_exe_enabled_for_execution(pal::string_t* app_dll)
+     constexpr int EMBED_MAX = (EMBED_SZ > 1025 ? EMBED_SZ : 1025); // 1024 DLL name length, 1 NUL
+ 
+     // Contains the EMBED_HASH_FULL_UTF8 value at compile time or the managed DLL name replaced by "dotnet build".
+-    // Must not be 'const' because std::string(&embed[0]) below would bind to a const string ctor plus length
+-    // where length is determined at compile time (=64) instead of the actual length of the string at runtime.
++    // Must not be 'const' because strlen below could be determined at compile time (=64) instead of the actual
++    // length of the string at runtime.
+     static char embed[EMBED_MAX] = EMBED_HASH_FULL_UTF8;     // series of NULs followed by embed hash string
+ 
+     static const char hi_part[] = EMBED_HASH_HI_PART_UTF8;
diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
new file mode 100644
index 000000000000..33b457d6822f
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -0,0 +1,551 @@
+{
+  llvmPackages_20,
+  lib,
+  fetchurl,
+  fetchpatch,
+  dotnetCorePackages,
+  jq,
+  curl,
+  git,
+  cmake,
+  pkg-config,
+  zlib,
+  icu,
+  lttng-ust_2_12,
+  krb5,
+  glibcLocales,
+  ensureNewerSourcesForZipFilesHook,
+  darwin,
+  xcbuild,
+  swiftPackages,
+  openssl,
+  getconf,
+  python3,
+  xmlstarlet,
+  nodejs,
+  cpio,
+  ninja,
+  callPackage,
+  unzip,
+  yq,
+  installShellFiles,
+
+  baseName ? "dotnet",
+  bootstrapSdk,
+  releaseManifestFile,
+  tarballHash,
+  hasRuntime,
+}:
+
+let
+  llvmPackages = llvmPackages_20;
+
+  stdenv = llvmPackages.stdenv;
+
+  inherit (stdenv)
+    isLinux
+    isDarwin
+    buildPlatform
+    targetPlatform
+    ;
+  inherit (swiftPackages) swift;
+
+  releaseManifest = lib.importJSON releaseManifestFile;
+  inherit (releaseManifest) sourceRepository tag;
+  release = releaseManifest.${if hasRuntime then "release" else "sdkVersion"};
+
+  buildRid = dotnetCorePackages.systemToDotnetRid buildPlatform.system;
+  targetRid = dotnetCorePackages.systemToDotnetRid targetPlatform.system;
+  targetArch = lib.elemAt (lib.splitString "-" targetRid) 1;
+
+  sigtool = callPackage ../sigtool.nix { };
+
+  _icu = if isDarwin then darwin.ICU else icu;
+
+  version = release;
+in
+stdenv.mkDerivation {
+  pname = "${baseName}-vmr";
+  inherit version;
+
+  # TODO: fix this in the binary sdk packages
+  preHook = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    addToSearchPath DYLD_LIBRARY_PATH "${_icu}/lib"
+    export DYLD_LIBRARY_PATH
+  '';
+
+  src = fetchurl {
+    url = "${sourceRepository}/archive/refs/tags/${tag}.tar.gz";
+    hash = tarballHash;
+  };
+
+  nativeBuildInputs = [
+    ensureNewerSourcesForZipFilesHook
+    jq
+    curl.bin
+    git
+    cmake
+    pkg-config
+    python3
+    xmlstarlet
+    unzip
+    yq
+    installShellFiles
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "9") [
+    nodejs
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "10") [
+    cpio
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "11") [
+    ninja
+  ]
+  ++ lib.optionals isDarwin [
+    getconf
+  ];
+
+  buildInputs = [
+    # this gets copied into the tree, but we still need the sandbox profile
+    bootstrapSdk
+    # the propagated build inputs in llvm.dev break swift compilation
+    llvmPackages.llvm.out
+    zlib
+    _icu
+    openssl
+  ]
+  ++ lib.optionals isLinux [
+    krb5
+    lttng-ust_2_12
+  ]
+  ++ lib.optionals isDarwin [
+    xcbuild
+    swift
+    krb5
+    sigtool
+  ];
+
+  # This is required to fix the error:
+  # > CSSM_ModuleLoad(): One or more parameters passed to a function were not valid.
+  # The error occurs during
+  # AppleCryptoNative_X509ImportCollection -> ReadX509 -> SecItemImport
+  # while importing trustedroots/codesignctl.pem. This happens during any dotnet
+  # restore operation.
+  # Enabling com.apple.system.opendirectoryd.membership causes swiftc to use
+  # /var/folders for its default cache path, so the swiftc -module-cache-path
+  # patch below is required.
+  sandboxProfile = ''
+    (allow file-read* (subpath "/private/var/db/mds/system"))
+    (allow mach-lookup (global-name "com.apple.SecurityServer")
+                       (global-name "com.apple.system.opendirectoryd.membership"))
+  '';
+
+  patches =
+    lib.optionals (lib.versionAtLeast version "9" && lib.versionOlder version "10") [
+      ./UpdateNuGetConfigPackageSourcesMappings-don-t-add-em.patch
+      ./vmr-compiler-opt-v9.patch
+    ]
+    ++ lib.optionals (lib.versionOlder version "9") [
+      ./fix-aspnetcore-portable-build.patch
+      ./vmr-compiler-opt-v8.patch
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "11") (
+      [
+        ./fix-skiperroronprebuilts.patch
+      ]
+      ++ lib.optional isDarwin ./fix-cmake-darwin.patch
+    );
+
+  postPatch = ''
+    # set the sdk version in global.json to match the bootstrap sdk
+    sdk_version=$(HOME=$(mktemp -d) ${bootstrapSdk}/bin/dotnet --version)
+    jq '(.tools.dotnet=$dotnet)' global.json --arg dotnet "$sdk_version" > global.json~
+    mv global.json{~,}
+
+    patchShebangs $(find -name \*.sh -type f -executable)
+
+    # I'm not sure why this is required, but these files seem to use the wrong
+    # property name.
+    # TODO: not needed in 9.0?
+    [[ ! -f src/xliff-tasks/eng/Versions.props ]] || \
+      sed -i 's:\bVersionBase\b:VersionPrefix:g' \
+        src/xliff-tasks/eng/Versions.props
+
+    # at least in 9.0 preview 1, this package depends on a specific beta build
+    # of System.CommandLine
+    xmlstarlet ed \
+      --inplace \
+      -s //Project -t elem -n PropertyGroup \
+      -s \$prev -t elem -n NoWarn -v '$(NoWarn);NU1603' \
+      src/nuget-client/src/NuGet.Core/NuGet.CommandLine.XPlat/NuGet.CommandLine.XPlat.csproj
+
+    # AD0001 crashes intermittently in source-build-reference-packages with
+    # CSC : error AD0001: Analyzer 'Microsoft.NetCore.CSharp.Analyzers.Runtime.CSharpDetectPreviewFeatureAnalyzer' threw an exception of type 'System.NullReferenceException' with message 'Object reference not set to an instance of an object.'.
+    # possibly related to https://github.com/dotnet/runtime/issues/90356
+    xmlstarlet ed \
+      --inplace \
+      -s //Project -t elem -n PropertyGroup \
+      -s \$prev -t elem -n NoWarn -v '$(NoWarn);AD0001' \
+      src/source-build-reference-packages/src/referencePackages/Directory.Build.props
+
+  ''
+  + lib.optionalString (lib.versionOlder version "10") ''
+    # https://github.com/microsoft/ApplicationInsights-dotnet/issues/2848
+    xmlstarlet ed \
+      --inplace \
+      -u //_:Project/_:PropertyGroup/_:BuildNumber -v 0 \
+      src/source-build-externals/src/application-insights/.props/_GlobalStaticVersion.props
+  ''
+  + lib.optionalString hasRuntime ''
+
+    # this fixes compile errors with clang 15 (e.g. darwin)
+    substituteInPlace \
+      src/runtime/src/native/libs/CMakeLists.txt \
+      --replace-fail 'add_compile_options(-Weverything)' 'add_compile_options(-Wall)'
+  ''
+  + lib.optionalString (lib.versionAtLeast version "9" && hasRuntime) (
+    ''
+      # repro.csproj fails to restore due to missing freebsd packages
+      xmlstarlet ed \
+        --inplace \
+        -s //Project -t elem -n PropertyGroup \
+        -s \$prev -t elem -n RuntimeIdentifiers -v ${targetRid} \
+        src/runtime/src/coreclr/tools/aot/ILCompiler/repro/repro.csproj
+
+      # https://github.com/dotnet/runtime/pull/98559#issuecomment-1965338627
+      xmlstarlet ed \
+        --inplace \
+        -s //Project -t elem -n PropertyGroup \
+        -s \$prev -t elem -n NoWarn -v '$(NoWarn);CS9216' \
+        src/runtime/Directory.Build.props
+
+      # https://github.com/dotnet/source-build/issues/3131#issuecomment-2030215805
+      substituteInPlace \
+        src/aspnetcore/eng/Dependencies.props \
+        --replace-fail \
+        "'\$(DotNetBuildSourceOnly)' == 'true'" \
+        "'\$(DotNetBuildSourceOnly)' == 'true' and \$(PortableBuild) == 'false'"
+
+      # https://github.com/dotnet/source-build/issues/4325
+      xmlstarlet ed \
+        --inplace \
+        -r '//Target[@Name="UnpackTarballs"]/Move' -v Copy \
+        eng/init-source-only.proj
+
+      # error: _FORTIFY_SOURCE requires compiling with optimization (-O) [-Werror,-W#warnings]
+      substituteInPlace \
+        src/runtime/src/coreclr/ilasm/CMakeLists.txt \
+        --replace-fail 'set_source_files_properties( prebuilt/asmparse.cpp PROPERTIES COMPILE_FLAGS "-O0" )' ""
+    ''
+    + lib.optionalString (lib.versionOlder version "10") ''
+
+      # https://github.com/dotnet/source-build/issues/4444
+      xmlstarlet ed \
+        --inplace \
+        -s '//Project/Target/MSBuild[@Targets="Restore"]' \
+        -t attr -n Properties -v "NUGET_PACKAGES='\$(CurrentRepoSourceBuildPackageCache)'" \
+        src/aspnetcore/eng/Tools.props
+      # patch packages installed from npm cache
+      xmlstarlet ed \
+        --inplace \
+        -s //Project -t elem -n Import \
+        -i \$prev -t attr -n Project -v "${./patch-npm-packages.proj}" \
+        src/aspnetcore/eng/DotNetBuild.props
+    ''
+  )
+  + lib.optionalString (isLinux && hasRuntime) (
+    ''
+      substituteInPlace \
+        src/runtime/src/native/libs/System.Security.Cryptography.Native/opensslshim.c \
+        --replace-fail '"libssl.so"' '"${openssl.out}/lib/libssl.so"'
+
+      substituteInPlace \
+        src/runtime/src/native/libs/System.Net.Security.Native/pal_gssapi.c \
+        --replace-fail '"libgssapi_krb5.so.2"' '"${lib.getLib krb5}/lib/libgssapi_krb5.so.2"'
+
+      substituteInPlace \
+        src/runtime/src/native/libs/System.Globalization.Native/pal_icushim.c \
+        --replace-fail '"libicui18n.so"' '"${icu}/lib/libicui18n.so"' \
+        --replace-fail '"libicuuc.so"' '"${icu}/lib/libicuuc.so"'
+    ''
+    + lib.optionalString (lib.versionAtLeast version "9") ''
+      substituteInPlace \
+        src/runtime/src/native/libs/System.Globalization.Native/pal_icushim.c \
+        --replace-fail '#define VERSIONED_LIB_NAME_LEN 64' '#define VERSIONED_LIB_NAME_LEN 256'
+    ''
+    + lib.optionalString (lib.versionOlder version "9") ''
+      substituteInPlace \
+        src/runtime/src/native/libs/System.Globalization.Native/pal_icushim.c \
+        --replace-warn 'libicuucName[64]' 'libicuucName[256]' \
+        --replace-warn 'libicui18nName[64]' 'libicui18nName[256]'
+    ''
+  )
+  + lib.optionalString (isDarwin && hasRuntime) (
+    ''
+      substituteInPlace \
+        src/runtime/src/native/libs/System.Globalization.Native/CMakeLists.txt \
+        --replace-fail '/usr/lib/libicucore.dylib' '${darwin.ICU}/lib/libicucore.dylib'
+
+      substituteInPlace \
+        src/runtime/src/installer/managed/Microsoft.NET.HostModel/HostModelUtils.cs \
+    ''
+    + lib.optionalString (lib.versionOlder version "10") "  src/sdk/src/Tasks/Microsoft.NET.Build.Tasks/targets/Microsoft.NET.Sdk.targets \\\n"
+    + ''
+        --replace-fail '/usr/bin/codesign' '${sigtool}/bin/codesign'
+
+      # fix: strip: error: unknown argument '-n'
+      substituteInPlace \
+        src/runtime/eng/native/functions.cmake \
+        --replace-fail ' -no_code_signature_warning' ""
+
+      # [...]/installer.singlerid.targets(434,5): error MSB3073: The command "pkgbuild [...]" exited with code 127
+      xmlstarlet ed \
+        --inplace \
+        -s //Project -t elem -n PropertyGroup \
+        -s \$prev -t elem -n SkipInstallerBuild -v true \
+        src/runtime/Directory.Build.props
+    ''
+    + lib.optionalString (lib.versionAtLeast version "10" && hasRuntime) ''
+      xmlstarlet ed \
+        --inplace \
+        -s //Project -t elem -n PropertyGroup \
+        -s \$prev -t elem -n SkipInstallerBuild -v true \
+        src/aspnetcore/Directory.Build.props
+    ''
+    + ''
+      # stop passing -sdk without a path
+      # stop using xcrun
+      # add -module-cache-path to fix swift errors, see sandboxProfile
+      # <unknown>:0: error: unable to open output file '/var/folders/[...]/C/clang/ModuleCache/[...]/SwiftShims-[...].pcm': 'Operation not permitted'
+      # <unknown>:0: error: could not build Objective-C module 'SwiftShims'
+      substituteInPlace \
+        src/runtime/src/native/libs/System.Security.Cryptography.Native.Apple/CMakeLists.txt \
+        --replace-fail ' -sdk ''${CMAKE_OSX_SYSROOT}' "" \
+        --replace-fail 'xcrun swiftc' 'swiftc -module-cache-path "$ENV{HOME}/.cache/module-cache"'
+
+      # fix: strip: error: unknown argument '-n'
+      substituteInPlace \
+        src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.targets \
+    ''
+    + lib.optionalString (
+      lib.versionAtLeast version "9" && hasRuntime
+    ) "  src/runtime/src/native/managed/native-library.targets \\\n"
+    + ''
+        --replace-fail ' -no_code_signature_warning' ""
+
+      # ld: library not found for -ld_classic
+      substituteInPlace \
+        src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.Unix.targets \
+    ''
+    + lib.optionalString (
+      lib.versionOlder version "10" && hasRuntime
+    ) "  src/runtime/src/coreclr/tools/aot/ILCompiler/ILCompiler.csproj \\\n"
+    + "  --replace-fail 'Include=\"-ld_classic\"' \"\"\n"
+    + lib.optionalString (lib.versionOlder version "9" && hasRuntime) ''
+      # [...]/build.proj(123,5): error : Did not find PDBs for the following SDK files:
+      # [...]/build.proj(123,5): error : sdk/8.0.102/System.Resources.Extensions.dll
+      # [...]/build.proj(123,5): error : sdk/8.0.102/System.CodeDom.dll
+      # [...]/build.proj(123,5): error : sdk/8.0.102/FSharp/System.Resources.Extensions.dll
+      # [...]/build.proj(123,5): error : sdk/8.0.102/FSharp/System.CodeDom.dll
+      substituteInPlace \
+        build.proj \
+        --replace-fail 'FailOnMissingPDBs="true"' 'FailOnMissingPDBs="false"'
+
+      substituteInPlace \
+        src/runtime/src/mono/CMakeLists.txt \
+        --replace-fail '/usr/lib/libicucore.dylib' '${darwin.ICU}/lib/libicucore.dylib'
+    ''
+  );
+
+  prepFlags = [
+    "--no-artifacts"
+    "--no-prebuilts"
+    "--with-packages"
+    bootstrapSdk.artifacts
+  ]
+  # https://github.com/dotnet/source-build/issues/5286#issuecomment-3097872768
+  ++ lib.optional (lib.versionAtLeast version "10") "-p:SkipArcadeSdkImport=true";
+
+  configurePhase =
+    let
+      prepScript = if (lib.versionAtLeast version "9") then "./prep-source-build.sh" else "./prep.sh";
+    in
+    ''
+      runHook preConfigure
+
+      # The build process tries to overwrite some things in the sdk (e.g.
+      # SourceBuild.MSBuildSdkResolver.dll), so it needs to be mutable.
+      cp -Tr ${bootstrapSdk}/share/dotnet .dotnet
+      chmod -R +w .dotnet
+
+      export HOME=$(mktemp -d)
+    ''
+    + lib.optionalString (lib.versionAtLeast version "10") ''
+      dotnet nuget add source "${bootstrapSdk.artifacts}"
+    ''
+    + ''
+      ${prepScript} $prepFlags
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
+
+      runHook postConfigure
+    '';
+
+  postConfigure = lib.optionalString (lib.versionAtLeast version "9" && hasRuntime) ''
+    # see patch-npm-packages.proj
+    typeset -f isScript patchShebangs > src/aspnetcore/patch-shebangs.sh
+  '';
+
+  dontConfigureNuget = true; # NUGET_PACKAGES breaks the build
+  dontUseCmakeConfigure = true;
+
+  # https://github.com/NixOS/nixpkgs/issues/38991
+  # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
+  LOCALE_ARCHIVE = lib.optionalString (
+    isLinux && glibcLocales != null
+  ) "${glibcLocales}/lib/locale/locale-archive";
+
+  # clang: error: argument unused during compilation: '-Wa,--compress-debug-sections' [-Werror,-Wunused-command-line-argument]
+  # caused by separateDebugInfo
+  NIX_CFLAGS_COMPILE = "-Wno-unused-command-line-argument";
+
+  buildFlags = [
+    "--with-packages"
+    bootstrapSdk.artifacts
+    "--clean-while-building"
+    "--release-manifest"
+    releaseManifestFile
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "9") [
+    "--source-build"
+  ]
+  ++ [
+    "--"
+    "-p:PortableBuild=true"
+  ]
+  ++ lib.optional (targetRid != buildRid) "-p:TargetRid=${targetRid}"
+  # https://github.com/dotnet/source-build/issues/5521
+  ++ lib.optionals (version == "11.0.0-preview.2") [
+    "--branding"
+    "repodefault "
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    # on darwin, in a sandbox, this causes:
+    # CSSM_ModuleLoad(): One or more parameters passed to a function were not valid.
+    export DOTNET_GENERATE_ASPNET_CERTIFICATE=0
+
+    # CLR_CC/CXX need to be set to stop the build system from using clang-11,
+    # which is unwrapped
+    # dotnet needs to be in PATH to fix:
+    # src/sdk/eng/restore-toolset.sh: line 114: /nix/store/[...]-dotnet-sdk-9.0.100-preview.2.24157.14//.version: Read-only file system
+    version= \
+    CLR_CC=$(command -v clang) \
+    CLR_CXX=$(command -v clang++) \
+    PATH=$PWD/.dotnet:$PATH \
+      ./build.sh $buildFlags
+
+    runHook postBuild
+  '';
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  installPhase =
+    let
+      assets = if (lib.versionAtLeast version "9") then "assets" else targetArch;
+      # 10.0.0-preview.6 ends up creating duplicate files in .nupkgs, for example in
+      # Microsoft.Internal.Runtime.AspNetCore.Transport.10.0.0-preview.6.25358.103.nupkg
+      #
+      # lib/net10.0//System.Diagnostics.EventLog.pdb
+      # lib/net10.0/System.Diagnostics.EventLog.pdb
+      unzipFlags = "-q" + lib.optionalString (lib.versionAtLeast version "10") "o" + "d";
+    in
+    ''
+      runHook preInstall
+
+      mkdir -p "$out"/lib
+
+      pushd "artifacts/${assets}/Release"
+      find . -name \*.tar.gz | while read archive; do
+        target=$out/lib/$(basename "$archive" .tar.gz)
+        # dotnet 9 currently has two copies of the sdk tarball
+        [[ ! -e "$target" ]] || continue
+        mkdir "$target"
+        tar -C "$target" -xzf "$PWD/$archive"
+      done
+      popd
+
+    ''
+    # unzip tarballs so we don't break dependency detection
+    + lib.optionalString (lib.versionAtLeast version "10") ''
+      find "$out"/lib/Private.SourceBuilt.Artifacts.*.${targetRid}/assets . -name \*.gz -exec gunzip {} \;
+    ''
+    + ''
+      local -r unpacked="$PWD/.unpacked"
+      for nupkg in $out/lib/Private.SourceBuilt.Artifacts.*.${targetRid}/{,SourceBuildReferencePackages/}*.nupkg; do
+          rm -rf "$unpacked"
+          unzip ${unzipFlags} "$unpacked" "$nupkg"
+          chmod -R +rw "$unpacked"
+          rm "$nupkg"
+          mv "$unpacked" "$nupkg"
+          # TODO: should we fix executable flags here? see dotnetInstallHook
+      done
+
+      installManPage src/sdk/documentation/manpages/sdk/*
+
+      runHook postInstall
+    '';
+
+  ${if stdenv.isDarwin && lib.versionAtLeast version "10" then "postInstall" else null} = ''
+    mkdir -p "$out"/nix-support
+    echo ${sigtool} > "$out"/nix-support/manual-sdk-deps
+  '';
+
+  # stripping dlls results in:
+  # Failed to load System.Private.CoreLib.dll (error code 0x8007000B)
+  # stripped crossgen2 results in:
+  # Failure processing application bundle; possible file corruption.
+  # this needs to be a bash array
+  preFixup = ''
+    stripExclude=(\*.dll crossgen2)
+  '';
+
+  separateDebugInfo = true;
+
+  passthru = {
+    inherit releaseManifest buildRid targetRid;
+    icu = _icu;
+    # ilcompiler is currently broken: https://github.com/dotnet/source-build/issues/1215
+    hasILCompiler = lib.versionAtLeast version "9";
+  };
+
+  meta = {
+    description = "Core functionality needed to create .NET Core projects, that is shared between Visual Studio and CLI";
+    homepage = "https://dotnet.github.io/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ corngood ];
+    mainProgram = "dotnet";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    # build deadlocks intermittently on rosetta
+    # https://github.com/dotnet/runtime/issues/111628
+    broken = stdenv.hostPlatform.system == "x86_64-darwin";
+  };
+}
diff --git a/pkgs/development/compilers/dotnet/stage0.nix b/pkgs/development/compilers/dotnet/stage0.nix
deleted file mode 100644
index ef08f24a024b..000000000000
--- a/pkgs/development/compilers/dotnet/stage0.nix
+++ /dev/null
@@ -1,178 +0,0 @@
-{
-  stdenv,
-  callPackage,
-  lib,
-  writeShellScript,
-  mkNugetDeps,
-  nix,
-  cacert,
-  nuget-to-json,
-  jq,
-  dotnetCorePackages,
-  xmlstarlet,
-  patchNupkgs,
-  symlinkJoin,
-  openssl,
-
-  baseName ? "dotnet",
-  releaseManifestFile,
-  tarballHash,
-  depsFile,
-  bootstrapSdk,
-}:
-
-let
-  mkPackages = callPackage ./packages.nix;
-  mkVMR = callPackage ./vmr.nix;
-
-  sdkPackages = symlinkJoin {
-    name = "${bootstrapSdk.name}-packages";
-    paths = map (
-      p:
-      p.override {
-        installable = true;
-      }
-    ) bootstrapSdk.packages;
-  };
-
-  vmr =
-    (mkVMR {
-      inherit
-        baseName
-        releaseManifestFile
-        tarballHash
-        bootstrapSdk
-        ;
-      hasRuntime = true;
-    }).overrideAttrs
-      (old: rec {
-        prebuiltPackages = mkNugetDeps {
-          name = "dotnet-vmr-deps";
-          sourceFile = depsFile;
-          installable = true;
-        };
-
-        nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [
-          xmlstarlet
-          patchNupkgs
-        ];
-
-        postPatch = old.postPatch or "" + ''
-          xmlstarlet ed \
-            --inplace \
-            -s //Project -t elem -n Import \
-            -i \$prev -t attr -n Project -v "${./patch-restored-packages.proj}" \
-            src/*/Directory.Build.targets
-        '';
-
-        postConfigure = old.postConfigure or "" + ''
-          [[ ! -v prebuiltPackages ]] || \
-            ln -sf "$prebuiltPackages"/share/nuget/source/*/*/*.nupkg prereqs/packages/prebuilt/
-          ln -sf "${sdkPackages}"/share/nuget/source/*/*/*.nupkg prereqs/packages/prebuilt/
-        '';
-
-        buildFlags =
-          old.buildFlags
-          ++ lib.optionals (lib.versionAtLeast old.version "9") [
-            # We need to set this as long as we have something in deps.json. Currently
-            # that's the portable ilasm/ildasm which aren't in the centos sourcebuilt
-            # artifacts.
-            "-p:SkipErrorOnPrebuilts=true"
-          ]
-          ++ lib.optionals (lib.versionAtLeast old.version "10") [
-            # eng/finish-source-only.proj(134,5): error : 2 new packages used not in baseline! See report at artifacts/log/Release/baseline-comparison.xml for more information. Package IDs are:
-            # eng/finish-source-only.proj(134,5): error : runtime.placeholder-rid.Microsoft.NETCore.ILAsm.10.0.0-preview.6.25302.104
-            # eng/finish-source-only.proj(134,5): error : runtime.placeholder-rid.Microsoft.NETCore.ILDAsm.10.0.0-preview.6.25302.104
-            # eng/finish-source-only.proj(134,5): error : Prebuilt usages are different from the baseline. If detected changes are acceptable, update baseline with:
-            #
-            # ValidateUsageAgainstBaseline is called with ContinueOnError=true,
-            # which demotes the above errors to warnings, but as of SDK 10, all
-            # warnings are promoted back to errors by default.
-            "--warnAsError"
-            "false"
-          ];
-
-        passthru =
-          old.passthru or { }
-          // (
-            let
-              inherit (vmr) targetRid updateScript;
-              otherRids = lib.remove targetRid (
-                map (system: dotnetCorePackages.systemToDotnetRid system) vmr.meta.platforms
-              );
-
-              pkg = vmr.overrideAttrs (old: {
-                nativeBuildInputs = old.nativeBuildInputs ++ [
-                  nix
-                  cacert
-                  nuget-to-json
-                  jq
-                ];
-                postPatch = old.postPatch or "" + ''
-                  xmlstarlet ed \
-                    --inplace \
-                    -s //Project -t elem -n Import \
-                    -i \$prev -t attr -n Project -v "${./record-downloaded-packages.proj}" \
-                    repo-projects/Directory.Build.targets
-
-                  # make nuget-client use the standard arcade package-cache dir, which
-                  # is where we scan for dependencies
-                  xmlstarlet ed \
-                    --inplace \
-                    -s //Project -t elem -n ItemGroup \
-                    -s \$prev -t elem -n EnvironmentVariables \
-                    -i \$prev -t attr -n Include -v 'NUGET_PACKAGES=$(ProjectDirectory)artifacts/sb/package-cache/' \
-                    repo-projects/nuget-client.proj
-
-                  # https://github.com/dotnet/dotnet/pull/546
-                  for proj in arcade nuget-client; do
-                    xmlstarlet ed \
-                      --inplace \
-                      -s //Project -t elem -n PropertyGroup \
-                      -s \$prev -t elem -n NoWarn -v '$(NoWarn);NU1901' \
-                      src/$proj/Directory.Build.props
-                  done
-                '';
-                buildFlags = [ "--online" ] ++ old.buildFlags;
-                prebuiltPackages = null;
-              });
-
-              drv = builtins.unsafeDiscardOutputDependency pkg.drvPath;
-            in
-            {
-              fetch-drv = drv;
-              fetch-deps = writeShellScript "fetch-dotnet-sdk-deps" ''
-                ${nix}/bin/nix-shell --pure --run 'source /dev/stdin' "${drv}" << 'EOF'
-                set -e
-
-                tmp=$(mktemp -d)
-                trap 'rm -fr "$tmp"' EXIT
-
-                HOME=$tmp/.home
-                cd "$tmp"
-
-                phases="''${prePhases[*]:-} unpackPhase patchPhase ''${preConfigurePhases[*]:-} \
-                  configurePhase ''${preBuildPhases[*]:-} buildPhase checkPhase" \
-                  genericBuild
-
-                # intentionally after calling stdenv
-                set -Eeuo pipefail
-                shopt -s nullglob
-
-                depsFiles=(./src/*/deps.json)
-
-                combined=$(nix-build ${toString ./combine-deps.nix} \
-                  --arg list "[ ''${depsFiles[*]} ]" \
-                  --argstr baseRid ${targetRid} \
-                  --arg otherRids '${lib.generators.toPretty { multiline = false; } otherRids}')
-
-                jq . "$combined" > deps.json
-
-                mv deps.json "${toString prebuiltPackages.sourceFile}"
-                EOF
-              '';
-            }
-          );
-      });
-in
-mkPackages { inherit baseName vmr; }
diff --git a/pkgs/development/compilers/dotnet/stage1.nix b/pkgs/development/compilers/dotnet/stage1.nix
deleted file mode 100644
index 71cd8e8873e2..000000000000
--- a/pkgs/development/compilers/dotnet/stage1.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  stdenv,
-  lib,
-  callPackage,
-
-  releaseManifestFile,
-  tarballHash,
-  depsFile,
-  bootstrapSdk,
-}@args:
-
-let
-  mkVMR = callPackage ./vmr.nix;
-
-  stage0 = callPackage ./stage0.nix (
-    args
-    // {
-      baseName = "dotnet-stage0";
-    }
-  );
-
-in
-(mkVMR {
-  inherit releaseManifestFile tarballHash;
-  bootstrapSdk = stage0.sdk.unwrapped;
-  hasRuntime = true;
-}).overrideAttrs
-  (old: {
-    passthru = old.passthru or { } // {
-      inherit stage0;
-      inherit (stage0.vmr) fetch-drv fetch-deps;
-    };
-  })
diff --git a/pkgs/development/compilers/dotnet/update-dotnet-vmr.sh b/pkgs/development/compilers/dotnet/update-dotnet-vmr.sh
deleted file mode 100755
index 7746fbb5a525..000000000000
--- a/pkgs/development/compilers/dotnet/update-dotnet-vmr.sh
+++ /dev/null
@@ -1,139 +0,0 @@
-#! @nix@/bin/nix-shell
-#! nix-shell -i @runtimeShell@ --pure @drv@ --keep UPDATE_NIX_ATTR_PATH
-set -euo pipefail
-
-tag=${1-}
-
-if [[ -n $tag ]]; then
-    query=$(cat <<EOF
-        map(
-            select(
-                (.tag_name == "$tag"))) |
-        first
-EOF
-    )
-else
-    query=$(cat <<EOF
-        map(
-            select(
-                @prereleaseExpr@
-                .draft == false and
-                (.tag_name | startswith("v@sdkVersionPrefix@")))) |
-        first
-EOF
-    )
-fi
-
-query="$query "$(cat <<EOF
-    | (
-        .tag_name,
-        (.assets |
-            .[] |
-            select(.name == "release.json") |
-            .browser_download_url),
-        (.assets |
-            .[] |
-            select(.name | endswith(".tar.gz.sig")) |
-            .browser_download_url))
-EOF
-)
-
-(
-    curl -fsSL https://api.github.com/repos/dotnet/dotnet/releases | \
-    jq -er "$query" \
-) | (
-    read tagName
-    read releaseUrl
-    read sigUrl
-
-    # TMPDIR might be really long, which breaks gpg
-    tmp="$(TMPDIR=/tmp mktemp -d)"
-    trap 'rm -rf "$tmp"' EXIT
-
-    cd "$tmp"
-
-    curl -fsSL "$releaseUrl" -o release.json
-
-    if [[ -z $tag && "$tagName" == "@tag@" ]]; then
-        >&2 echo "release is already $tagName"
-        exit
-    fi
-
-    tarballUrl=https://github.com/dotnet/dotnet/archive/refs/tags/$tagName.tar.gz
-
-    mapfile -t prefetch < <(nix-prefetch-url --print-path "$tarballUrl")
-    tarballHash=$(nix-hash --to-sri --type sha256 "${prefetch[0]}")
-    tarball=${prefetch[1]}
-
-    # recent dotnet 10 releases don't have a signature for the github tarball
-    if [[ ! $sigUrl = */dotnet-source-* ]]; then
-      curl -fssL "$sigUrl" -o release.sig
-
-      (
-          export GNUPGHOME=$PWD/.gnupg
-          mkdir -m 700 -p $GNUPGHOME
-          trap 'gpgconf --kill all' EXIT
-          gpg --no-autostart --batch --import @releaseKey@
-          gpg --no-autostart --batch --verify release.sig "$tarball"
-      )
-    fi
-
-    tar --strip-components=1 --no-wildcards-match-slash --wildcards -xzf "$tarball" \*/eng/Versions.props \*/global.json \*/prep\*.sh
-    artifactsVersion=$(xq -r '.Project.PropertyGroup |
-        map(select(.PrivateSourceBuiltArtifactsVersion))
-        | .[] | .PrivateSourceBuiltArtifactsVersion' eng/Versions.props)
-
-    if [[ "$artifactsVersion" != "" ]]; then
-        artifactVar=$(grep ^defaultArtifactsRid= prep-source-build.sh)
-        eval "$artifactVar"
-
-        artifactsFile=Private.SourceBuilt.Artifacts.$artifactsVersion.$defaultArtifactsRid.tar.gz
-        artifactsUrl=@dotnetBuildUrl@/$artifactsFile
-
-        curl -fsSL "$artifactsUrl" --head || {
-          [[ $? == 22 ]]
-          artifactsUrl=https://ci.dot.net/public/source-build/$artifactsFile
-        }
-    else
-        artifactsUrl=$(xq -r '.Project.PropertyGroup |
-            map(select(.PrivateSourceBuiltArtifactsUrl))
-            | .[] | .PrivateSourceBuiltArtifactsUrl' eng/Versions.props)
-        artifactsUrl="${artifactsUrl/dotnetcli.azureedge.net/builds.dotnet.microsoft.com}"
-    fi
-
-    artifactsHash=$(nix-prefetch-url "$artifactsUrl")
-    artifactsHash=$(nix-hash --to-sri --type sha256 "$artifactsHash")
-
-    sdkVersion=$(jq -er .tools.dotnet global.json)
-
-    # below needs to be run in nixpkgs because toOutputPath uses relative paths
-    cd -
-
-    cp "$tmp"/release.json "@releaseManifestFile@"
-
-    jq --null-input \
-        --arg _0 "$tarballHash" \
-        --arg _1 "$artifactsUrl" \
-        --arg _2 "$artifactsHash" \
-        '{
-            "tarballHash": $_0,
-            "artifactsUrl": $_1,
-            "artifactsHash": $_2,
-        }' > "@releaseInfoFile@"
-
-    if [[ -n @bootstrapSdkFile@ ]]; then
-        updateSDK() {
-            @updateScript@ \
-                -o @bootstrapSdkFile@ --sdk "$1" >&2
-        }
-
-        updateSDK "$sdkVersion" || if [[ $? == 2 ]]; then
-            >&2 echo "WARNING: bootstrap sdk missing, attempting to bootstrap with self"
-            updateSDK "$(jq -er .sdkVersion "$tmp"/release.json)"
-        else
-            exit 1
-        fi
-    fi
-
-    $(nix-build -A $UPDATE_NIX_ATTR_PATH.fetch-deps --no-out-link) >&2
-)
diff --git a/pkgs/development/compilers/dotnet/update.nix b/pkgs/development/compilers/dotnet/update.nix
deleted file mode 100644
index d40c18bbcf08..000000000000
--- a/pkgs/development/compilers/dotnet/update.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  fetchurl,
-  writeScript,
-  nix,
-  runtimeShell,
-  curl,
-  cacert,
-  jq,
-  yq,
-  gnupg,
-  replaceVarsWith,
-
-  releaseManifestFile,
-  releaseInfoFile,
-  bootstrapSdkFile,
-  allowPrerelease,
-}:
-
-let
-  inherit (lib.importJSON releaseManifestFile) channel tag sdkVersion;
-
-  # version including up to the sdk feature band
-  sdkVersionPrefix =
-    let
-      parts = lib.take 3 (lib.splitVersion sdkVersion);
-      patch = lib.elemAt parts 2;
-      band = lib.substring 0 (lib.stringLength patch - 2) patch;
-    in
-    lib.concatStringsSep "." (lib.replaceElemAt parts 2 band);
-
-  pkg = stdenvNoCC.mkDerivation {
-    name = "update-dotnet-vmr-env";
-
-    nativeBuildInputs = [
-      nix
-      curl
-      cacert
-      jq
-      yq
-      gnupg
-    ];
-  };
-
-  releaseKey = fetchurl {
-    url = "https://dotnet.microsoft.com/download/dotnet/release-key-2023.asc";
-    hash = "sha256-F668QB55md0GQvoG0jeA66Fb2RbrsRhFTzTbXIX3GUo=";
-  };
-
-  drv = builtins.unsafeDiscardOutputDependency pkg.drvPath;
-
-  toOutputPath =
-    path:
-    let
-      root = ../../../..;
-    in
-    lib.path.removePrefix root path;
-
-in
-replaceVarsWith {
-  src = ./update-dotnet-vmr.sh;
-
-  replacements = {
-    inherit
-      nix
-      runtimeShell
-      drv
-      sdkVersionPrefix
-      tag
-      releaseKey
-      ;
-    prereleaseExpr = lib.optionalString (!allowPrerelease) ".prerelease == false and";
-    dotnetBuildUrl =
-      "https://builds.dotnet.microsoft.com/"
-      + (
-        if lib.versionAtLeast channel "10" then "dotnet/source-build" else "source-built-artifacts/assets"
-      );
-    releaseManifestFile = toOutputPath releaseManifestFile;
-    releaseInfoFile = toOutputPath releaseInfoFile;
-    updateScript = lib.escapeShellArg (toOutputPath ./update.sh);
-    bootstrapSdkFile = lib.escapeShellArg (lib.mapNullable toOutputPath bootstrapSdkFile);
-  };
-
-  isExecutable = true;
-}
diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
deleted file mode 100755
index aff85a32ecad..000000000000
--- a/pkgs/development/compilers/dotnet/update.sh
+++ /dev/null
@@ -1,446 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl jq nix gnused nixfmt
-# shellcheck shell=bash
-
-set -Eeuo pipefail
-shopt -s inherit_errexit
-
-trap 'exit 1' ERR
-
-rids=({linux-{,musl-}{arm,arm64,x64},osx-{arm64,x64},win-{arm64,x64,x86}})
-
-release () {
-    local content="$1"
-    local version="$2"
-
-    jq -er '.releases[] | select(."release-version" == "'"$version"'")' <<< "$content"
-}
-
-release_files () {
-    local release="$1"
-    local expr="$2"
-
-    jq -er '[('"$expr"').files[] | select(.name | test("^.*.tar.gz$"))]' <<< "$release"
-}
-
-release_platform_attr () {
-    local release_files="$1"
-    local platform="$2"
-    local attr="$3"
-
-    jq -r '.[] | select((.rid == "'"$platform"'") and (.name | contains("-composite-") or contains("-pack-") | not)) | ."'"$attr"'"' <<< "$release_files"
-}
-
-platform_sources () {
-    local release_files="$1"
-
-    echo "srcs = {"
-    for rid in "${rids[@]}"; do
-        local url hash
-
-        url=$(release_platform_attr "$release_files" "$rid" url)
-        hash=$(release_platform_attr "$release_files" "$rid" hash)
-
-        [[ -z "$url" || -z "$hash" ]] && continue
-
-        hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 "$hash")
-
-        echo "      $rid = {
-        url = \"$url\";
-        hash = \"$hash\";
-      };"
-    done
-    echo "    };"
-}
-
-nuget_index="$(curl -fsSL "https://api.nuget.org/v3/index.json")"
-
-get_nuget_resource() {
-    jq -er '.resources[] | select(."@type" == "'"$1"'")."@id"' <<<"$nuget_index"
-}
-
-nuget_package_base_url="$(get_nuget_resource "PackageBaseAddress/3.0.0")"
-nuget_registration_base_url="$(get_nuget_resource "RegistrationsBaseUrl/3.6.0")"
-
-generate_package_list() {
-    local version="$1" indent="$2"
-    shift 2
-    local pkgs=( "$@" ) pkg url hash catalog_url catalog hash_algorithm
-
-    for pkg in "${pkgs[@]}"; do
-        url=${nuget_package_base_url}${pkg,,}/${version,,}/${pkg,,}.${version,,}.nupkg
-
-        if hash=$(curl -s --head "$url" -o /dev/null -w '%header{x-ms-meta-sha512}') && [[ -n "$hash" ]]; then
-            # Undocumented fast path for nuget.org
-            # https://github.com/NuGet/NuGetGallery/issues/9433#issuecomment-1472286080
-            hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 "$hash")
-        elif {
-            catalog_url=$(curl -sL --compressed "${nuget_registration_base_url}${pkg,,}/${version,,}.json" | jq -r ".catalogEntry") && [[ -n "$catalog_url" ]] &&
-            catalog=$(curl -sL "$catalog_url") && [[ -n "$catalog" ]] &&
-            hash_algorithm="$(jq -er '.packageHashAlgorithm' <<<"$catalog")"&& [[ -n "$hash_algorithm" ]] &&
-            hash=$(jq -er '.packageHash' <<<"$catalog") && [[ -n "$hash" ]]
-        }; then
-            # Documented but slower path (requires 2 requests)
-            hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo "${hash_algorithm,,}" "$hash")
-        elif hash=$(nix-prefetch-url "$url" --type sha512); then
-            # Fallback to downloading and hashing locally
-            echo "Failed to fetch hash from nuget for $url, falling back to downloading locally" >&2
-            hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 "$hash")
-        else
-            echo "Failed to fetch hash for $url" >&2
-            exit 1
-        fi
-
-        echo "$indent(fetchNupkg { pname = \"${pkg}\"; version = \"${version}\"; hash = \"${hash}\"; })"
-    done
-}
-
-versionAtLeast () {
-    local cur_version=$1 min_version=$2
-    printf "%s\0%s" "$min_version" "$cur_version" | sort -zVC
-}
-
-# These packages are implicitly references by the build process,
-# based on the specific project configurations (RIDs, used features, etc.)
-# They are always referenced with the same version as the SDK used for building.
-# Since we lock nuget dependencies, when these packages are included in the generated
-# lock files (deps.nix), every update of SDK required those lock files to be
-# updated to reflect the new versions of these packages - otherwise, the build
-# would fail due to missing dependencies.
-#
-# Moving them to a separate list stored alongside the SDK package definitions,
-# and implicitly including them along in buildDotnetModule allows us
-# to make updating .NET SDK packages a lot easier - we now just update
-# the versions of these packages in one place, and all packages that
-# use buildDotnetModule continue building with the new .NET version without changes.
-#
-# Keep in mind that there is no canonical list of these implicitly
-# referenced packages - this list was created based on looking into
-# the deps.nix files of existing packages, and which dependencies required
-# updating after a SDK version bump.
-#
-# Due to this, make sure to check if new SDK versions introduce any new packages.
-# This should not happend in minor or bugfix updates, but probably happens
-# with every new major .NET release.
-aspnetcore_packages () {
-    local version=$1
-    local pkgs=(
-        Microsoft.AspNetCore.App.Ref
-    )
-
-    if versionAtLeast "$version" 10; then
-        pkgs+=(
-            Microsoft.AspNetCore.App.Internal.Assets
-        )
-    fi
-
-    generate_package_list "$version" '    ' "${pkgs[@]}"
-}
-
-aspnetcore_target_packages () {
-    local version=$1
-    local rid=$2
-    local pkgs=(
-        "Microsoft.AspNetCore.App.Runtime.$rid"
-    )
-
-    generate_package_list "$version" '      ' "${pkgs[@]}"
-}
-
-netcore_packages () {
-    local version=$1
-    local pkgs=(
-        Microsoft.NETCore.DotNetAppHost
-        Microsoft.NETCore.App.Ref
-    )
-
-    if ! versionAtLeast "$version" 9; then
-        pkgs+=(
-            Microsoft.NETCore.DotNetHost
-            Microsoft.NETCore.DotNetHostPolicy
-            Microsoft.NETCore.DotNetHostResolver
-        )
-    fi
-
-    if versionAtLeast "$version" 7; then
-        pkgs+=(
-            Microsoft.DotNet.ILCompiler
-        )
-    fi
-
-    if versionAtLeast "$version" 8; then
-        pkgs+=(
-            Microsoft.NET.ILLink.Tasks
-        )
-    fi
-
-    generate_package_list "$version" '    ' "${pkgs[@]}"
-}
-
-netcore_host_packages () {
-    local version=$1
-    local rid=$2
-    local pkgs=(
-        "Microsoft.NETCore.App.Crossgen2.$rid"
-    )
-
-    local min_ilcompiler=
-    case "$rid" in
-        linux-musl-arm) ;;
-        linux-arm) ;;
-        win-x86) ;;
-        osx-arm64) min_ilcompiler=8 ;;
-        *) min_ilcompiler=7 ;;
-    esac
-
-    if [[ -n "$min_ilcompiler" ]] && versionAtLeast "$version" "$min_ilcompiler"; then
-        pkgs+=(
-            "runtime.$rid.Microsoft.DotNet.ILCompiler"
-        )
-    fi
-
-    generate_package_list "$version" '      ' "${pkgs[@]}"
-}
-
-netcore_target_packages () {
-    local version=$1
-    local rid=$2
-    local pkgs=(
-        "Microsoft.NETCore.App.Host.$rid"
-        "Microsoft.NETCore.App.Runtime.$rid"
-        "runtime.$rid.Microsoft.NETCore.DotNetAppHost"
-    )
-
-    if ! versionAtLeast "$version" 9; then
-        pkgs+=(
-            "runtime.$rid.Microsoft.NETCore.DotNetHost"
-            "runtime.$rid.Microsoft.NETCore.DotNetHostPolicy"
-            "runtime.$rid.Microsoft.NETCore.DotNetHostResolver"
-        )
-        case "$rid" in
-            linux-musl-arm*) ;;
-            win-arm64) ;;
-            *) pkgs+=(
-                     "Microsoft.NETCore.App.Runtime.Mono.$rid"
-                 ) ;;
-        esac
-    fi
-
-    if versionAtLeast "$version" 10; then
-        pkgs+=(
-            "Microsoft.NETCore.App.Runtime.NativeAOT.$rid"
-        )
-    fi
-
-    generate_package_list "$version" '      ' "${pkgs[@]}"
-}
-
-usage () {
-    echo "Usage: $pname [[--sdk] [-o output] sem-version] ...
-Get updated dotnet src (platform - url & sha512) expressions for specified versions
-
-Exit codes:
-  0 Success
-  1 Failure
-  2 Release not found
-
-Examples:
-  $pname 6.0.14 7.0.201    - specific x.y.z versions
-  $pname 6.0 7.0           - latest x.y versions
-" >&2
-}
-
-update() {
-    local -r sem_version=$1 sdk=$2
-    local output=$3
-
-    local patch_specified=false
-    # Check if a patch was specified as an argument.
-    # If so, generate file for the specific version.
-    # If only x.y version was provided, get the latest patch
-    # version of the given x.y version.
-    if [[ "$sem_version" =~ ^[0-9]{1,}\.[0-9]{1,}\.[0-9]{1,} ]]; then
-        patch_specified=true
-    elif [[ ! "$sem_version" =~ ^[0-9]{1,}\.[0-9]{1,}$ ]]; then
-        usage
-        return 1
-    fi
-
-    : ${output:="$(realpath "$(dirname "${BASH_SOURCE[0]}")")"/$sem_version/releases.nix}
-    echo "Generating $output"
-
-    # Make sure the x.y version is properly passed to .NET release metadata url.
-    # Then get the json file and parse it to find the latest patch release.
-    local major_minor content major_minor_patch
-    major_minor=$(sed 's/^\([0-9]*\.[0-9]*\).*$/\1/' <<< "$sem_version")
-    content=$(curl -fsSL https://dotnetcli.blob.core.windows.net/dotnet/release-metadata/"$major_minor"/releases.json)
-    if [[ -n $sdk ]]; then
-        trap '' ERR
-        major_minor_patch=$(
-            jq -er --arg version "$sem_version" '
-                .releases[] |
-                select(.sdks[].version == $version) |
-                ."release-version"' <<< "$content" || if [[ $? == 4 ]]; then exit 2; else exit 1; fi)
-        trap 'exit 1' ERR
-    else
-        major_minor_patch=$([ "$patch_specified" == true ] && echo "$sem_version" || jq -er '."latest-release"' <<< "$content")
-    fi
-    local major_minor_underscore=${major_minor/./_}
-
-    local release_content aspnetcore_version runtime_version
-    local -a sdk_versions
-
-    release_content=$(release "$content" "$major_minor_patch")
-    aspnetcore_version=$(jq -er '."aspnetcore-runtime".version' <<< "$release_content")
-    runtime_version=$(jq -er '.runtime.version' <<< "$release_content")
-
-    if [[ -n $sdk ]]; then
-        sdk_versions=("$sem_version")
-    else
-        mapfile -t sdk_versions < <(jq -er '.sdks[] | .version' <<< "$release_content" | sort -rn)
-    fi
-
-    # If patch was not specified, check if the package is already the latest version
-    # If it is, exit early
-    if [ "$patch_specified" == false ] && [ -f "$output" ]; then
-        local -a versions
-        IFS= readarray -d '' versions < <(
-            nix-instantiate --eval --json -E "{ output }: with (import output {
-                buildAspNetCore = { ... }: {};
-                buildNetSdk = { version, ... }: { inherit version; };
-                buildNetRuntime = { version, ... }: { inherit version; };
-                fetchNupkg = { ... }: {};
-            }); (x: builtins.deepSeq x x) [
-                runtime_${major_minor_underscore}.version
-                sdk_${major_minor_underscore}.version
-            ]" --argstr output "$output" | jq -e --raw-output0 .[])
-        if [[ "${versions[0]}" == "$major_minor_patch" && "${versions[1]}" == "${sdk_versions[0]}" ]]; then
-            echo "Nothing to update."
-            return
-        fi
-    fi
-
-    local aspnetcore_files runtime_files
-    aspnetcore_files="$(release_files "$release_content" .\"aspnetcore-runtime\")"
-    runtime_files="$(release_files "$release_content" .runtime)"
-
-    local channel_version support_phase
-    channel_version=$(jq -er '."channel-version"' <<< "$content")
-    support_phase=$(jq -er '."support-phase"' <<< "$content")
-
-    local aspnetcore_sources runtime_sources
-    aspnetcore_sources="$(platform_sources "$aspnetcore_files")"
-    runtime_sources="$(platform_sources "$runtime_files")"
-
-    result=$(mktemp -t dotnet-XXXXXX.nix)
-    trap "rm -f $result" TERM INT EXIT
-
-    (
-        echo "{ buildAspNetCore, buildNetRuntime, buildNetSdk, fetchNupkg }:
-
-# v$channel_version ($support_phase)
-
-let
-  commonPackages = ["
-        aspnetcore_packages "${aspnetcore_version}"
-        netcore_packages "${runtime_version}"
-        echo "  ];
-
-  hostPackages = {"
-        for rid in "${rids[@]}"; do
-            echo "    $rid = ["
-            netcore_host_packages "${runtime_version}" "$rid"
-            echo "    ];"
-        done
-        echo "  };
-
-  targetPackages = {"
-        for rid in "${rids[@]}"; do
-            echo "    $rid = ["
-            aspnetcore_target_packages "${aspnetcore_version}" "$rid"
-            netcore_target_packages "${runtime_version}" "$rid"
-            echo "    ];"
-        done
-        echo "  };
-
-in rec {
-  release_$major_minor_underscore = \"$major_minor_patch\";
-
-  aspnetcore_$major_minor_underscore = buildAspNetCore {
-    version = \"${aspnetcore_version}\";
-    $aspnetcore_sources
-  };
-
-  runtime_$major_minor_underscore = buildNetRuntime {
-    version = \"${runtime_version}\";
-    $runtime_sources
-  };"
-
-        local -A feature_bands
-        unset latest_sdk
-
-        for sdk_version in "${sdk_versions[@]}"; do
-            local sdk_base_version=${sdk_version%-*}
-            local feature_band=${sdk_base_version:0:-2}xx
-            # sometimes one release has e.g. both 8.0.202 and 8.0.203
-            [[ ! ${feature_bands[$feature_band]+true} ]] || continue
-            feature_bands[$feature_band]=$sdk_version
-            local sdk_files sdk_sources
-            sdk_files="$(release_files "$release_content" ".sdks[] | select(.version == \"$sdk_version\")")"
-            sdk_sources="$(platform_sources "$sdk_files")"
-            local sdk_attrname=sdk_${feature_band//./_}
-            [[ -v latest_sdk ]] || local latest_sdk=$sdk_attrname
-
-            echo "
-  $sdk_attrname = buildNetSdk {
-    version = \"${sdk_version}\";
-    $sdk_sources
-    inherit commonPackages hostPackages targetPackages;
-    runtime = runtime_$major_minor_underscore;
-    aspnetcore = aspnetcore_$major_minor_underscore;
-  };"
-        done
-
-        if [[ -n $sdk ]]; then
-            echo "
-  sdk = sdk_$major_minor_underscore;
-"
-        fi
-
-        echo "
-  sdk_$major_minor_underscore = $latest_sdk;
-}"
-        )> "$result"
-
-    nixfmt "$result"
-    cp "$result" "$output"
-    echo "Generated $output"
-}
-
-main () {
-    local pname sdk output
-    pname=$(basename "$0")
-
-        sdk=
-        output=
-
-        while [ $# -gt 0 ]; do
-            case $1 in
-                --sdk)
-                    shift
-                    sdk=1
-                    ;;
-                -o)
-                    shift
-                    output=$1
-                    shift
-                    ;;
-                *)
-                    update "$1" "$sdk" "$output"
-                    shift
-                    ;;
-            esac
-        done
-}
-
-main "$@"
diff --git a/pkgs/development/compilers/dotnet/vmr-compiler-opt-v8.patch b/pkgs/development/compilers/dotnet/vmr-compiler-opt-v8.patch
deleted file mode 100644
index f1d45e0a0137..000000000000
--- a/pkgs/development/compilers/dotnet/vmr-compiler-opt-v8.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-diff --git a/src/runtime/src/native/corehost/corehost.cpp b/src/runtime/src/native/corehost/corehost.cpp
-index 5edc2fbf5d5..1b3f5b1a23a 100644
---- a/src/runtime/src/native/corehost/corehost.cpp
-+++ b/src/runtime/src/native/corehost/corehost.cpp
-@@ -40,14 +40,27 @@
- #define EMBED_HASH_LO_PART_UTF8 "74e592c2fa383d4a3960714caef0c4f2"
- #define EMBED_HASH_FULL_UTF8    (EMBED_HASH_HI_PART_UTF8 EMBED_HASH_LO_PART_UTF8) // NUL terminated
- 
-+// This avoids compiler optimization which cause EMBED_HASH_HI_PART_UTF8 EMBED_HASH_LO_PART_UTF8
-+// to be placed adjacent causing them to match EMBED_HASH_FULL_UTF8 when searched for replacing.
-+// See https://github.com/dotnet/runtime/issues/109611 for more details.
-+static bool compare_memory_nooptimization(volatile const char* a, volatile const char* b, size_t length)
-+{
-+    for (size_t i = 0; i < length; i++)
-+    {
-+        if (*a++ != *b++)
-+            return false;
-+    }
-+    return true;
-+}
-+
- bool is_exe_enabled_for_execution(pal::string_t* app_dll)
- {
-     constexpr int EMBED_SZ = sizeof(EMBED_HASH_FULL_UTF8) / sizeof(EMBED_HASH_FULL_UTF8[0]);
-     constexpr int EMBED_MAX = (EMBED_SZ > 1025 ? EMBED_SZ : 1025); // 1024 DLL name length, 1 NUL
- 
-     // Contains the EMBED_HASH_FULL_UTF8 value at compile time or the managed DLL name replaced by "dotnet build".
--    // Must not be 'const' because std::string(&embed[0]) below would bind to a const string ctor plus length
--    // where length is determined at compile time (=64) instead of the actual length of the string at runtime.
-+    // Must not be 'const' because strlen below could be determined at compile time (=64) instead of the actual
-+    // length of the string at runtime.
-     static char embed[EMBED_MAX] = EMBED_HASH_FULL_UTF8;     // series of NULs followed by embed hash string
- 
-     static const char hi_part[] = EMBED_HASH_HI_PART_UTF8;
-@@ -64,10 +77,10 @@ bool is_exe_enabled_for_execution(pal::string_t* app_dll)
-     size_t hi_len = (sizeof(hi_part) / sizeof(hi_part[0])) - 1;
-     size_t lo_len = (sizeof(lo_part) / sizeof(lo_part[0])) - 1;
- 
--    std::string binding(&embed[0]);
--    if ((binding.size() >= (hi_len + lo_len)) &&
--        binding.compare(0, hi_len, &hi_part[0]) == 0 &&
--        binding.compare(hi_len, lo_len, &lo_part[0]) == 0)
-+    size_t binding_len = strlen(&embed[0]);
-+    if ((binding_len >= (hi_len + lo_len))
-+         && compare_memory_nooptimization(&embed[0], hi_part, hi_len) == 0
-+         && compare_memory_nooptimization(&embed[hi_len], lo_part, lo_len))
-     {
-         trace::error(_X("This executable is not bound to a managed DLL to execute. The binding value is: '%s'"), app_dll->c_str());
-         return false;
diff --git a/pkgs/development/compilers/dotnet/vmr-compiler-opt-v9.patch b/pkgs/development/compilers/dotnet/vmr-compiler-opt-v9.patch
deleted file mode 100644
index cffa4be25310..000000000000
--- a/pkgs/development/compilers/dotnet/vmr-compiler-opt-v9.patch
+++ /dev/null
@@ -1,220 +0,0 @@
-From 4e333377f97ab8f0f47ba7606844c34cb61d1db0 Mon Sep 17 00:00:00 2001
-From: Omair Majid <omajid@redhat.com>
-Date: Mon, 9 Dec 2024 17:44:10 -0500
-Subject: [PATCH 1/4] Avoid all compiler optimization on embedded apphost hash
-
-We assume that there is a single copy of the apphost hash in the apphost
-binary. And that it hasn't been modified by the compiler. However, the
-compiler can optimize the hash multiple ways, including re-ordering
-elements of the hash  or duplicating the contents of the hash. This can
-currently happen under certain compiler versions and optimization flags.
-
-Try and avoid that by marking the hash as a volatile string and
-implementing comparisons/copying/initialization that respects that.
-
-Fixes: #109611
----
- src/runtime/src/native/corehost/corehost.cpp | 31 ++++++++++++++++++++++++++-----
- 1 file changed, 26 insertions(+), 5 deletions(-)
-
-diff --git a/src/runtime/src/native/corehost/corehost.cpp b/src/runtime/src/native/corehost/corehost.cpp
-index 6de7acfbd08576..6d40a337d574a2 100644
---- a/src/runtime/src/native/corehost/corehost.cpp
-+++ b/src/runtime/src/native/corehost/corehost.cpp
-@@ -40,6 +40,24 @@
- #define EMBED_HASH_LO_PART_UTF8 "74e592c2fa383d4a3960714caef0c4f2"
- #define EMBED_HASH_FULL_UTF8    (EMBED_HASH_HI_PART_UTF8 EMBED_HASH_LO_PART_UTF8) // NUL terminated
- 
-+void to_non_volatile(volatile const char* cstr, char* output, size_t length)
-+{
-+    for (size_t i = 0; i < length; i++)
-+    {
-+        output[i] = cstr[i];
-+    }
-+}
-+
-+bool compare_memory_nooptimization(volatile const char* a, volatile const char* b, size_t length)
-+{
-+    for (size_t i = 0; i < length; i++)
-+    {
-+        if (*a++ != *b++)
-+            return false;
-+    }
-+    return true;
-+}
-+
- bool is_exe_enabled_for_execution(pal::string_t* app_dll)
- {
-     constexpr int EMBED_SZ = sizeof(EMBED_HASH_FULL_UTF8) / sizeof(EMBED_HASH_FULL_UTF8[0]);
-@@ -48,18 +66,21 @@ bool is_exe_enabled_for_execution(pal::string_t* app_dll)
-     // Contains the EMBED_HASH_FULL_UTF8 value at compile time or the managed DLL name replaced by "dotnet build".
-     // Must not be 'const' because std::string(&embed[0]) below would bind to a const string ctor plus length
-     // where length is determined at compile time (=64) instead of the actual length of the string at runtime.
--    static char embed[EMBED_MAX] = EMBED_HASH_FULL_UTF8;     // series of NULs followed by embed hash string
-+    volatile static char embed[EMBED_MAX] = EMBED_HASH_FULL_UTF8;     // series of NULs followed by embed hash string
- 
-     static const char hi_part[] = EMBED_HASH_HI_PART_UTF8;
-     static const char lo_part[] = EMBED_HASH_LO_PART_UTF8;
- 
--    if (!pal::clr_palstring(embed, app_dll))
-+    char working_copy_embed[EMBED_MAX];
-+    to_non_volatile(embed, working_copy_embed, EMBED_MAX);
-+
-+    if (!pal::clr_palstring(&working_copy_embed[0], app_dll))
-     {
-         trace::error(_X("The managed DLL bound to this executable could not be retrieved from the executable image."));
-         return false;
-     }
- 
--    std::string binding(&embed[0]);
-+    std::string binding(&working_copy_embed[0]);
- 
-     // Check if the path exceeds the max allowed size
-     if (binding.size() > EMBED_MAX - 1) // -1 for null terminator
-@@ -74,8 +95,8 @@ bool is_exe_enabled_for_execution(pal::string_t* app_dll)
-     size_t hi_len = (sizeof(hi_part) / sizeof(hi_part[0])) - 1;
-     size_t lo_len = (sizeof(lo_part) / sizeof(lo_part[0])) - 1;
-     if (binding.size() >= (hi_len + lo_len)
--        && binding.compare(0, hi_len, &hi_part[0]) == 0
--        && binding.compare(hi_len, lo_len, &lo_part[0]) == 0)
-+        && compare_memory_nooptimization(binding.c_str(), hi_part, hi_len)
-+        && compare_memory_nooptimization(binding.substr(hi_len).c_str(), lo_part, lo_len))
-     {
-         trace::error(_X("This executable is not bound to a managed DLL to execute. The binding value is: '%s'"), app_dll->c_str());
-         return false;
-
-From 2c67debff3f84519b7b5cba49232aaa2396a9f3e Mon Sep 17 00:00:00 2001
-From: Aaron R Robinson <arobins@microsoft.com>
-Date: Wed, 26 Mar 2025 20:40:51 -0700
-Subject: [PATCH 2/4] Apply feedback
-
----
- src/runtime/src/native/corehost/corehost.cpp | 20 ++++++--------------
- 1 file changed, 6 insertions(+), 14 deletions(-)
-
-diff --git a/src/runtime/src/native/corehost/corehost.cpp b/src/runtime/src/native/corehost/corehost.cpp
-index 6d40a337d574a2..9d2648c0ba84fa 100644
---- a/src/runtime/src/native/corehost/corehost.cpp
-+++ b/src/runtime/src/native/corehost/corehost.cpp
-@@ -40,14 +40,9 @@
- #define EMBED_HASH_LO_PART_UTF8 "74e592c2fa383d4a3960714caef0c4f2"
- #define EMBED_HASH_FULL_UTF8    (EMBED_HASH_HI_PART_UTF8 EMBED_HASH_LO_PART_UTF8) // NUL terminated
- 
--void to_non_volatile(volatile const char* cstr, char* output, size_t length)
--{
--    for (size_t i = 0; i < length; i++)
--    {
--        output[i] = cstr[i];
--    }
--}
--
-+// This is a workaround for a compiler workaround that
-+// causes issues with inserting multiple static strings.
-+// See https://github.com/dotnet/runtime/issues/109611 for more details.
- bool compare_memory_nooptimization(volatile const char* a, volatile const char* b, size_t length)
- {
-     for (size_t i = 0; i < length; i++)
-@@ -66,21 +61,18 @@ bool is_exe_enabled_for_execution(pal::string_t* app_dll)
-     // Contains the EMBED_HASH_FULL_UTF8 value at compile time or the managed DLL name replaced by "dotnet build".
-     // Must not be 'const' because std::string(&embed[0]) below would bind to a const string ctor plus length
-     // where length is determined at compile time (=64) instead of the actual length of the string at runtime.
--    volatile static char embed[EMBED_MAX] = EMBED_HASH_FULL_UTF8;     // series of NULs followed by embed hash string
-+    static char embed[EMBED_MAX] = EMBED_HASH_FULL_UTF8;     // series of NULs followed by embed hash string
- 
-     static const char hi_part[] = EMBED_HASH_HI_PART_UTF8;
-     static const char lo_part[] = EMBED_HASH_LO_PART_UTF8;
- 
--    char working_copy_embed[EMBED_MAX];
--    to_non_volatile(embed, working_copy_embed, EMBED_MAX);
--
--    if (!pal::clr_palstring(&working_copy_embed[0], app_dll))
-+    if (!pal::clr_palstring(embed, app_dll))
-     {
-         trace::error(_X("The managed DLL bound to this executable could not be retrieved from the executable image."));
-         return false;
-     }
- 
--    std::string binding(&working_copy_embed[0]);
-+    std::string binding(&embed[0]);
- 
-     // Check if the path exceeds the max allowed size
-     if (binding.size() > EMBED_MAX - 1) // -1 for null terminator
-
-From 854143d39e7725d82547032f1ab47ea5da062b9f Mon Sep 17 00:00:00 2001
-From: Aaron R Robinson <arobins@microsoft.com>
-Date: Thu, 27 Mar 2025 19:04:09 -0700
-Subject: [PATCH 3/4] Feedback
-
----
- src/runtime/src/native/corehost/corehost.cpp | 16 ++++++++--------
- 1 file changed, 8 insertions(+), 8 deletions(-)
-
-diff --git a/src/runtime/src/native/corehost/corehost.cpp b/src/runtime/src/native/corehost/corehost.cpp
-index 9d2648c0ba84fa..36902ccfa56c04 100644
---- a/src/runtime/src/native/corehost/corehost.cpp
-+++ b/src/runtime/src/native/corehost/corehost.cpp
-@@ -40,10 +40,10 @@
- #define EMBED_HASH_LO_PART_UTF8 "74e592c2fa383d4a3960714caef0c4f2"
- #define EMBED_HASH_FULL_UTF8    (EMBED_HASH_HI_PART_UTF8 EMBED_HASH_LO_PART_UTF8) // NUL terminated
- 
--// This is a workaround for a compiler workaround that
--// causes issues with inserting multiple static strings.
-+// This avoids compiler optimization which cause EMBED_HASH_HI_PART_UTF8 EMBED_HASH_LO_PART_UTF8
-+// to be placed adjacent causing them to match EMBED_HASH_FULL_UTF8 when searched for replacing.
- // See https://github.com/dotnet/runtime/issues/109611 for more details.
--bool compare_memory_nooptimization(volatile const char* a, volatile const char* b, size_t length)
-+static bool compare_memory_nooptimization(volatile const char* a, volatile const char* b, size_t length)
- {
-     for (size_t i = 0; i < length; i++)
-     {
-@@ -72,10 +72,10 @@ bool is_exe_enabled_for_execution(pal::string_t* app_dll)
-         return false;
-     }
- 
--    std::string binding(&embed[0]);
-+    size_t binding_len = strlen(&embed[0]);
- 
-     // Check if the path exceeds the max allowed size
--    if (binding.size() > EMBED_MAX - 1) // -1 for null terminator
-+    if (binding_len > EMBED_MAX - 1) // -1 for null terminator
-     {
-         trace::error(_X("The managed DLL bound to this executable is longer than the max allowed length (%d)"), EMBED_MAX - 1);
-         return false;
-@@ -86,9 +86,9 @@ bool is_exe_enabled_for_execution(pal::string_t* app_dll)
-     // So use two parts of the string that will be unaffected by the edit.
-     size_t hi_len = (sizeof(hi_part) / sizeof(hi_part[0])) - 1;
-     size_t lo_len = (sizeof(lo_part) / sizeof(lo_part[0])) - 1;
--    if (binding.size() >= (hi_len + lo_len)
--        && compare_memory_nooptimization(binding.c_str(), hi_part, hi_len)
--        && compare_memory_nooptimization(binding.substr(hi_len).c_str(), lo_part, lo_len))
-+    if (binding_len >= (hi_len + lo_len)
-+        && compare_memory_nooptimization(&embed[0], hi_part, hi_len)
-+        && compare_memory_nooptimization(&embed[hi_len], lo_part, lo_len))
-     {
-         trace::error(_X("This executable is not bound to a managed DLL to execute. The binding value is: '%s'"), app_dll->c_str());
-         return false;
-
-From 842d62e499ce6511abf948cf5da8023cc6be8212 Mon Sep 17 00:00:00 2001
-From: Aaron R Robinson <arobins@microsoft.com>
-Date: Fri, 28 Mar 2025 15:44:47 -0700
-Subject: [PATCH 4/4] Feedback
-
----
- src/runtime/src/native/corehost/corehost.cpp | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/src/runtime/src/native/corehost/corehost.cpp b/src/runtime/src/native/corehost/corehost.cpp
-index 36902ccfa56c04..54eb128cb486bb 100644
---- a/src/runtime/src/native/corehost/corehost.cpp
-+++ b/src/runtime/src/native/corehost/corehost.cpp
-@@ -59,8 +59,8 @@ bool is_exe_enabled_for_execution(pal::string_t* app_dll)
-     constexpr int EMBED_MAX = (EMBED_SZ > 1025 ? EMBED_SZ : 1025); // 1024 DLL name length, 1 NUL
- 
-     // Contains the EMBED_HASH_FULL_UTF8 value at compile time or the managed DLL name replaced by "dotnet build".
--    // Must not be 'const' because std::string(&embed[0]) below would bind to a const string ctor plus length
--    // where length is determined at compile time (=64) instead of the actual length of the string at runtime.
-+    // Must not be 'const' because strlen below could be determined at compile time (=64) instead of the actual
-+    // length of the string at runtime.
-     static char embed[EMBED_MAX] = EMBED_HASH_FULL_UTF8;     // series of NULs followed by embed hash string
- 
-     static const char hi_part[] = EMBED_HASH_HI_PART_UTF8;
diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
deleted file mode 100644
index 44e6aff2f3c8..000000000000
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ /dev/null
@@ -1,551 +0,0 @@
-{
-  llvmPackages_20,
-  lib,
-  fetchurl,
-  fetchpatch,
-  dotnetCorePackages,
-  jq,
-  curl,
-  git,
-  cmake,
-  pkg-config,
-  zlib,
-  icu,
-  lttng-ust_2_12,
-  krb5,
-  glibcLocales,
-  ensureNewerSourcesForZipFilesHook,
-  darwin,
-  xcbuild,
-  swiftPackages,
-  openssl,
-  getconf,
-  python3,
-  xmlstarlet,
-  nodejs,
-  cpio,
-  ninja,
-  callPackage,
-  unzip,
-  yq,
-  installShellFiles,
-
-  baseName ? "dotnet",
-  bootstrapSdk,
-  releaseManifestFile,
-  tarballHash,
-  hasRuntime,
-}:
-
-let
-  llvmPackages = llvmPackages_20;
-
-  stdenv = llvmPackages.stdenv;
-
-  inherit (stdenv)
-    isLinux
-    isDarwin
-    buildPlatform
-    targetPlatform
-    ;
-  inherit (swiftPackages) swift;
-
-  releaseManifest = lib.importJSON releaseManifestFile;
-  inherit (releaseManifest) sourceRepository tag;
-  release = releaseManifest.${if hasRuntime then "release" else "sdkVersion"};
-
-  buildRid = dotnetCorePackages.systemToDotnetRid buildPlatform.system;
-  targetRid = dotnetCorePackages.systemToDotnetRid targetPlatform.system;
-  targetArch = lib.elemAt (lib.splitString "-" targetRid) 1;
-
-  sigtool = callPackage ./sigtool.nix { };
-
-  _icu = if isDarwin then darwin.ICU else icu;
-
-  version = release;
-in
-stdenv.mkDerivation {
-  pname = "${baseName}-vmr";
-  inherit version;
-
-  # TODO: fix this in the binary sdk packages
-  preHook = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    addToSearchPath DYLD_LIBRARY_PATH "${_icu}/lib"
-    export DYLD_LIBRARY_PATH
-  '';
-
-  src = fetchurl {
-    url = "${sourceRepository}/archive/refs/tags/${tag}.tar.gz";
-    hash = tarballHash;
-  };
-
-  nativeBuildInputs = [
-    ensureNewerSourcesForZipFilesHook
-    jq
-    curl.bin
-    git
-    cmake
-    pkg-config
-    python3
-    xmlstarlet
-    unzip
-    yq
-    installShellFiles
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "9") [
-    nodejs
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "10") [
-    cpio
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "11") [
-    ninja
-  ]
-  ++ lib.optionals isDarwin [
-    getconf
-  ];
-
-  buildInputs = [
-    # this gets copied into the tree, but we still need the sandbox profile
-    bootstrapSdk
-    # the propagated build inputs in llvm.dev break swift compilation
-    llvmPackages.llvm.out
-    zlib
-    _icu
-    openssl
-  ]
-  ++ lib.optionals isLinux [
-    krb5
-    lttng-ust_2_12
-  ]
-  ++ lib.optionals isDarwin [
-    xcbuild
-    swift
-    krb5
-    sigtool
-  ];
-
-  # This is required to fix the error:
-  # > CSSM_ModuleLoad(): One or more parameters passed to a function were not valid.
-  # The error occurs during
-  # AppleCryptoNative_X509ImportCollection -> ReadX509 -> SecItemImport
-  # while importing trustedroots/codesignctl.pem. This happens during any dotnet
-  # restore operation.
-  # Enabling com.apple.system.opendirectoryd.membership causes swiftc to use
-  # /var/folders for its default cache path, so the swiftc -module-cache-path
-  # patch below is required.
-  sandboxProfile = ''
-    (allow file-read* (subpath "/private/var/db/mds/system"))
-    (allow mach-lookup (global-name "com.apple.SecurityServer")
-                       (global-name "com.apple.system.opendirectoryd.membership"))
-  '';
-
-  patches =
-    lib.optionals (lib.versionAtLeast version "9" && lib.versionOlder version "10") [
-      ./UpdateNuGetConfigPackageSourcesMappings-don-t-add-em.patch
-      ./vmr-compiler-opt-v9.patch
-    ]
-    ++ lib.optionals (lib.versionOlder version "9") [
-      ./fix-aspnetcore-portable-build.patch
-      ./vmr-compiler-opt-v8.patch
-    ]
-    ++ lib.optionals (lib.versionAtLeast version "11") (
-      [
-        ./fix-skiperroronprebuilts.patch
-      ]
-      ++ lib.optional isDarwin ./fix-cmake-darwin.patch
-    );
-
-  postPatch = ''
-    # set the sdk version in global.json to match the bootstrap sdk
-    sdk_version=$(HOME=$(mktemp -d) ${bootstrapSdk}/bin/dotnet --version)
-    jq '(.tools.dotnet=$dotnet)' global.json --arg dotnet "$sdk_version" > global.json~
-    mv global.json{~,}
-
-    patchShebangs $(find -name \*.sh -type f -executable)
-
-    # I'm not sure why this is required, but these files seem to use the wrong
-    # property name.
-    # TODO: not needed in 9.0?
-    [[ ! -f src/xliff-tasks/eng/Versions.props ]] || \
-      sed -i 's:\bVersionBase\b:VersionPrefix:g' \
-        src/xliff-tasks/eng/Versions.props
-
-    # at least in 9.0 preview 1, this package depends on a specific beta build
-    # of System.CommandLine
-    xmlstarlet ed \
-      --inplace \
-      -s //Project -t elem -n PropertyGroup \
-      -s \$prev -t elem -n NoWarn -v '$(NoWarn);NU1603' \
-      src/nuget-client/src/NuGet.Core/NuGet.CommandLine.XPlat/NuGet.CommandLine.XPlat.csproj
-
-    # AD0001 crashes intermittently in source-build-reference-packages with
-    # CSC : error AD0001: Analyzer 'Microsoft.NetCore.CSharp.Analyzers.Runtime.CSharpDetectPreviewFeatureAnalyzer' threw an exception of type 'System.NullReferenceException' with message 'Object reference not set to an instance of an object.'.
-    # possibly related to https://github.com/dotnet/runtime/issues/90356
-    xmlstarlet ed \
-      --inplace \
-      -s //Project -t elem -n PropertyGroup \
-      -s \$prev -t elem -n NoWarn -v '$(NoWarn);AD0001' \
-      src/source-build-reference-packages/src/referencePackages/Directory.Build.props
-
-  ''
-  + lib.optionalString (lib.versionOlder version "10") ''
-    # https://github.com/microsoft/ApplicationInsights-dotnet/issues/2848
-    xmlstarlet ed \
-      --inplace \
-      -u //_:Project/_:PropertyGroup/_:BuildNumber -v 0 \
-      src/source-build-externals/src/application-insights/.props/_GlobalStaticVersion.props
-  ''
-  + lib.optionalString hasRuntime ''
-
-    # this fixes compile errors with clang 15 (e.g. darwin)
-    substituteInPlace \
-      src/runtime/src/native/libs/CMakeLists.txt \
-      --replace-fail 'add_compile_options(-Weverything)' 'add_compile_options(-Wall)'
-  ''
-  + lib.optionalString (lib.versionAtLeast version "9" && hasRuntime) (
-    ''
-      # repro.csproj fails to restore due to missing freebsd packages
-      xmlstarlet ed \
-        --inplace \
-        -s //Project -t elem -n PropertyGroup \
-        -s \$prev -t elem -n RuntimeIdentifiers -v ${targetRid} \
-        src/runtime/src/coreclr/tools/aot/ILCompiler/repro/repro.csproj
-
-      # https://github.com/dotnet/runtime/pull/98559#issuecomment-1965338627
-      xmlstarlet ed \
-        --inplace \
-        -s //Project -t elem -n PropertyGroup \
-        -s \$prev -t elem -n NoWarn -v '$(NoWarn);CS9216' \
-        src/runtime/Directory.Build.props
-
-      # https://github.com/dotnet/source-build/issues/3131#issuecomment-2030215805
-      substituteInPlace \
-        src/aspnetcore/eng/Dependencies.props \
-        --replace-fail \
-        "'\$(DotNetBuildSourceOnly)' == 'true'" \
-        "'\$(DotNetBuildSourceOnly)' == 'true' and \$(PortableBuild) == 'false'"
-
-      # https://github.com/dotnet/source-build/issues/4325
-      xmlstarlet ed \
-        --inplace \
-        -r '//Target[@Name="UnpackTarballs"]/Move' -v Copy \
-        eng/init-source-only.proj
-
-      # error: _FORTIFY_SOURCE requires compiling with optimization (-O) [-Werror,-W#warnings]
-      substituteInPlace \
-        src/runtime/src/coreclr/ilasm/CMakeLists.txt \
-        --replace-fail 'set_source_files_properties( prebuilt/asmparse.cpp PROPERTIES COMPILE_FLAGS "-O0" )' ""
-    ''
-    + lib.optionalString (lib.versionOlder version "10") ''
-
-      # https://github.com/dotnet/source-build/issues/4444
-      xmlstarlet ed \
-        --inplace \
-        -s '//Project/Target/MSBuild[@Targets="Restore"]' \
-        -t attr -n Properties -v "NUGET_PACKAGES='\$(CurrentRepoSourceBuildPackageCache)'" \
-        src/aspnetcore/eng/Tools.props
-      # patch packages installed from npm cache
-      xmlstarlet ed \
-        --inplace \
-        -s //Project -t elem -n Import \
-        -i \$prev -t attr -n Project -v "${./patch-npm-packages.proj}" \
-        src/aspnetcore/eng/DotNetBuild.props
-    ''
-  )
-  + lib.optionalString (isLinux && hasRuntime) (
-    ''
-      substituteInPlace \
-        src/runtime/src/native/libs/System.Security.Cryptography.Native/opensslshim.c \
-        --replace-fail '"libssl.so"' '"${openssl.out}/lib/libssl.so"'
-
-      substituteInPlace \
-        src/runtime/src/native/libs/System.Net.Security.Native/pal_gssapi.c \
-        --replace-fail '"libgssapi_krb5.so.2"' '"${lib.getLib krb5}/lib/libgssapi_krb5.so.2"'
-
-      substituteInPlace \
-        src/runtime/src/native/libs/System.Globalization.Native/pal_icushim.c \
-        --replace-fail '"libicui18n.so"' '"${icu}/lib/libicui18n.so"' \
-        --replace-fail '"libicuuc.so"' '"${icu}/lib/libicuuc.so"'
-    ''
-    + lib.optionalString (lib.versionAtLeast version "9") ''
-      substituteInPlace \
-        src/runtime/src/native/libs/System.Globalization.Native/pal_icushim.c \
-        --replace-fail '#define VERSIONED_LIB_NAME_LEN 64' '#define VERSIONED_LIB_NAME_LEN 256'
-    ''
-    + lib.optionalString (lib.versionOlder version "9") ''
-      substituteInPlace \
-        src/runtime/src/native/libs/System.Globalization.Native/pal_icushim.c \
-        --replace-warn 'libicuucName[64]' 'libicuucName[256]' \
-        --replace-warn 'libicui18nName[64]' 'libicui18nName[256]'
-    ''
-  )
-  + lib.optionalString (isDarwin && hasRuntime) (
-    ''
-      substituteInPlace \
-        src/runtime/src/native/libs/System.Globalization.Native/CMakeLists.txt \
-        --replace-fail '/usr/lib/libicucore.dylib' '${darwin.ICU}/lib/libicucore.dylib'
-
-      substituteInPlace \
-        src/runtime/src/installer/managed/Microsoft.NET.HostModel/HostModelUtils.cs \
-    ''
-    + lib.optionalString (lib.versionOlder version "10") "  src/sdk/src/Tasks/Microsoft.NET.Build.Tasks/targets/Microsoft.NET.Sdk.targets \\\n"
-    + ''
-        --replace-fail '/usr/bin/codesign' '${sigtool}/bin/codesign'
-
-      # fix: strip: error: unknown argument '-n'
-      substituteInPlace \
-        src/runtime/eng/native/functions.cmake \
-        --replace-fail ' -no_code_signature_warning' ""
-
-      # [...]/installer.singlerid.targets(434,5): error MSB3073: The command "pkgbuild [...]" exited with code 127
-      xmlstarlet ed \
-        --inplace \
-        -s //Project -t elem -n PropertyGroup \
-        -s \$prev -t elem -n SkipInstallerBuild -v true \
-        src/runtime/Directory.Build.props
-    ''
-    + lib.optionalString (lib.versionAtLeast version "10" && hasRuntime) ''
-      xmlstarlet ed \
-        --inplace \
-        -s //Project -t elem -n PropertyGroup \
-        -s \$prev -t elem -n SkipInstallerBuild -v true \
-        src/aspnetcore/Directory.Build.props
-    ''
-    + ''
-      # stop passing -sdk without a path
-      # stop using xcrun
-      # add -module-cache-path to fix swift errors, see sandboxProfile
-      # <unknown>:0: error: unable to open output file '/var/folders/[...]/C/clang/ModuleCache/[...]/SwiftShims-[...].pcm': 'Operation not permitted'
-      # <unknown>:0: error: could not build Objective-C module 'SwiftShims'
-      substituteInPlace \
-        src/runtime/src/native/libs/System.Security.Cryptography.Native.Apple/CMakeLists.txt \
-        --replace-fail ' -sdk ''${CMAKE_OSX_SYSROOT}' "" \
-        --replace-fail 'xcrun swiftc' 'swiftc -module-cache-path "$ENV{HOME}/.cache/module-cache"'
-
-      # fix: strip: error: unknown argument '-n'
-      substituteInPlace \
-        src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.targets \
-    ''
-    + lib.optionalString (
-      lib.versionAtLeast version "9" && hasRuntime
-    ) "  src/runtime/src/native/managed/native-library.targets \\\n"
-    + ''
-        --replace-fail ' -no_code_signature_warning' ""
-
-      # ld: library not found for -ld_classic
-      substituteInPlace \
-        src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.Unix.targets \
-    ''
-    + lib.optionalString (
-      lib.versionOlder version "10" && hasRuntime
-    ) "  src/runtime/src/coreclr/tools/aot/ILCompiler/ILCompiler.csproj \\\n"
-    + "  --replace-fail 'Include=\"-ld_classic\"' \"\"\n"
-    + lib.optionalString (lib.versionOlder version "9" && hasRuntime) ''
-      # [...]/build.proj(123,5): error : Did not find PDBs for the following SDK files:
-      # [...]/build.proj(123,5): error : sdk/8.0.102/System.Resources.Extensions.dll
-      # [...]/build.proj(123,5): error : sdk/8.0.102/System.CodeDom.dll
-      # [...]/build.proj(123,5): error : sdk/8.0.102/FSharp/System.Resources.Extensions.dll
-      # [...]/build.proj(123,5): error : sdk/8.0.102/FSharp/System.CodeDom.dll
-      substituteInPlace \
-        build.proj \
-        --replace-fail 'FailOnMissingPDBs="true"' 'FailOnMissingPDBs="false"'
-
-      substituteInPlace \
-        src/runtime/src/mono/CMakeLists.txt \
-        --replace-fail '/usr/lib/libicucore.dylib' '${darwin.ICU}/lib/libicucore.dylib'
-    ''
-  );
-
-  prepFlags = [
-    "--no-artifacts"
-    "--no-prebuilts"
-    "--with-packages"
-    bootstrapSdk.artifacts
-  ]
-  # https://github.com/dotnet/source-build/issues/5286#issuecomment-3097872768
-  ++ lib.optional (lib.versionAtLeast version "10") "-p:SkipArcadeSdkImport=true";
-
-  configurePhase =
-    let
-      prepScript = if (lib.versionAtLeast version "9") then "./prep-source-build.sh" else "./prep.sh";
-    in
-    ''
-      runHook preConfigure
-
-      # The build process tries to overwrite some things in the sdk (e.g.
-      # SourceBuild.MSBuildSdkResolver.dll), so it needs to be mutable.
-      cp -Tr ${bootstrapSdk}/share/dotnet .dotnet
-      chmod -R +w .dotnet
-
-      export HOME=$(mktemp -d)
-    ''
-    + lib.optionalString (lib.versionAtLeast version "10") ''
-      dotnet nuget add source "${bootstrapSdk.artifacts}"
-    ''
-    + ''
-      ${prepScript} $prepFlags
-    ''
-    + lib.optionalString (!hasRuntime) ''
-      mkdir .shared-components
-      cp -r "${bootstrapSdk.artifacts}"/* .shared-components/
-      chmod +w -R .shared-components/
-      # zip dependencies unzipped in bootstrap installPhase, so they can be found
-      find .shared-components/assets . -name \*.tar -exec gzip -f --fast {} \;
-      buildFlags+=\ --with-shared-components\ "$PWD"/.shared-components
-    ''
-    + ''
-
-      runHook postConfigure
-    '';
-
-  postConfigure = lib.optionalString (lib.versionAtLeast version "9" && hasRuntime) ''
-    # see patch-npm-packages.proj
-    typeset -f isScript patchShebangs > src/aspnetcore/patch-shebangs.sh
-  '';
-
-  dontConfigureNuget = true; # NUGET_PACKAGES breaks the build
-  dontUseCmakeConfigure = true;
-
-  # https://github.com/NixOS/nixpkgs/issues/38991
-  # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
-  LOCALE_ARCHIVE = lib.optionalString (
-    isLinux && glibcLocales != null
-  ) "${glibcLocales}/lib/locale/locale-archive";
-
-  # clang: error: argument unused during compilation: '-Wa,--compress-debug-sections' [-Werror,-Wunused-command-line-argument]
-  # caused by separateDebugInfo
-  NIX_CFLAGS_COMPILE = "-Wno-unused-command-line-argument";
-
-  buildFlags = [
-    "--with-packages"
-    bootstrapSdk.artifacts
-    "--clean-while-building"
-    "--release-manifest"
-    releaseManifestFile
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "9") [
-    "--source-build"
-  ]
-  ++ [
-    "--"
-    "-p:PortableBuild=true"
-  ]
-  ++ lib.optional (targetRid != buildRid) "-p:TargetRid=${targetRid}"
-  # https://github.com/dotnet/source-build/issues/5521
-  ++ lib.optionals (version == "11.0.0-preview.2") [
-    "--branding"
-    "repodefault "
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    # on darwin, in a sandbox, this causes:
-    # CSSM_ModuleLoad(): One or more parameters passed to a function were not valid.
-    export DOTNET_GENERATE_ASPNET_CERTIFICATE=0
-
-    # CLR_CC/CXX need to be set to stop the build system from using clang-11,
-    # which is unwrapped
-    # dotnet needs to be in PATH to fix:
-    # src/sdk/eng/restore-toolset.sh: line 114: /nix/store/[...]-dotnet-sdk-9.0.100-preview.2.24157.14//.version: Read-only file system
-    version= \
-    CLR_CC=$(command -v clang) \
-    CLR_CXX=$(command -v clang++) \
-    PATH=$PWD/.dotnet:$PATH \
-      ./build.sh $buildFlags
-
-    runHook postBuild
-  '';
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  installPhase =
-    let
-      assets = if (lib.versionAtLeast version "9") then "assets" else targetArch;
-      # 10.0.0-preview.6 ends up creating duplicate files in .nupkgs, for example in
-      # Microsoft.Internal.Runtime.AspNetCore.Transport.10.0.0-preview.6.25358.103.nupkg
-      #
-      # lib/net10.0//System.Diagnostics.EventLog.pdb
-      # lib/net10.0/System.Diagnostics.EventLog.pdb
-      unzipFlags = "-q" + lib.optionalString (lib.versionAtLeast version "10") "o" + "d";
-    in
-    ''
-      runHook preInstall
-
-      mkdir -p "$out"/lib
-
-      pushd "artifacts/${assets}/Release"
-      find . -name \*.tar.gz | while read archive; do
-        target=$out/lib/$(basename "$archive" .tar.gz)
-        # dotnet 9 currently has two copies of the sdk tarball
-        [[ ! -e "$target" ]] || continue
-        mkdir "$target"
-        tar -C "$target" -xzf "$PWD/$archive"
-      done
-      popd
-
-    ''
-    # unzip tarballs so we don't break dependency detection
-    + lib.optionalString (lib.versionAtLeast version "10") ''
-      find "$out"/lib/Private.SourceBuilt.Artifacts.*.${targetRid}/assets . -name \*.gz -exec gunzip {} \;
-    ''
-    + ''
-      local -r unpacked="$PWD/.unpacked"
-      for nupkg in $out/lib/Private.SourceBuilt.Artifacts.*.${targetRid}/{,SourceBuildReferencePackages/}*.nupkg; do
-          rm -rf "$unpacked"
-          unzip ${unzipFlags} "$unpacked" "$nupkg"
-          chmod -R +rw "$unpacked"
-          rm "$nupkg"
-          mv "$unpacked" "$nupkg"
-          # TODO: should we fix executable flags here? see dotnetInstallHook
-      done
-
-      installManPage src/sdk/documentation/manpages/sdk/*
-
-      runHook postInstall
-    '';
-
-  ${if stdenv.isDarwin && lib.versionAtLeast version "10" then "postInstall" else null} = ''
-    mkdir -p "$out"/nix-support
-    echo ${sigtool} > "$out"/nix-support/manual-sdk-deps
-  '';
-
-  # stripping dlls results in:
-  # Failed to load System.Private.CoreLib.dll (error code 0x8007000B)
-  # stripped crossgen2 results in:
-  # Failure processing application bundle; possible file corruption.
-  # this needs to be a bash array
-  preFixup = ''
-    stripExclude=(\*.dll crossgen2)
-  '';
-
-  separateDebugInfo = true;
-
-  passthru = {
-    inherit releaseManifest buildRid targetRid;
-    icu = _icu;
-    # ilcompiler is currently broken: https://github.com/dotnet/source-build/issues/1215
-    hasILCompiler = lib.versionAtLeast version "9";
-  };
-
-  meta = {
-    description = "Core functionality needed to create .NET Core projects, that is shared between Visual Studio and CLI";
-    homepage = "https://dotnet.github.io/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ corngood ];
-    mainProgram = "dotnet";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "x86_64-darwin"
-      "aarch64-darwin"
-    ];
-    # build deadlocks intermittently on rosetta
-    # https://github.com/dotnet/runtime/issues/111628
-    broken = stdenv.hostPlatform.system == "x86_64-darwin";
-  };
-}
