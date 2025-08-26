From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msbuild: use dotnet 8 sdk
Date: Tue, 26 Aug 2025 01:33:00 +0000
Message-ID: <436941.rc2299500801@nixpkgs.nixlore.dev>
In-Reply-To: <436941.patch.c73ba90d8e20@nixpkgs.nixlore.dev>
References: <436941@nixpkgs.nixlore.dev> <436941.patch.c73ba90d8e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436941#discussion_r2299500801
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msbuild/package.nix b/pkgs/by-name/ms/msbuild/package.nix
> @@ -83,7 +83,7 @@ mkPackage rec {
>      # The provided libhostfxr.dylib is for x86_64-darwin, so we remove it
>      rm artifacts/mono-msbuild/SdkResolvers/Microsoft.DotNet.MSBuildSdkResolver/libhostfxr.dylib
>  
> -    ln -s $(find ${dotnet-sdk.unwrapped}/share/dotnet -name libhostfxr${sharedLibrary}) artifacts/mono-msbuild/SdkResolvers/Microsoft.DotNet.MSBuildSdkResolver/
> +    ln -s $(find ${dotnet-sdk.unwrapped}/share/dotnet/host -name libhostfxr${sharedLibrary}) artifacts/mono-msbuild/SdkResolvers/Microsoft.DotNet.MSBuildSdkResolver/

This isn't anything to do with dotnet 8 specifically.  It's because the source-built sdk has two copies of this file.  The other one is in /packs.
