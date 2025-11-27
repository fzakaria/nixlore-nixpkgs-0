From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Thu, 27 Nov 2025 17:49:25 +0000
Message-ID: <464575.c3586919349@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-3586919349
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just working on a test for this

https://github.com/NixOS/nixpkgs/compare/master...corngood:nixpkgs:dotnet-cross-target-test

This is odd:

```
$ dotnet run
App: /tmp/nix-shell.pfkBU0/test/bin/Debug/net9.0/test
Architecture: x64
Framework: 'Microsoft.NETCore.App', version '9.0.0' (x64)
.NET location: /nix/store/jl3858nslcfn094yhs51hgq7sg6ksv6r-dotnet-sdk-10.0.100/share/dotnet

The following frameworks were found:
  10.0.0 at [/nix/store/jl3858nslcfn094yhs51hgq7sg6ksv6r-dotnet-sdk-10.0.100/share/dotnet/shared/Microsoft.NETCore.App]

Learn more:
https://aka.ms/dotnet/app-launch-failed

To install missing framework, download:
https://aka.ms/dotnet-core-applaunch?framework=Microsoft.NETCore.App&framework_version=9.0.0&arch=x64&rid=linux-x64&os=nixos.25.11
```

```
$ dotnet --list-runtimes
Microsoft.AspNetCore.App 9.0.11 [/nix/store/gask04g26i87x10vviflb32la9avgpmn-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
Microsoft.AspNetCore.App 10.0.0 [/nix/store/gask04g26i87x10vviflb32la9avgpmn-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
Microsoft.NETCore.App 9.0.11 [/nix/store/gask04g26i87x10vviflb32la9avgpmn-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]
Microsoft.NETCore.App 10.0.0 [/nix/store/gask04g26i87x10vviflb32la9avgpmn-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]
```

I'm guessing it has something to do with `combinePackages` and the symlinks causing it to find sdk10 rather than the combined package.
