From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Mon, 24 Nov 2025 17:21:08 +0000
Message-ID: <464575.c3571905333@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-3571905333
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh sure - openldap has no place there. I removed it from my config, but I still get the problem.

To reproduce, open a terminal with SDK10 and run:

```bash
dotnet new console -n Test
cd Test

dotnet run # this works

sed -i 's/net10.0/net9.0/g' Test.csproj # replace TargetFramework attribute
rm -rf bin obj
dotnet run
```

gives me:

```
You must install or update .NET to run this application.

App: /home/gaj/test/Test/bin/Debug/net9.0/Test
Architecture: x64
Framework: 'Microsoft.NETCore.App', version '9.0.0' (x64)
.NET location: /nix/store/9pa71r5z5sw8z63x1ci4s08b9bj22cz5-dotnet-sdk-10.0.100/share/dotnet

The following frameworks were found:
  10.0.0 at [/nix/store/9pa71r5z5sw8z63x1ci4s08b9bj22cz5-dotnet-sdk-10.0.100/share/dotnet/shared/Microsoft.NETCore.App]

Learn more:
https://aka.ms/dotnet/app-launch-failed

To install missing framework, download:
https://aka.ms/dotnet-core-applaunch?framework=Microsoft.NETCore.App&framework_version=9.0.0&arch=x64&rid=linux-x64&os=nixos.25.11
```

If I open a dev shell with my pre-dotnet10 combined packages then dotnet 9 as well as dotnet 8 projects both run.

```nix
with pkgs.dotnetCorePackages;
    combinePackages [
      runtime_6_0-bin
      runtime_7_0-bin
      runtime_8_0-bin
      runtime_9_0-bin
      aspnetcore_6_0-bin
      aspnetcore_7_0-bin
      aspnetcore_8_0-bin
      aspnetcore_9_0-bin
      sdk_9_0-bin
  ]
```

dotnet --info in my dotnet9 shell:

```
.NET SDK:
 Version:           9.0.307
 Commit:            3bc3012cf9
 Workload version:  9.0.300-manifests.7913fe7a
 MSBuild version:   17.14.28+09c1be848

Runtime Environment:
 OS Name:     nixos
 OS Version:  25.11
 OS Platform: Linux
 RID:         linux-x64
 Base Path:   /nix/store/0rikqcq1a8icaivbsqbgfl0d8sypvc2q-dotnet-sdk-9.0.307/share/dotnet/sdk/9.0.307/

.NET workloads installed:
There are no installed workloads to display.
Configured to use loose manifests when installing new manifests.

Host:
  Version:      9.0.11
  Architecture: x64
  Commit:       fa7cdded37

.NET SDKs installed:
  9.0.307 [/nix/store/06l7idpgs2z417m93zx57bgin9rk4ydh-dotnet-combined/share/dotnet/sdk]

.NET runtimes installed:
  Microsoft.AspNetCore.App 6.0.36 [/nix/store/06l7idpgs2z417m93zx57bgin9rk4ydh-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.AspNetCore.App 7.0.20 [/nix/store/06l7idpgs2z417m93zx57bgin9rk4ydh-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.AspNetCore.App 8.0.22 [/nix/store/06l7idpgs2z417m93zx57bgin9rk4ydh-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.AspNetCore.App 9.0.11 [/nix/store/06l7idpgs2z417m93zx57bgin9rk4ydh-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.NETCore.App 6.0.36 [/nix/store/06l7idpgs2z417m93zx57bgin9rk4ydh-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]
  Microsoft.NETCore.App 7.0.20 [/nix/store/06l7idpgs2z417m93zx57bgin9rk4ydh-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]
  Microsoft.NETCore.App 8.0.22 [/nix/store/06l7idpgs2z417m93zx57bgin9rk4ydh-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]
  Microsoft.NETCore.App 9.0.11 [/nix/store/06l7idpgs2z417m93zx57bgin9rk4ydh-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]

Other architectures found:
  None

Environment variables:
  DOTNET_ROOT       [/nix/store/qxrrnqpn18rsgs3nxda3vnlid9jpggdg-dotnet-wrapped-combined/share/dotnet]

global.json file:
  Not found

Learn more:
  https://aka.ms/dotnet/info

Download .NET:
  https://aka.ms/dotnet/download
```

and with dotnet10 shell:

```
.NET SDK:
 Version:           10.0.100
 Commit:            b0f34d51fc
 Workload version:  10.0.100-manifests.4c0ca8ba
 MSBuild version:   18.0.2+b0f34d51f

Runtime Environment:
 OS Name:     nixos
 OS Version:  25.11
 OS Platform: Linux
 RID:         linux-x64
 Base Path:   /nix/store/9pa71r5z5sw8z63x1ci4s08b9bj22cz5-dotnet-sdk-10.0.100/share/dotnet/sdk/10.0.100/

.NET workloads installed:
There are no installed workloads to display.
Configured to use workload sets when installing new manifests.
No workload sets are installed. Run "dotnet workload restore" to install a workload set.

Host:
  Version:      10.0.0
  Architecture: x64
  Commit:       b0f34d51fc

.NET SDKs installed:
  10.0.100 [/nix/store/n0ff8bx95icgp6q4a111cpbwdxg6k4yp-dotnet-combined/share/dotnet/sdk]

.NET runtimes installed:
  Microsoft.AspNetCore.App 6.0.36 [/nix/store/n0ff8bx95icgp6q4a111cpbwdxg6k4yp-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.AspNetCore.App 7.0.20 [/nix/store/n0ff8bx95icgp6q4a111cpbwdxg6k4yp-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.AspNetCore.App 8.0.22 [/nix/store/n0ff8bx95icgp6q4a111cpbwdxg6k4yp-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.AspNetCore.App 9.0.11 [/nix/store/n0ff8bx95icgp6q4a111cpbwdxg6k4yp-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.AspNetCore.App 10.0.0 [/nix/store/n0ff8bx95icgp6q4a111cpbwdxg6k4yp-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.NETCore.App 6.0.36 [/nix/store/n0ff8bx95icgp6q4a111cpbwdxg6k4yp-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]
  Microsoft.NETCore.App 7.0.20 [/nix/store/n0ff8bx95icgp6q4a111cpbwdxg6k4yp-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]
  Microsoft.NETCore.App 8.0.22 [/nix/store/n0ff8bx95icgp6q4a111cpbwdxg6k4yp-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]
  Microsoft.NETCore.App 9.0.11 [/nix/store/n0ff8bx95icgp6q4a111cpbwdxg6k4yp-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]
  Microsoft.NETCore.App 10.0.0 [/nix/store/n0ff8bx95icgp6q4a111cpbwdxg6k4yp-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]

Other architectures found:
  None

Environment variables:
  DOTNET_CLI_TELEMETRY_OPTOUT              [1]
  DOTNET_NOLOGO                            [1]
  DOTNET_PATH                              [/nix/store/xyml2j5kssim6iz4lg51fvy10kc90468-dotnet-wrapped-combined/bin/dotnet]
  DOTNET_ROOT                              [/nix/store/xyml2j5kssim6iz4lg51fvy10kc90468-dotnet-wrapped-combined/share/dotnet]
  DOTNET_SKIP_FIRST_TIME_EXPERIENCE        [1]
  DOTNET_SKIP_WORKLOAD_INTEGRITY_CHECK     [1]

global.json file:
  Not found

Learn more:
  https://aka.ms/dotnet/info

Download .NET:
  https://aka.ms/dotnet/download
```

I have these env vars set:

```nix
      DOTNET_PATH = "${combinedNetCorePackages}/bin/dotnet";
      DOTNET_ROOT = "${combinedNetCorePackages}/share/dotnet";
```

I also tried to make a dev shell with sdk 10 but without runtime / aspnetcore 10, but this still gives me the same problem.

If you want to see my exact setup:

packages:
- https://gitlab.com/gaj-nixos/shared/-/blob/main/pkgs/dotnet/dotnet9.nix?ref_type=heads
- https://gitlab.com/gaj-nixos/shared/-/blob/main/pkgs/dotnet/dotnet10.nix?ref_type=heads

dev shells:
- https://gitlab.com/gaj-nixos/shared/-/blob/main/dev-shells/dotnet9/default.nix?ref_type=heads
- https://gitlab.com/gaj-nixos/shared/-/blob/main/dev-shells/dotnet10/default.nix?ref_type=heads

modules (nixos & home-manager):
- https://gitlab.com/gaj-nixos/shared/-/blob/main/features/software/dotnet/modules.nix?ref_type=heads
- https://gitlab.com/gaj-nixos/shared/-/blob/main/features/software/dotnet/home-manager/modules.nix?ref_type=heads
