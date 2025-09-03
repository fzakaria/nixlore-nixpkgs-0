From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-json: cannot handle custom feeds
Date: Wed, 03 Sep 2025 01:08:50 +0000
Message-ID: <439338.c3247312954@nixpkgs.nixlore.dev>
In-Reply-To: <439338@nixpkgs.nixlore.dev>
References: <439338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439338#issuecomment-3247312954
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can't reproduce.
```
$ cat ../nuget.config
<?xml version="1.0" encoding="utf-8"?>
<configuration>
  <packageSources>
    <clear />
    <add key="nuget.org" value="https://api.nuget.org/v3/index.json" />
    <add key="nuget.bepinex.dev" value="https://nuget.bepinex.dev/v3/index.json" />
  </packageSources>
</configuration>

$ cat nuget.csproj
<Project Sdk="Microsoft.NET.Sdk">

  <PropertyGroup>
    <TargetFramework>net9.0</TargetFramework>
    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>enable</Nullable>
  </PropertyGroup>
  <ItemGroup>
    <PackageReference Include="ExIni" Version="1.0.2"/>
  </ItemGroup>

</Project>

$ dotnet restore --packages out
Restore succeeded with 1 warning(s) in 1.5s
    /home/bear/tmp/nuget/nuget.csproj : warning NU1701: Package 'ExIni 1.0.2' was restored using '.NETFramework,Version=v4.6.1, .NETFramework,Version=v4.6.2, .NETFramework,Version=v4.7, .NETFramework,Version=v4.7.1, .NETFramework,Version=v4.7.2, .NETFramework,Version=v4.8, .NETFramework,Version=v4.8.1' instead of the project target framework 'net9.0'. This package may not be fully compatible with your project.

Build succeeded with 1 warning(s) in 1.7s

$ nuget-to-json out/
[
  {
    "pname": "ExIni",
    "version": "1.0.2",
    "hash": "sha256-bF3PC4DNHlByHUseTvoa8I/dbufjYUy6kQIQK2jUXiA=",
    "url": "https://nuget.bepinex.dev/v3/package/exini/1.0.2/exini.1.0.2.nupkg"
  }
]
```
