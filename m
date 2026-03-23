From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Mon, 23 Mar 2026 19:01:48 +0000
Message-ID: <498033.c4113009374@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-4113009374
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 @JamieMagee should it be working with the `dotnetCorePackages.sdk_10_0-bin` or only with `dotnetCorePackages.sdk_10_0`? 
 
For  `-bin` sdk workloads are visible in the `dotnet workload list`, but then fail to compile a demo app with `no workload installed` (or similar error) 

Edit: running this on `aarch64-darwin` 

```bash
> dotnet build -c Debug -f net9.0-ios 
  Determining projects to restore...
/nix/store/fb978fbhg5k3hwnyxl7g341qriq1v288-dotnet-sdk-9.0.312/share/dotnet/sdk/9.0.312/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.ImportWorkloads.targets(38,5): error NETSDK1147: To build this project, the following workloads must be installed: maui-android [/Users/a/app_repo/Mobile.App.csproj::TargetFramework=net9.0-android]
/nix/store/fb978fbhg5k3hwnyxl7g341qriq1v288-dotnet-sdk-9.0.312/share/dotnet/sdk/9.0.312/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.ImportWorkloads.targets(38,5): error NETSDK1147: To install these workloads, run the following command: dotnet workload restore [/Users/a/app_repo/Mobile.App.csproj::TargetFramework=net9.0-android]
> dotnet workload list                

Installed Workload Id      Manifest Version       Installation Source
---------------------------------------------------------------------
android                    35.0.105/9.0.100       SDK 9.0.300        
ios                        26.2.9000/9.0.100      SDK 9.0.300        
maccatalyst                26.2.9000/9.0.100      SDK 9.0.300        
macos                      26.2.9000/9.0.100      SDK 9.0.300        
maui                       9.0.120/9.0.100        SDK 9.0.300        
maui-android               9.0.120/9.0.100        SDK 9.0.300        
maui-ios                   9.0.120/9.0.100        SDK 9.0.300        
maui-maccatalyst           9.0.120/9.0.100        SDK 9.0.300        
maui-mobile                9.0.120/9.0.100        SDK 9.0.300        

Use `dotnet workload search` to find additional workloads to install.

> dotnet --info        
.NET SDK:
 Version:           9.0.312
 Commit:            c45411d3fd
 Workload version:  9.0.300-manifests.93c62a5d
 MSBuild version:   17.14.43+2a0eb78b3

Runtime Environment:
 OS Name:     Mac OS X
 OS Version:  26.2
 OS Platform: Darwin
 RID:         osx-arm64
 Base Path:   /nix/store/fb978fbhg5k3hwnyxl7g341qriq1v288-dotnet-sdk-9.0.312/share/dotnet/sdk/9.0.312/

.NET workloads installed:
 [macos]
   Installation Source: SDK 9.0.300
   Manifest Version:    26.2.9000/9.0.100
   Manifest Path:       /nix/store/z16n8s7fpfc9j5m0c2kydskrh6jiybck-dotnet-sdk-with-workloads-9.0.312/share/dotnet/sdk-manifests/9.0.100/microsoft.net.sdk.macos/26.2.9000/WorkloadManifest.json
   Install Type:        FileBased

 [maui-maccatalyst]
   Installation Source: SDK 9.0.300
   Manifest Version:    9.0.120/9.0.100
   Manifest Path:       /nix/store/z16n8s7fpfc9j5m0c2kydskrh6jiybck-dotnet-sdk-with-workloads-9.0.312/share/dotnet/sdk-manifests/9.0.100/microsoft.net.sdk.maui/9.0.120/WorkloadManifest.json
   Install Type:        FileBased

 [maui-ios]
   Installation Source: SDK 9.0.300
   Manifest Version:    9.0.120/9.0.100
   Manifest Path:       /nix/store/z16n8s7fpfc9j5m0c2kydskrh6jiybck-dotnet-sdk-with-workloads-9.0.312/share/dotnet/sdk-manifests/9.0.100/microsoft.net.sdk.maui/9.0.120/WorkloadManifest.json
   Install Type:        FileBased

 [maui-android]
   Installation Source: SDK 9.0.300
   Manifest Version:    9.0.120/9.0.100
   Manifest Path:       /nix/store/z16n8s7fpfc9j5m0c2kydskrh6jiybck-dotnet-sdk-with-workloads-9.0.312/share/dotnet/sdk-manifests/9.0.100/microsoft.net.sdk.maui/9.0.120/WorkloadManifest.json
   Install Type:        FileBased

 [ios]
   Installation Source: SDK 9.0.300
   Manifest Version:    26.2.9000/9.0.100
   Manifest Path:       /nix/store/z16n8s7fpfc9j5m0c2kydskrh6jiybck-dotnet-sdk-with-workloads-9.0.312/share/dotnet/sdk-manifests/9.0.100/microsoft.net.sdk.ios/26.2.9000/WorkloadManifest.json
   Install Type:        FileBased

 [maui-mobile]
   Installation Source: SDK 9.0.300
   Manifest Version:    9.0.120/9.0.100
   Manifest Path:       /nix/store/z16n8s7fpfc9j5m0c2kydskrh6jiybck-dotnet-sdk-with-workloads-9.0.312/share/dotnet/sdk-manifests/9.0.100/microsoft.net.sdk.maui/9.0.120/WorkloadManifest.json
   Install Type:        FileBased

 [maccatalyst]
   Installation Source: SDK 9.0.300
   Manifest Version:    26.2.9000/9.0.100
   Manifest Path:       /nix/store/z16n8s7fpfc9j5m0c2kydskrh6jiybck-dotnet-sdk-with-workloads-9.0.312/share/dotnet/sdk-manifests/9.0.100/microsoft.net.sdk.maccatalyst/26.2.9000/WorkloadManifest.json
   Install Type:        FileBased

 [maui]
   Installation Source: SDK 9.0.300
   Manifest Version:    9.0.120/9.0.100
   Manifest Path:       /nix/store/z16n8s7fpfc9j5m0c2kydskrh6jiybck-dotnet-sdk-with-workloads-9.0.312/share/dotnet/sdk-manifests/9.0.100/microsoft.net.sdk.maui/9.0.120/WorkloadManifest.json
   Install Type:        FileBased

 [android]
   Installation Source: SDK 9.0.300
   Manifest Version:    35.0.105/9.0.100
   Manifest Path:       /nix/store/z16n8s7fpfc9j5m0c2kydskrh6jiybck-dotnet-sdk-with-workloads-9.0.312/share/dotnet/sdk-manifests/9.0.100/microsoft.net.sdk.android/35.0.105/WorkloadManifest.json
   Install Type:        FileBased

Configured to use loose manifests when installing new manifests.

Host:
  Version:      9.0.14
  Architecture: arm64
  Commit:       19c07820cb

.NET SDKs installed:
  9.0.312 [/nix/store/z16n8s7fpfc9j5m0c2kydskrh6jiybck-dotnet-sdk-with-workloads-9.0.312/share/dotnet/sdk]

.NET runtimes installed:
  Microsoft.AspNetCore.App 9.0.14 [/nix/store/z16n8s7fpfc9j5m0c2kydskrh6jiybck-dotnet-sdk-with-workloads-9.0.312/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.NETCore.App 9.0.14 [/nix/store/z16n8s7fpfc9j5m0c2kydskrh6jiybck-dotnet-sdk-with-workloads-9.0.312/share/dotnet/shared/Microsoft.NETCore.App]

Other architectures found:
  None

Environment variables:
  DOTNET_ROOT       [/nix/store/f27i8zs2c1z5nd6brhd2fw8mixlzs1qy-dotnet-sdk-wrapped-9.0.312]

global.json file:
  /Users/a/app_repo/global.json

Learn more:
  https://aka.ms/dotnet/info

Download .NET:

```

EDIT_2: same with the source built sdk
