From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dotnetCorePackages.dotnet_10.vmr (10.0.6)
Date: Tue, 21 Apr 2026 21:40:59 +0000
Message-ID: <512202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512202
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. `nix build nixpkgs#dotnetCorePackages.dotnet_10.vmr` on x86_64-linux
 (found via `jetbrains.clion`)

Last successful build on this job was 10.0.5.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.dotnetCorePackages.dotnet_10.vmr.x86_64-linux

### Relevant log output

```console
Build FAILED.
  
  /build/dotnet-10.0.106/src/runtime/artifacts/.packages/microsoft.dotnet.build.tasks.targetframework/10.0.0-beta.26176.101/build/Microsoft.DotNet.Build.Tasks.TargetFramework.targets(56,5): error MSB4018: The "ChooseBestP2PTargetFrameworkTask" task failed unexpectedly. [/build/dotnet-10.0.106/src/runtime/src/libraries/System.ServiceModel.Syndication/src/System.ServiceModel.Syndication.csproj::TargetFramework=netstandard2.0]
  /build/dotnet-10.0.106/src/runtime/artifacts/.packages/microsoft.dotnet.build.tasks.targetframework/10.0.0-beta.26176.101/build/Microsoft.DotNet.Build.Tasks.TargetFramework.targets(56,5): error MSB4018: Newtonsoft.Json.JsonReaderException: Unexpected end of content while loading JObject. Path 'runtimes['freebsd.12-x64'].#import', line 1699, position 5. [/build/dotnet-10.0.106/src/runtime/src/libraries/System.ServiceModel.Syndication/src/System.ServiceModel.Syndication.csproj::TargetFramework=netstandard2.0]
  /build/dotnet-10.0.106/src/runtime/artifacts/.packages/microsoft.dotnet.build.tasks.targetframework/10.0.0-beta.26176.101/build/Microsoft.DotNet.Build.Tasks.TargetFramework.targets(56,5): error MSB4018:    at Newtonsoft.Json.Linq.JContainer.ReadTokenFrom(JsonReader reader, JsonLoadSettings options) [/build/dotnet-10.0.106/src/runtime/src/libraries/System.ServiceModel.Syndication/src/System.ServiceModel.Syndication.csproj::TargetFramework=netstandard2.0]
  /build/dotnet-10.0.106/src/runtime/artifacts/.packages/microsoft.dotnet.build.tasks.targetframework/10.0.0-beta.26176.101/build/Microsoft.DotNet.Build.Tasks.TargetFramework.targets(56,5): error MSB4018:    at Newtonsoft.Json.Linq.JObject.Load(JsonReader reader, JsonLoadSettings settings) [/build/dotnet-10.0.106/src/runtime/src/libraries/System.ServiceModel.Syndication/src/System.ServiceModel.Syndication.csproj::TargetFramework=netstandard2.0]
  /build/dotnet-10.0.106/src/runtime/artifacts/.packages/microsoft.dotnet.build.tasks.targetframework/10.0.0-beta.26176.101/build/Microsoft.DotNet.Build.Tasks.TargetFramework.targets(56,5): error MSB4018:    at Newtonsoft.Json.Linq.JToken.ReadFrom(JsonReader reader, JsonLoadSettings settings) [/build/dotnet-10.0.106/src/runtime/src/libraries/System.ServiceModel.Syndication/src/System.ServiceModel.Syndication.csproj::TargetFramework=netstandard2.0]
  /build/dotnet-10.0.106/src/runtime/artifacts/.packages/microsoft.dotnet.build.tasks.targetframework/10.0.0-beta.26176.101/build/Microsoft.DotNet.Build.Tasks.TargetFramework.targets(56,5): error MSB4018:    at Newtonsoft.Json.Linq.JToken.Load(JsonReader reader, JsonLoadSettings settings) [/build/dotnet-10.0.106/src/runtime/src/libraries/System.ServiceModel.Syndication/src/System.ServiceModel.Syndication.csproj::TargetFramework=netstandard2.0]
  /build/dotnet-10.0.106/src/runtime/artifacts/.packages/microsoft.dotnet.build.tasks.targetframework/10.0.0-beta.26176.101/build/Microsoft.DotNet.Build.Tasks.TargetFramework.targets(56,5): error MSB4018:    at NuGet.RuntimeModel.JsonRuntimeFormat.ReadRuntimeGraph(TextReader textReader) [/build/dotnet-10.0.106/src/runtime/src/libraries/System.ServiceModel.Syndication/src/System.ServiceModel.Syndication.csproj::TargetFramework=netstandard2.0]
  /build/dotnet-10.0.106/src/runtime/artifacts/.packages/microsoft.dotnet.build.tasks.targetframework/10.0.0-beta.26176.101/build/Microsoft.DotNet.Build.Tasks.TargetFramework.targets(56,5): error MSB4018:    at NuGet.RuntimeModel.JsonRuntimeFormat.ReadRuntimeGraph(Stream stream) [/build/dotnet-10.0.106/src/runtime/src/libraries/System.ServiceModel.Syndication/src/System.ServiceModel.Syndication.csproj::TargetFramework=netstandard2.0]
  /build/dotnet-10.0.106/src/runtime/artifacts/.packages/microsoft.dotnet.build.tasks.targetframework/10.0.0-beta.26176.101/build/Microsoft.DotNet.Build.Tasks.TargetFramework.targets(56,5): error MSB4018:    at NuGet.RuntimeModel.JsonRuntimeFormat.ReadRuntimeGraph(String filePath) [/build/dotnet-10.0.106/src/runtime/src/libraries/System.ServiceModel.Syndication/src/System.ServiceModel.Syndication.csproj::TargetFramework=netstandard2.0]
  /build/dotnet-10.0.106/src/runtime/artifacts/.packages/microsoft.dotnet.build.tasks.targetframework/10.0.0-beta.26176.101/build/Microsoft.DotNet.Build.Tasks.TargetFramework.targets(56,5): error MSB4018:    at Microsoft.DotNet.Build.Tasks.TargetFramework.TargetFrameworkResolver..ctor(String runtimeGraph) in /_/src/arcade/src/Microsoft.DotNet.Build.Tasks.TargetFramework/src/TargetFrameworkResolver.cs:line 25 [/build/dotnet-10.0.106/src/runtime/src/libraries/System.ServiceModel.Syndication/src/System.ServiceModel.Syndication.csproj::TargetFramework=netstandard2.0]
  /build/dotnet-10.0.106/src/runtime/artifacts/.packages/microsoft.dotnet.build.tasks.targetframework/10.0.0-beta.26176.101/build/Microsoft.DotNet.Build.Tasks.TargetFramework.targets(56,5): error MSB4018:    at Microsoft.DotNet.Build.Tasks.TargetFramework.TargetFrameworkResolver.CreateOrGet(String runtimeGraph) in /_/src/arcade/src/Microsoft.DotNet.Build.Tasks.TargetFramework/src/TargetFrameworkResolver.cs:line 45 [/build/dotnet-10.0.106/src/runtime/src/libraries/System.ServiceModel.Syndication/src/System.ServiceModel.Syndication.csproj::TargetFramework=netstandard2.0]
  /build/dotnet-10.0.106/src/runtime/artifacts/.packages/microsoft.dotnet.build.tasks.targetframework/10.0.0-beta.26176.101/build/Microsoft.DotNet.Build.Tasks.TargetFramework.targets(56,5): error MSB4018:    at Microsoft.DotNet.Build.Tasks.TargetFramework.ChooseBestP2PTargetFrameworkTask.Execute() in /_/src/arcade/src/Microsoft.DotNet.Build.Tasks.TargetFramework/src/ChooseBestP2PTargetFrameworkTask.cs:line 62 [/build/dotnet-10.0.106/src/runtime/src/libraries/System.ServiceModel.Syndication/src/System.ServiceModel.Syndication.csproj::TargetFramework=netstandard2.0]
  /build/dotnet-10.0.106/src/runtime/artifacts/.packages/microsoft.dotnet.build.tasks.targetframework/10.0.0-beta.26176.101/build/Microsoft.DotNet.Build.Tasks.TargetFramework.targets(56,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/build/dotnet-10.0.106/src/runtime/src/libraries/System.ServiceModel.Syndication/src/System.ServiceModel.Syndication.csproj::TargetFramework=netstandard2.0]
      0 Warning(s)
      1 Error(s)
  
  Time Elapsed 00:09:12.02
  Build failed with exit code 1. Check errors above.
  
  'runtime' failed during build.
  See '/build/dotnet-10.0.106/artifacts/log/Release/runtime/runtime.log' for more information.

Build FAILED.

/build/dotnet-10.0.106/repo-projects/Directory.Build.targets(609,5): error MSB3073: The command "/build/dotnet-10.0.106/src/runtime/build.sh --restore --build --pack --publish  --sourceBuild --fromVMR --configuration Release --verbosity minimal /p:TargetRid=linux-x64 /p:OfficialBuildId=20260326.101 /p:DotNetPackageVersionPropsPath=/build/dotnet-10.0.106/artifacts/obj/PackageVersions/PackageVersions.runtime.props /p:SourceBuiltAssetsDir=/build/dotnet-10.0.106/artifacts/assets/Release/ /p:SourceBuiltAssetManifestsDir=/build/dotnet-10.0.106/artifacts/obj/manifests/Release/runtime/ /p:RepositoryName=runtime /p:RepositoryUrl=https://github.com/dotnet/dotnet /p:PreviouslySourceBuiltNupkgCacheDir="/nix/store/1wqrb522nc4jp03m5xbcxyrkpgx9fizm-dotnet-stage0-sdk-10.0.106-artifacts/" /p:ReferencePackageNupkgCacheDir="/build/dotnet-10.0.106/prereqs/packages/reference/" /p:TrackPrebuiltUsageReportDir="/build/dotnet-10.0.106/artifacts/log/Release/runtime/" /p:SourceBuiltShippingPackagesDir=/build/dotnet-10.0.106/artifacts/packages/Release/Shipping/runtime/ /p:SourceBuiltNonShippingPackagesDir=/build/dotnet-10.0.106/artifacts/packages/Release/NonShipping/runtime/ /p:SourceBuiltPdbArtifactsDir=/build/dotnet-10.0.106/artifacts/SymStore/Release/runtime/ /p:SourceBuiltArtifactsBasePath=/build/dotnet-10.0.106/ /p:UsingToolMicrosoftNetCompilers=false /p:PortableBuild=true /p:PortableTargetRid=linux-x64 /p:DotNetFinalVersionKind=release /p:RepoOriginalSourceRevisionId=7706f546bac1a99b3d891afe3591dc88c67f0cc4  -bl --arch x64 --os linux --bootstrap /p:DotNetBuildAllRuntimePacks=true > /build/dotnet-10.0.106/artifacts/log/Release/runtime/runtime.log 2>&1" exited with code 1. [/build/dotnet-10.0.106/repo-projects/runtime.proj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:17:06.04
Build failed with exit code 1. Check errors above.
```

### Additional context

Similar exception but no resolution https://github.com/dotnet/source-build/issues/5385

The build failed locally twice then succeeded, seems it is a flaky build. Is quite a big build too for desktop users. 

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.19.12, NixOS, 26.05 (Yarara), 26.05pre982522.b12141ef619e`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.6`
- channels(root): `"nixos, nixos-unstable"`
- nixpkgs: `/nix/store/ra5wflp52gyliw9ir91nvrp1pv5xqgpg-nixos/nixos`

### Notify maintainers


@corngood

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512202
