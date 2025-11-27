From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Thu, 27 Nov 2025 10:16:28 +0000
Message-ID: <464575.c3585090368@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-3585090368
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, setting `DOTNET_ROOT_X64="$DOTNET_ROOT"` does seem to help when running some projects.

Unfortunately I have other projects which use swagger CLI and those still crash.

I have the impression the problem is with the value of `Base Path` (reported in dotnet --info) which does not point to the combined package, but to 10.0.100 files.

```
dotnet swagger tofile --output Resources/swagger.yml --yaml bin/Debug/net9.0/xxx.Server.dll
You must install or update .NET to run this application.

App: /home/gaj/.nuget/packages/swashbuckle.aspnetcore.cli/9.0.6/tools/net9.0/any/dotnet-swagger.dll
Architecture: x64
Framework: 'Microsoft.NETCore.App', version '9.0.0' (x64)
.NET location: /nix/store/ykg62jcq8m0iwq2538mrjbin2gh094yd-dotnet-sdk-10.0.100/share/dotnet/

The following frameworks were found:
  10.0.0 at [/nix/store/ykg62jcq8m0iwq2538mrjbin2gh094yd-dotnet-sdk-10.0.100/share/dotnet/shared/Microsoft.NETCore.App]

Learn more:
https://aka.ms/dotnet/app-launch-failed

To install missing framework, download:
https://aka.ms/dotnet-core-applaunch?framework=Microsoft.NETCore.App&framework_version=9.0.0&arch=x64&rid=linux-x64&os=nixos.25.11
```

using a global.json file as described above just makes it crash differently:

```
dotnet swagger tofile --output Resources/swagger.yml --yaml bin/Debug/net9.0/WebAuthentication.Server.dll
The command could not be loaded, possibly because:
  * You intended to execute a .NET application:
      The application 'swagger' does not exist or is not a managed .dll or .exe.
  * You intended to execute a .NET SDK command:
      A compatible .NET SDK was not found.

Requested SDK version: 8.0.416
global.json file: /srv/gitlab.xxx.xxx/global.json

Installed SDKs:
10.0.100 [/nix/store/4n095nyffqhzc2nl0vbylnzvxnaah3dm-dotnet-combined/share/dotnet/sdk]

Install the [8.0.416] .NET SDK or update [/srv/gitlab.xxx.xxx/global.json] to match an installed SDK.

Learn about SDK resolution:
https://aka.ms/dotnet/sdk-not-found
```
