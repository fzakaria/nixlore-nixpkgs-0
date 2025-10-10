From: "themakunga" <themakunga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pre-commit: fail to build dotnet
Date: Fri, 10 Oct 2025 04:45:35 +0000
Message-ID: <450554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450554
X-GitHub-Login: themakunga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

since last update pre-commit build, fails using dotnet-sdk and dotnet-runtime 

see log to more info, 


same thing happens in this other package https://github.com/NixOS/nixpkgs/issues/450138

### Steps to reproduce

sudo darwin-rebuild build --flake .#outer-heaven

### Expected behaviour

a correct run of darwin-build

### Screenshots

_No response_

### Relevant log output

```console
[1/0/14 built] building dotnet-stage0-vmr-8.0.20 (buildPhase):       SOURCE_BUILT_SDK_DIR_ARCADE=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/^[[C

error: builder for '/nix/store/n6azv6a3ih408illpw6b04vw792ha6k7-dotnet-stage0-vmr-8.0.20.drv' failed with exit code 1;
       last 25 log lines:
       >     /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:     References which depend on "NuGet.Packaging, Version=6.8.1.32767, Culture=neutral, PublicKeyToken=31bf3856ad364e35" []. [/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:         /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/package-cache/nuget.projectmodel/6.8.1-rc.32767/lib/netstandard2.0/NuGet.ProjectModel.dll [/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:           Project file item includes which caused reference "/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/package-cache/nuget.projectmodel/6.8.1-rc.32767/lib/netstandard2.0/NuGet.ProjectModel.dll". [/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:             /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/package-cache/nuget.projectmodel/6.8.1-rc.32767/lib/netstandard2.0/NuGet.ProjectModel.dll [/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/coreclr/runtime.proj(94,5): error MSB3073: The command ""/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/coreclr/build-runtime.sh" -arm64 -release -ci -portablebuild=false -keepnativesymbols -os osx -outputrid osx-arm64" exited with code 2.
       >         3 Warning(s)
       >         1 Error(s)
       >
       >     Time Elapsed 00:03:38.92
       >     Build failed with exit code 1. Check errors above.
       >   /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/SourceBuild/SourceBuildArcadeBuild.targets(207,5): error MSB3073: The command "./build.sh  --arch arm64 --configuration Release --allconfigurations --verbosity minimal --nodereuse false --warnAsError false --outputrid osx-arm64 /p:PackageOS=osx /p:ToolsOS=osx /p:AdditionalRuntimeIdentifierParent=osx /p:ArcadeBuildFromSource=true /p:OfficialBuildId=20250819.14 /p:ContinuousIntegrationBuild=true /p:ArcadeInnerBuildFromSource=true /p:DotNetBuildFromSource=true /p:RepoRoot=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/ /p:ArtifactsDir=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/ /bl:/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/sourcebuild.binlog /p:ContinuousIntegrationBuild=true /p:SourceBuildOutputDir=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/ /p:SourceBuiltBlobFeedDir= /p:DotNetBuildOffline=true /p:DotNetPackageVersionPropsPath=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/artifacts/obj/arm64/Release/PackageVersions.runtime.props /p:FullAssemblySigningSupported=false" exited with code 1. [/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj]
       >   ##vso[task.logissue type=error;sourcepath=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/SourceBuild/SourceBuildArcadeBuild.targets;linenumber=207;columnnumber=5;code=MSB3073;]The command "./build.sh  --arch arm64 --configuration Release --allconfigurations --verbosity minimal --nodereuse false --warnAsError false --outputrid osx-arm64 /p:PackageOS=osx /p:ToolsOS=osx /p:AdditionalRuntimeIdentifierParent=osx /p:ArcadeBuildFromSource=true /p:OfficialBuildId=20250819.14 /p:ContinuousIntegrationBuild=true /p:ArcadeInnerBuildFromSource=true /p:DotNetBuildFromSource=true /p:RepoRoot=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/ /p:ArtifactsDir=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/ /bl:/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/sourcebuild.binlog /p:ContinuousIntegrationBuild=true /p:SourceBuildOutputDir=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/ /p:SourceBuiltBlobFeedDir= /p:DotNetBuildOffline=true /p:DotNetPackageVersionPropsPath=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/artifacts/obj/arm64/Release/PackageVersions.runtime.props /p:FullAssemblySigningSupported=false" exited with code 1.
       >
       >   Build FAILED.
       >
       >   /private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/SourceBuild/SourceBuildArcadeBuild.targets(207,5): error MSB3073: The command "./build.sh  --arch arm64 --configuration Release --allconfigurations --verbosity minimal --nodereuse false --warnAsError false --outputrid osx-arm64 /p:PackageOS=osx /p:ToolsOS=osx /p:AdditionalRuntimeIdentifierParent=osx /p:ArcadeBuildFromSource=true /p:OfficialBuildId=20250819.14 /p:ContinuousIntegrationBuild=true /p:ArcadeInnerBuildFromSource=true /p:DotNetBuildFromSource=true /p:RepoRoot=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/ /p:ArtifactsDir=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/ /bl:/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/sourcebuild.binlog /p:ContinuousIntegrationBuild=true /p:SourceBuildOutputDir=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/src/runtime/artifacts/source-build/ /p:SourceBuiltBlobFeedDir= /p:DotNetBuildOffline=true /p:DotNetPackageVersionPropsPath=/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/artifacts/obj/arm64/Release/PackageVersions.runtime.props /p:FullAssemblySigningSupported=false" exited with code 1. [/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj]
       >       0 Warning(s)
       >       1 Error(s)
       >
       >   Time Elapsed 00:03:53.56
       >   Build failed with exit code 1. Check errors above.
       >
       >   'runtime' failed during build.
       >   See '/private/tmp/nix-build-dotnet-stage0-vmr-8.0.20.drv-9/dotnet-8.0.120/artifacts/logs/runtime.log' for more information.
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
error: 1 dependencies of derivation '/nix/store/4jda3zxq9n8ivbpn07fb7q611hw7prni-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cgrviikc3msf2zdwd6dmaajivwql53rg-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/43qb1fjsdi433y4fnyj4hjkzgp082j3y-darwin-system-25.11.c48e963.drv' failed to build
❯ 
❯ 
❯ sudo darwin-rebuild build --flake .#outer-heaven
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/pljmavxvxg0j1bl5719gh5n0l33d34n8-source`



### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450554
