From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roslyn-ls: pin net8/9 versions
Date: Wed, 20 Aug 2025 18:16:42 +0000
Message-ID: <435341.rc2288942302@nixpkgs.nixlore.dev>
In-Reply-To: <435341.patch.c76be00b8e3b@nixpkgs.nixlore.dev>
References: <435341@nixpkgs.nixlore.dev> <435341.patch.c76be00b8e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435341#discussion_r2288942302
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
> @@ -28,6 +29,24 @@ let
>    rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.targetPlatform.system;
> 
>    project = "Microsoft.CodeAnalysis.LanguageServer";
> +
> +  targets = writeText "versions.targets" ''
> +    <Project>
> +      <ItemGroup>
> +        <KnownFrameworkReference Update="@(KnownFrameworkReference)">

I'm not happy with how verbose this is.  I wouldn't want a lot of packages to have to do this sort of thing, but it's going to take some time to deal with this in the sdk packages.
