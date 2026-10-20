From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: October 2026 SDK channel updates (8.0, 9.0, 10.0, 11.0)
Date: Tue, 20 Oct 2026 23:07:44 +0000
Message-ID: <574338.c6303801203@nixpkgs.nixlore.dev>
In-Reply-To: <574338@nixpkgs.nixlore.dev>
References: <574338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574338#issuecomment-6303801203
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `dotnetCorePackages.dotnet_10_0_4xx.vmr` is failing with:

```
  /build/dotnet-10.0.402/src/arcade/src/Microsoft.DotNet.ArcadeAzureIntegration/Microsoft.DotNet.ArcadeAzureIntegration.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 8.0.32) [/build/dotnet-10.0.402/src/arcade/Arcade.slnx]
  /build/dotnet-10.0.402/src/arcade/src/Microsoft.DotNet.ArcadeAzureIntegration/Microsoft.DotNet.ArcadeAzureIntegration.csproj : error NU1102:   - Found 4 version(s) in reference-packages [ Nearest version: 9.0.0 ] [/build/dotnet-10.0.402/src/arcade/Arcade.slnx]
  /build/dotnet-10.0.402/src/arcade/src/Microsoft.DotNet.ArcadeAzureIntegration/Microsoft.DotNet.ArcadeAzureIntegration.csproj : error NU1102:   - Found 1 version(s) in previously-source-built [ Nearest version: 10.0.13 ] [/build/dotnet-10.0.402/src/arcade/Arcade.slnx]
  /build/dotnet-10.0.402/src/arcade/src/Microsoft.DotNet.ArcadeAzureIntegration/Microsoft.DotNet.ArcadeAzureIntegration.csproj : error NU1102:   - Versions from /build/dotnet-10.0.402/.dotnet/library-packs were not considered [/build/dotnet-10.0.402/src/arcade/Arcade.slnx]
  /build/dotnet-10.0.402/src/arcade/src/Microsoft.DotNet.ArcadeAzureIntegration/Microsoft.DotNet.ArcadeAzureIntegration.csproj : error NU1102:   - Versions from prebuilt were not considered [/build/dotnet-10.0.402/src/arcade/Arcade.slnx]
  /build/dotnet-10.0.402/src/arcade/src/Microsoft.DotNet.ArcadeAzureIntegration/Microsoft.DotNet.ArcadeAzureIntegration.csproj : error NU1102:   - Versions from source-built-source-build-assets were not considered [/build/dotnet-10.0.402/src/arcade/Arcade.slnx]
  /build/dotnet-10.0.402/src/arcade/src/Microsoft.DotNet.ArcadeAzureIntegration/Microsoft.DotNet.ArcadeAzureIntegration.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 8
.0.32) [/build/dotnet-10.0.402/src/arcade/Arcade.slnx]
  /build/dotnet-10.0.402/src/arcade/src/Microsoft.DotNet.ArcadeAzureIntegration/Microsoft.DotNet.ArcadeAzureIntegration.csproj : error NU1102:   - Found 2 version(s) in reference-packages [ Nearest version: 8.0.0 ] [/build/dotnet-10.0.402/src/arcade/Arcade.slnx]
  /build/dotnet-10.0.402/src/arcade/src/Microsoft.DotNet.ArcadeAzureIntegration/Microsoft.DotNet.ArcadeAzureIntegration.csproj : error NU1102:   - Found 1 version(s) in previously-source-built [ Nearest version: 10.0.13 ] [/build/dotnet-10.0.402/src/arcade/Arcade.slnx]
  /build/dotnet-10.0.402/src/arcade/src/Microsoft.DotNet.ArcadeAzureIntegration/Microsoft.DotNet.ArcadeAzureIntegration.csproj : error NU1102:   - Versions from /build/dotnet-10.0.402/.dotnet/library-packs were not considered [/build/dotnet-10.0.402/src/arcade/Arcade.slnx]
  /build/dotnet-10.0.402/src/arcade/src/Microsoft.DotNet.ArcadeAzureIntegration/Microsoft.DotNet.ArcadeAzureIntegration.csproj : error NU1102:   - Versions from prebuilt were not considered [/build/dotnet-10.0.402/src/arcade/Arcade.slnx]
  /build/dotnet-10.0.402/src/arcade/src/Microsoft.DotNet.ArcadeAzureIntegration/Microsoft.DotNet.ArcadeAzureIntegration.csproj : error NU1102:   - Versions from source-built-source-build-assets were not considered [/build/dotnet-10.0.402/src/arcade/Arcade.slnx]
```

I wonder if this is because it can no longer be built with 10.0.1xx.  I think technically that might not be supported, but it's currently how we do things.  I'll have to do some investigation.
