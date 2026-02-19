From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra: patch to build with .NET 8 (from EOL .NET 6)
Date: Thu, 19 Feb 2026 20:22:53 +0000
Message-ID: <490249.rc2829986787@nixpkgs.nixlore.dev>
In-Reply-To: <490249.patch.773dbb3e131a@nixpkgs.nixlore.dev>
References: <490249@nixpkgs.nixlore.dev> <490249.patch.773dbb3e131a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490249#discussion_r2829986787
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/build-engine.nix b/pkgs/games/openra/build-engine.nix
> @@ -35,6 +35,12 @@ buildDotnetModule {
> 
>    nugetDeps = engine.deps;
> 
> +  # Retarget from net6.0 to net8.0 (net6.0 is EOL)
> +  postPatch = ''
> +    substituteInPlace Directory.Build.props \
> +      --replace-fail ">net6.0<" ">net8.0<"

Is this exactly equivalent to doing:

```
  dotnetFlags = [ "-p:TargetFramework=net8.0" ];
```
?

I don't have a strong opinion about that, but it might be a bit cleaner.
