From: "Aridor2006" <Aridor2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Tue, 25 Nov 2025 00:04:39 +0000
Message-ID: <464575.c3573217910@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-3573217910
X-GitHub-Login: Aridor2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: What seems to fix it for me everywhere is having a global.json present like this: `{"sdk":{"version":"8.0.416","rollForward":"latestFeature"}}`

Having the same problem with both dotnet test and dotnet run. Dotnet build works. Before I had only sdk_8_0 and sdk_9_0 and I was able to build and run both net8.0 and net9.0 projects. Adding sdk_10_0 breaks both net8.0 and net9.0 projects, while 10 still works. It seems like the runtime is following the symlink to the 10 installation instead of using the combined one.

I have it configured like this in home manager. Interestingly on x64 linux I can get dotnet test to work by setting the following env variables:

- MSBUILDALWAYSOVERWRITEREADONLYFILES=1
- MSBUILDTERMINALLOGGER=false

However that doesn't work on aarch64 Darwin.

```
  packages.dotnetSdks = pkgs.buildEnv {
    name = "dotnetSdks";
    paths = [
      (with pkgs.dotnetCorePackages;
        combinePackages [
          sdk_8_0
          sdk_9_0
          sdk_10_0
        ])
    ];
  };

```


Dotnet Info:

```
NET SDK:
 Version:           10.0.100
 Commit:            b0f34d51fc
 Workload version:  10.0.100-manifests.4eab3e0f
 MSBuild version:   18.0.2+b0f34d51f

Runtime Environment:
 OS Name:     Mac OS X
 OS Version:  26.1
 OS Platform: Darwin
 RID:         osx-arm64
 Base Path:   /nix/store/yh9k2dkcl4w85mw7fahzq5mjvk0w7kx4-dotnet-sdk-10.0.100/share/dotnet/sdk/10.0.100/

.NET workloads installed:
There are no installed workloads to display.
Configured to use workload sets when installing new manifests.
No workload sets are installed. Run "dotnet workload restore" to install a workload set.

Host:
  Version:      10.0.0
  Architecture: arm64
  Commit:       b0f34d51fc

.NET SDKs installed:
  8.0.416 [/nix/store/l4h8j4fqwrkv9hzp3l70pcsc95bl7jaj-dotnet-combined/share/dotnet/sdk]
  9.0.307 [/nix/store/l4h8j4fqwrkv9hzp3l70pcsc95bl7jaj-dotnet-combined/share/dotnet/sdk]
  10.0.100 [/nix/store/l4h8j4fqwrkv9hzp3l70pcsc95bl7jaj-dotnet-combined/share/dotnet/sdk]

.NET runtimes installed:
  Microsoft.AspNetCore.App 8.0.22 [/nix/store/l4h8j4fqwrkv9hzp3l70pcsc95bl7jaj-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.AspNetCore.App 9.0.11 [/nix/store/l4h8j4fqwrkv9hzp3l70pcsc95bl7jaj-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.AspNetCore.App 10.0.0 [/nix/store/l4h8j4fqwrkv9hzp3l70pcsc95bl7jaj-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.NETCore.App 8.0.22 [/nix/store/l4h8j4fqwrkv9hzp3l70pcsc95bl7jaj-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]
  Microsoft.NETCore.App 9.0.11 [/nix/store/l4h8j4fqwrkv9hzp3l70pcsc95bl7jaj-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]
  Microsoft.NETCore.App 10.0.0 [/nix/store/l4h8j4fqwrkv9hzp3l70pcsc95bl7jaj-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]

Other architectures found:
  None

Environment variables:
  Not set

global.json file:
  Not found

Learn more:
  https://aka.ms/dotnet/info

Download .NET:
  https://aka.ms/dotnet/download
```
