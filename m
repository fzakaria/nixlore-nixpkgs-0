From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roslyn-ls: include razor extensions
Date: Thu, 18 Jun 2026 08:36:23 +0000
Message-ID: <472357.c4739739324@nixpkgs.nixlore.dev>
In-Reply-To: <472357@nixpkgs.nixlore.dev>
References: <472357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472357#issuecomment-4739739324
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also roslyn-ls now has a nuget package https://www.nuget.org/packages/roslyn-language-server

did you manage to install this using nix and buildDotnetGlobalPackage? Maybe we could leverage this to make the maintenance easier, but it does not build for me.

This
```nix
                let
                  dotnet-sdk = dotnetCorePackages.sdk_10_0;
                in
                buildDotnetGlobalTool {
                  inherit dotnet-sdk;
                  dotnet-runtime = dotnet-sdk;
                  pname = "roslyn-language-server";
                  version = "5.9.0-1.26303.1";
                  nugetHash = "sha256-qRjyHLS/La7INGRdmfrD/Ub/VF9rZxU6EAV78tOM6YA=";
                }
```

Gives me:
```
> =Skipping NuGet package signature verification.
       > Version 5.9.0-1.26303.1 of package roslyn-language-server.osx-arm64 is not found in NuGet feeds /nix/var/nix/builds/nix-23367-851557207/nuget.AeitYF/source.
```
