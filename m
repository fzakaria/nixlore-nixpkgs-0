From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: 9.1 -> 11.1
Date: Mon, 28 Sep 2026 08:05:46 +0000
Message-ID: <566467.rc4119866364@nixpkgs.nixlore.dev>
In-Reply-To: <566467.rc4111714315@nixpkgs.nixlore.dev>
References: <566467@nixpkgs.nixlore.dev> <566467.rc4111714315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566467#discussion_r4119866364
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
> @@ -30,10 +31,14 @@ buildDotnetModule (finalAttrs: {
> [...]
> +  dotnet-sdk = dotnetCorePackages.sdk_11_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_10_0;
> +  # Nixpkgs restores one runtime ID at a time, while upstream locks several.
> +  dotnetRestoreFlags = [ "--force-evaluate" ];
>  
>    projectFile = "ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj";
>    nugetDeps = ./deps.json;
> +  passthru.updateScript = nix-update-script { };

did some testing and the answer is no. nix-update handles NuGet pretty well.
- eval.nix:149 sets has_nuget_deps = pkg ? nugetDeps, true for every buildDotnetModule package.
- dependency_hashes.py:128 then builds passthru.fetch-deps and runs it, rewriting deps.json after the version/hash bump.

If ILSpy 12 later moves to SDK 12, the updater bumps version + hash + deps and leaves the SDK pin, restore fails loudly, and r-ryantm builds
