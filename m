From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] marksman: 2024-12-18 -> 2025-11-30
Date: Sat, 29 Nov 2025 12:22:25 +0000
Message-ID: <465158.rc2572990636@nixpkgs.nixlore.dev>
In-Reply-To: <465158.patch.d0028abcb760@nixpkgs.nixlore.dev>
References: <465158@nixpkgs.nixlore.dev> <465158.patch.d0028abcb760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465158#discussion_r2572990636
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marksman/package.nix b/pkgs/by-name/ma/marksman/package.nix
> @@ -3,23 +3,22 @@
> [...]
>    dotnetCorePackages,
> -  marksman,
> -  testers,
> +  versionCheckHook,
>  }:
>  
> -buildDotnetModule rec {
> +buildDotnetModule (finalAttrs: rec {

```suggestion
buildDotnetModule (finalAttrs: {
```

I believe the `rec` isn't suppose to be there with `finalAttrs`.
