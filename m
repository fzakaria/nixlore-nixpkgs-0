From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule: dotnetConfigureHook fails if packages.lock.json files were generated without `--runtime` flag
Date: Wed, 22 Oct 2025 16:30:45 +0000
Message-ID: <454432.c3433246808@nixpkgs.nixlore.dev>
In-Reply-To: <454432@nixpkgs.nixlore.dev>
References: <454432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454432#issuecomment-3433246808
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I as a packager do not generate it. It is checked out from the source repo. And yes, `fetch-deps` runs `configurePhase`, so `fetch-deps` will also fail.

Here is a minimal reproduction. Write these files:
```xml
<!-- Hello.csproj -->
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net9.0</TargetFramework>
    <RootNamespace>Hello</RootNamespace>
    <ImplicitUsings>true</ImplicitUsings>
    <RestorePackagesWithLockFile>true</RestorePackagesWithLockFile>
    <RestoreLockedMode>true</RestoreLockedMode>
  </PropertyGroup>
</Project>
```
```cs
// Program.cs
Console.WriteLine("Hello, World!");
```
```nix
# default.nix
with import <nixpkgs> {}; buildDotnetModule {
  name = "hello";
  src = ./.;
  dotnet-sdk = dotnetCorePackages.sdk_9_0;
}
```
Then run:
```shell
nix-shell -p dotnetCorePackages.sdk_9_0 --run 'dotnet restore'
nix-build
```
