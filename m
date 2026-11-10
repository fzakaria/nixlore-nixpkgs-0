From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] dotnetCorePackages.fetchNupkg: add warning for sdk packages
Date: Tue, 10 Nov 2026 21:38:53 +0000
Message-ID: <586420.patch.0ac22351ec1e@nixpkgs.nixlore.dev>
In-Reply-To: <586420@nixpkgs.nixlore.dev>
References: <586420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586420/commits/0ac22351ec1efc4020e26fe7fa4f2b7c1dde2409
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/dotnet.section.md    | 39 ++++++++
 doc/redirects.json                            |  3 +
 doc/release-notes/rl-2611.section.md          |  4 +
 .../dotnet/fetch-nupkg/default.nix            |  3 +-
 .../dotnet/fetch-nupkg/overrides.nix          | 16 ++++
 pkgs/by-name/il/ilspycmd/package.nix          | 95 ++++++++++---------
 pkgs/development/compilers/dotnet/default.nix |  2 +-
 7 files changed, 116 insertions(+), 46 deletions(-)

diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
index 4919d23a9ad6..abd08b98b95c 100644
--- a/doc/languages-frameworks/dotnet.section.md
+++ b/doc/languages-frameworks/dotnet.section.md
@@ -301,3 +301,42 @@ If you ever need to update the dependencies of a package, you instead do
 * `nix-build -A package.fetch-deps` to generate the update script for `package`
 * Run `./result` to regenerate the lockfile to the path passed for `nugetDeps` (keep in mind if it can't be resolved to a local path, the script will write to `$1` or a temporary path instead)
 * Finally, ensure the correct file was written and the derivation can be built.
+
+## Dependencies on SDK packages {#dependencies-on-sdk-packages}
+
+If `deps.json` contains `Microsoft.{NETCore,AspNetCore,WindowsDesktop}.App.Ref`, a warning will be produced in evaluation.
+This is to prevent references to version-dependent packages that should be referenced from an SDK.
+Using the SDK package allows the runtime to be upgraded without breaking the dependent package.
+
+Sometimes packages from multiple SDKs are needed to build a dependent package.
+This can be accomplished without requiring both SDKs as build inputs, by doing something like:
+
+```nix
+buildDotnetModule {
+  dotnet-sdk =
+    with dotnetCorePackages;
+    sdk_10_0
+    // {
+      inherit
+        (combinePackages [
+          sdk_10_0
+          sdk_8_0
+        ])
+        packages
+        targetPackages
+        ;
+    };
+}
+```
+
+This will create a new SDK based on 10.0, with packages from both 10.0 and 8.0.
+
+If you need to disable the warning, you can do:
+
+```nix
+buildDotnetModule.override ({
+  addNuGetDeps = dotnetCorePackages.addNuGetDeps.override {
+    fetchNupkg = dotnetCorePackages.fetchNupkg.override { allowSdkPackages = true; };
+  };
+})
+```
diff --git a/doc/redirects.json b/doc/redirects.json
index 379d31cef17a..8e64823eb2a3 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -108,6 +108,9 @@
   "cuda-writing-tests": [
     "index.html#cuda-writing-tests"
   ],
+  "dependencies-on-sdk-packages": [
+    "index.html#dependencies-on-sdk-packages"
+  ],
   "dev-environments": [
     "index.html#dev-environments"
   ],
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 0fcee2392c7d..8e76b628f2be 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -451,6 +451,10 @@
 
 - `chicken` and `eggDerivation` now produce multi-output derivations for storing runtime artifacts separate from build-time artifacts.
 
+- `fetchNupkgs` will now show a warning during evaluation when fetching a package that should be referenced from a dotnet-sdk in nixpkgs.
+
+  See [dotnet docs](#dependencies-on-sdk-packages) for details.
+
 ## Other Notable Changes {#sec-nixpkgs-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/build-support/dotnet/fetch-nupkg/default.nix b/pkgs/build-support/dotnet/fetch-nupkg/default.nix
index 1cfe67e31cea..f0e53ccc751e 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/default.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/default.nix
@@ -7,7 +7,8 @@
   patchNupkgs,
   nugetPackageHook,
   callPackage,
-  overrides ? callPackage ./overrides.nix { },
+  allowSdkPackages ? false,
+  overrides ? callPackage ./overrides.nix { inherit allowSdkPackages; },
 }:
 lib.makeOverridable (
   {
diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
index 391fbd2379a0..91b78b9f0e6d 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
@@ -13,6 +13,7 @@
   libxrandr,
   stdenv,
   writeText,
+  allowSdkPackages ? false,
 }:
 {
   # e.g.
@@ -105,3 +106,18 @@
       }
     );
 }
+// lib.optionalAttrs (!allowSdkPackages) (
+  let
+    banned =
+      package:
+      # some packages still use e.g. Microsoft.AspNetCore.App.Ref 6.0.36
+      if (lib.versionAtLeast package.version "8") then
+        lib.warn "${package} is not allowed without 'allowSdkPackages'" package
+      else
+        package;
+  in
+  lib.genAttrs' [ "NETCore" "AspNetCore" "WindowsDesktop" ] (runtime: {
+    name = "Microsoft.${runtime}.App.Ref";
+    value = banned;
+  })
+)
diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
index 1bbf1742bad8..7dbaba58dae6 100644
--- a/pkgs/by-name/il/ilspycmd/package.nix
+++ b/pkgs/by-name/il/ilspycmd/package.nix
@@ -8,54 +8,61 @@
   darwin,
   glibcLocales,
 }:
-buildDotnetModule (finalAttrs: {
-  pname = "ilspycmd";
-  version = "9.1";
+buildDotnetModule.override
+  {
+    addNuGetDeps = dotnetCorePackages.addNuGetDeps.override {
+      # ICSharpCode.Decompiler.csproj has a pinned reference to Microsoft.NETCore.App.Ref 8.0.0
+      fetchNupkg = dotnetCorePackages.fetchNupkg.override { allowSdkPackages = true; };
+    };
+  }
+  (finalAttrs: {
+    pname = "ilspycmd";
+    version = "9.1";
 
-  src = fetchFromGitHub {
-    owner = "icsharpcode";
-    repo = "ILSpy";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-YkZEStCI6Omu8HgClm5qHnXxm5pKJVILtbydY8vAFic=";
-  };
+    src = fetchFromGitHub {
+      owner = "icsharpcode";
+      repo = "ILSpy";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-YkZEStCI6Omu8HgClm5qHnXxm5pKJVILtbydY8vAFic=";
+    };
 
-  nativeBuildInputs = [
-    powershell
-  ]
-  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
-    darwin.autoSignDarwinBinariesHook
-  ];
+    nativeBuildInputs = [
+      powershell
+    ]
+    ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+      darwin.autoSignDarwinBinariesHook
+    ];
 
-  # https://github.com/NixOS/nixpkgs/issues/38991
-  # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
-  env.LOCALE_ARCHIVE = lib.optionalString stdenvNoCC.hostPlatform.isLinux "${glibcLocales}/lib/locale/locale-archive";
+    # https://github.com/NixOS/nixpkgs/issues/38991
+    # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
+    env.LOCALE_ARCHIVE = lib.optionalString stdenvNoCC.hostPlatform.isLinux "${glibcLocales}/lib/locale/locale-archive";
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+    dotnet-sdk = dotnetCorePackages.sdk_8_0;
 
-  projectFile = "ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj";
-  nugetDeps = ./deps.json;
+    projectFile = "ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj";
+    nugetDeps = ./deps.json;
 
-  # see: https://github.com/tunnelvisionlabs/ReferenceAssemblyAnnotator/issues/94
-  linkNugetPackages = true;
+    # see: https://github.com/tunnelvisionlabs/ReferenceAssemblyAnnotator/issues/94
+    linkNugetPackages = true;
 
-  meta = {
-    description = "Tool for decompiling .NET assemblies and generating portable PDBs";
-    mainProgram = "ilspycmd";
-    homepage = "https://github.com/icsharpcode/ILSpy";
-    changelog = "https://github.com/icsharpcode/ILSpy/releases/tag/${finalAttrs.src.tag}";
-    license = with lib.licenses; [
-      mit
-      # third party dependencies
-      mspl
-      asl20
-    ];
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-      binaryBytecode
-    ];
-    maintainers = with lib.maintainers; [
-      emilytrau
-      tbaldwin
-    ];
-  };
-})
+    meta = {
+      description = "Tool for decompiling .NET assemblies and generating portable PDBs";
+      mainProgram = "ilspycmd";
+      homepage = "https://github.com/icsharpcode/ILSpy";
+      changelog = "https://github.com/icsharpcode/ILSpy/releases/tag/${finalAttrs.src.tag}";
+      license = with lib.licenses; [
+        mit
+        # third party dependencies
+        mspl
+        asl20
+      ];
+      sourceProvenance = with lib.sourceTypes; [
+        fromSource
+        binaryBytecode
+      ];
+      maintainers = with lib.maintainers; [
+        emilytrau
+        tbaldwin
+      ];
+    };
+  })
diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index ddce73e4becc..06a4a5c1125f 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -30,7 +30,7 @@ makeScopeWithSplicing' {
         in
         version:
         import version {
-          inherit fetchNupkg;
+          fetchNupkg = fetchNupkg.override { allowSdkPackages = true; };
           buildAspNetCore = attrs: buildDotnet (attrs // { type = "aspnetcore"; });
           buildNetRuntime = attrs: buildDotnet (attrs // { type = "runtime"; });
           buildNetSdk = attrs: buildDotnet (attrs // { type = "sdk"; });
