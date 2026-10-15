From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: 9.1 -> 11.1
Date: Thu, 15 Oct 2026 02:35:36 +0000
Message-ID: <566467.rc4278437628@nixpkgs.nixlore.dev>
In-Reply-To: <566467.rc4111714315@nixpkgs.nixlore.dev>
References: <566467@nixpkgs.nixlore.dev> <566467.rc4111714315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566467#discussion_r4278437628
X-GitHub-Login: tbaldwin-dev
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

That works for me.
