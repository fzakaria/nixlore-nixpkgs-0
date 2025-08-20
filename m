From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_10: 10.0.0-preview.6 -> 10.0.0-preview.7
Date: Wed, 20 Aug 2025 16:34:30 +0000
Message-ID: <433244.c3207133745@nixpkgs.nixlore.dev>
In-Reply-To: <433244@nixpkgs.nixlore.dev>
References: <433244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433244#issuecomment-3207133745
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However I cannot find any associated error messages or any more info on why it failed.

Is it this?

```
2025-08-19T19:47:12.0493940Z dotnet-stage0-vmr>       Determining projects to restore...
2025-08-19T19:47:12.0495460Z dotnet-stage0-vmr>     /nix/build/nix-build-dotnet-stage0-vmr-10.0.0-preview.7.drv-4823-3598222530/dotnet-10.0.100-preview.7.25380.108/.dotnet/sdk/10.0.100-preview.7.25380.108/NuGet.RestoreEx.targets(19,5): error : CSSM_ModuleLoad(): CSSMERR_DL_MDS_ERROR [/nix/build/nix-build-dotnet-stage0-vmr-10.0.0-preview.7.drv-4823-3598222530/dotnet-10.0.100-preview.7.25380.108/src/source-build-reference-packages/src/externalPackages/src/MSBuildLocator/artifacts/clone/src/MSBuildLocator/Microsoft.Build.Locator.csproj]
2025-08-19T19:47:12.0500990Z dotnet-stage0-vmr>       Restored /nix/build/nix-build-dotnet-stage0-vmr-10.0.0-preview.7.drv-4823-3598222530/dotnet-10.0.100-preview.7.25380.108/src/source-build-reference-packages/src/externalPackages/src/MSBuildLocator/artifacts/clone/src/MSBuildLocator/Microsoft.Build.Locator.csproj (in 569 ms).
2025-08-19T19:47:12.0504360Z dotnet-stage0-vmr> 
2025-08-19T19:47:12.0513330Z dotnet-stage0-vmr>     Build FAILED.
2025-08-19T19:47:12.0521950Z dotnet-stage0-vmr> 
2025-08-19T19:47:12.0538350Z dotnet-stage0-vmr>     /nix/build/nix-build-dotnet-stage0-vmr-10.0.0-preview.7.drv-4823-3598222530/dotnet-10.0.100-preview.7.25380.108/.dotnet/sdk/10.0.100-preview.7.25380.108/NuGet.RestoreEx.targets(19,5): error : CSSM_ModuleLoad(): CSSMERR_DL_MDS_ERROR [/nix/build/nix-build-dotnet-stage0-vmr-10.0.0-preview.7.drv-4823-3598222530/dotnet-10.0.100-preview.7.25380.108/src/source-build-reference-packages/src/externalPackages/src/MSBuildLocator/artifacts/clone/src/MSBuildLocator/Microsoft.Build.Locator.csproj]
2025-08-19T19:47:12.0553520Z dotnet-stage0-vmr>         0 Warning(s)
2025-08-19T19:47:12.0655170Z dotnet-stage0-vmr>         1 Error(s)
2025-08-19T19:47:12.0661580Z dotnet-stage0-vmr> 
2025-08-19T19:47:12.0733570Z dotnet-stage0-vmr>     Time Elapsed 00:00:04.61
2025-08-19T19:47:12.0734870Z dotnet-stage0-vmr> 
2025-08-19T19:47:12.0736180Z dotnet-stage0-vmr>     'MSBuildLocator' failed during build.
```

This looks like a sandbox thing:

```
error : CSSM_ModuleLoad(): CSSMERR_DL_MDS_ERROR
```

I can't seem to reproduce it, so maybe it's OS dependent?  I wonder if GHA will build even the existing VMR.
