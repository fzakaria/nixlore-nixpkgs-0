From: "themakunga" <themakunga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin build failure: dotnet-sdk
Date: Fri, 10 Oct 2025 03:10:54 +0000
Message-ID: <450126.c3388121735@nixpkgs.nixlore.dev>
In-Reply-To: <450126@nixpkgs.nixlore.dev>
References: <450126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450126#issuecomment-3388121735
X-GitHub-Login: themakunga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

having the same issue since yesterday 

```
[1/12/26 built, 0.0 MiB DL] building dotnet-stage0-vmr-8.0.20 (buildPhase):       SOURCE_BUILT_SDK_DIR_ARCADE=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/prereqs
[1/12/26 built, 0.0 MiB DL] building dotnet-stage0-vmr-8.0.20 (buildPhase):       SOURCE_BUILT_SDK_DIR_ARCADE_SHARED_FX_SDK=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.SharedFramework.Sdk/

error: builder for '/nix/store/n6azv6a3ih408illpw6b04vw792ha6k7-dotnet-stage0-vmr-8.0.20.drv' failed with exit code 1;
       last 25 log lines:
       >     /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:     References which depend on "NuGet.Packaging, Version=6.8.1.32767, Culture=neutral, PublicKeyToken=31bf3856ad364e35" []. [/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:         /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/package-cache/nuget.projectmodel/6.8.1-rc.32767/lib/netstandard2.0/NuGet.ProjectModel.dll [/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:           Project file item includes which caused reference "/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/package-cache/nuget.projectmodel/6.8.1-rc.32767/lib/netstandard2.0/NuGet.ProjectModel.dll". [/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:             /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/package-cache/nuget.projectmodel/6.8.1-rc.32767/lib/netstandard2.0/NuGet.ProjectModel.dll [/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/coreclr/runtime.proj(94,5): error MSB3073: The command ""/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/coreclr/build-runtime.sh" -arm64 -release -ci -portablebuild=false -keepnativesymbols -os osx -outputrid osx-arm64" exited with code 2.
       >         3 Warning(s)
       >         1 Error(s)
       >
       >     Time Elapsed 00:04:46.04
       >     Build failed with exit code 1. Check errors above.
       >   /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/SourceBuild/SourceBuildArcadeBuild.targets(207,5): error MSB3073: The command "./build.sh  --arch arm64 --configuration Release --allconfigurations --verbosity minimal --nodereuse false --warnAsError false --outputrid osx-arm64 /p:PackageOS=osx /p:ToolsOS=osx /p:AdditionalRuntimeIdentifierParent=osx /p:ArcadeBuildFromSource=true /p:OfficialBuildId=20250819.14 /p:ContinuousIntegrationBuild=true /p:ArcadeInnerBuildFromSource=true /p:DotNetBuildFromSource=true /p:RepoRoot=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/ /p:ArtifactsDir=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/ /bl:/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/sourcebuild.binlog /p:ContinuousIntegrationBuild=true /p:SourceBuildOutputDir=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/ /p:SourceBuiltBlobFeedDir= /p:DotNetBuildOffline=true /p:DotNetPackageVersionPropsPath=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/artifacts/obj/arm64/Release/PackageVersions.runtime.props /p:FullAssemblySigningSupported=false" exited with code 1. [/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj]
       >   ##vso[task.logissue type=error;sourcepath=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/SourceBuild/SourceBuildArcadeBuild.targets;linenumber=207;columnnumber=5;code=MSB3073;]The command "./build.sh  --arch arm64 --configuration Release --allconfigurations --verbosity minimal --nodereuse false --warnAsError false --outputrid osx-arm64 /p:PackageOS=osx /p:ToolsOS=osx /p:AdditionalRuntimeIdentifierParent=osx /p:ArcadeBuildFromSource=true /p:OfficialBuildId=20250819.14 /p:ContinuousIntegrationBuild=true /p:ArcadeInnerBuildFromSource=true /p:DotNetBuildFromSource=true /p:RepoRoot=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/ /p:ArtifactsDir=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/ /bl:/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/sourcebuild.binlog /p:ContinuousIntegrationBuild=true /p:SourceBuildOutputDir=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/ /p:SourceBuiltBlobFeedDir= /p:DotNetBuildOffline=true /p:DotNetPackageVersionPropsPath=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/artifacts/obj/arm64/Release/PackageVersions.runtime.props /p:FullAssemblySigningSupported=false" exited with code 1.
       >
       >   Build FAILED.
       >
       >   /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/SourceBuild/SourceBuildArcadeBuild.targets(207,5): error MSB3073: The command "./build.sh  --arch arm64 --configuration Release --allconfigurations --verbosity minimal --nodereuse false --warnAsError false --outputrid osx-arm64 /p:PackageOS=osx /p:ToolsOS=osx /p:AdditionalRuntimeIdentifierParent=osx /p:ArcadeBuildFromSource=true /p:OfficialBuildId=20250819.14 /p:ContinuousIntegrationBuild=true /p:ArcadeInnerBuildFromSource=true /p:DotNetBuildFromSource=true /p:RepoRoot=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/ /p:ArtifactsDir=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/ /bl:/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/sourcebuild.binlog /p:ContinuousIntegrationBuild=true /p:SourceBuildOutputDir=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/src/runtime/artifacts/source-build/ /p:SourceBuiltBlobFeedDir= /p:DotNetBuildOffline=true /p:DotNetPackageVersionPropsPath=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/artifacts/obj/arm64/Release/PackageVersions.runtime.props /p:FullAssemblySigningSupported=false" exited with code 1. [/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj]
       >       0 Warning(s)
       >       1 Error(s)
       >
       >   Time Elapsed 00:05:04.22
       >   Build failed with exit code 1. Check errors above.
       >
       >   'runtime' failed during build.
       >   See '/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-3/dotnet-8.0.120/artifacts/logs/runtime.log' for more information.
       >   'dotnet' failed during build.
       For full logs, run:
         nix log /nix/store/n6azv6a3ih408illpw6b04vw792ha6k7-dotnet-stage0-vmr-8.0.20.drv
error: 1 dependencies of derivation '/nix/store/wbz26csnznajy7ya9c2fvfa1f8y27ry0-dotnet-stage0-sdk-8.0.120.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8m19pbcgnzz0k8n43mzsrma3hmbf2ivc-dotnet-vmr-8.0.20.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9njminha65i8xl655960gfqi7vbjk8k7-dotnet-aspnetcore-runtime-8.0.20.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bdscip7xqihb040wvkcn4r3qvxm8gjzv-dotnet-runtime-8.0.20.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d8c4gnc0n7ah1pilvbjw3kzyd9vr2zkr-dotnet-aspnetcore-runtime-wrapped-8.0.20.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2rjivn1laibxpldzfw6ac4icxidmgpaf-dotnet-sdk-8.0.414.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iydp6lz208bj3m6bjmqc11a1c95pk0c4-dotnet-sdk-wrapped-8.0.414.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wn2s4cr6znyj164vkg48fdpmm41y4nls-pre-commit-4.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rcizhxwx08x05mxsjra9hs0bq1si8ais-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6xr4w2k1sphmbbndmrsrvcwyg8l2ay4k-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xq1hjzz55h978bx0d8bj5s0bhyfijk2m-darwin-system-25.11.c48e963.drv' failed to build
❯ 
❯ 
❯ 
```
