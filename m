From: "tris203" <tris203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roslyn-ls: pin net8/9 versions
Date: Thu, 21 Aug 2025 19:12:35 +0000
Message-ID: <435341.c3211783307@nixpkgs.nixlore.dev>
In-Reply-To: <435341@nixpkgs.nixlore.dev>
References: <435341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435341#issuecomment-3211783307
X-GitHub-Login: tris203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Building from master works as per my screenshot
> 
> Oh sorry, I misunderstood what was going on there.
> 
> I guess this might be difficult to reproduce on nixos. Could you share the output of `dotnet --info` in the same context where you were running it, and also try running it without `dotnet` in your path and with `DOTNET_ROOT` unset?

dotnet info:
```
nixpkgs on  dotnet-target-framework via 
❯ ./result/bin/Microsoft.CodeAnalysis.LanguageServer --stdio --logLevel=Information --extensionLogDirectory=/tmp
No usable version of libssl was found
[1]    1362915 IOT instruction (core dumped)  ./result/bin/Microsoft.CodeAnalysis.LanguageServer --stdio

nixpkgs on  dotnet-target-framework via 
❯ dotnet --info
.NET SDK:
 Version:           9.0.300
 Commit:            15606fe0a8
 Workload version:  9.0.300-manifests.c678e91b
 MSBuild version:   17.14.5+edd3bbf37

Runtime Environment:
 OS Name:     pop
 OS Version:  22.04
 OS Platform: Linux
 RID:         linux-x64
 Base Path:   /home/tris/.dotnet/sdk/9.0.300/

.NET workloads installed:
There are no installed workloads to display.
Configured to use loose manifests when installing new manifests.

Host:
  Version:      9.0.5
  Architecture: x64
  Commit:       e36e4d1a8f

.NET SDKs installed:
  8.0.410 [/home/tris/.dotnet/sdk]
  9.0.300 [/home/tris/.dotnet/sdk]

.NET runtimes installed:
  Microsoft.AspNetCore.App 8.0.16 [/home/tris/.dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.AspNetCore.App 9.0.5 [/home/tris/.dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.NETCore.App 8.0.16 [/home/tris/.dotnet/shared/Microsoft.NETCore.App]
  Microsoft.NETCore.App 9.0.5 [/home/tris/.dotnet/shared/Microsoft.NETCore.App]

Other architectures found:
  None

Environment variables:
  DOTNET_ROOT       [/home/tris/.dotnet]

global.json file:
  Not found

Learn more:
  https://aka.ms/dotnet/info

Download .NET:
  https://aka.ms/dotnet/download

```
and with everything unset:
```
nixpkgs on  dotnet-target-framework
❯ dotnet
zsh: command not found: dotnet

nixpkgs on  dotnet-target-framework
❯ dotnet --info
zsh: command not found: dotnet

nixpkgs on  dotnet-target-framework
❯ echo $DOTNET_ROOT


nixpkgs on  dotnet-target-framework
❯ ./result/bin/Microsoft.CodeAnalysis.LanguageServer --stdio --logLevel=Information --extensionLogDirectory=/tmp
Failed to load /usr/lib/dotnet/shared/Microsoft.NETCore.App/9.0.7/libcoreclr.so, error: libunwind-x86_64.so.8: cannot open shared object file: No such file or directory
Failed to bind to CoreCLR at '/usr/lib/dotnet/shared/Microsoft.NETCore.App/9.0.7/'
Failed to create CoreCLR, HRESULT: 0x80008088
```
This might just be a wierd dotnet on the local system (non nix managed), and it not being self-contained
Although, i dont strictly understand why what you changed would have changed it
