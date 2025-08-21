From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roslyn-ls: pin net8/9 versions
Date: Thu, 21 Aug 2025 05:38:41 +0000
Message-ID: <435341.rc2289907207@nixpkgs.nixlore.dev>
In-Reply-To: <435341.rc2288942302@nixpkgs.nixlore.dev>
References: <435341@nixpkgs.nixlore.dev> <435341.rc2288942302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435341#discussion_r2289907207
X-GitHub-Login: konradmalik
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

yeah, not great. But if it works - it works. I cannot propose anything better 😅
