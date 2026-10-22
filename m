From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crossmacro: 1.3.1 -> 1.5.0
Date: Thu, 22 Oct 2026 14:05:06 +0000
Message-ID: <565380.rc4349300298@nixpkgs.nixlore.dev>
In-Reply-To: <565380.patch.56dde4259e95@nixpkgs.nixlore.dev>
References: <565380@nixpkgs.nixlore.dev> <565380.patch.56dde4259e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565380#discussion_r4349300298
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossmacro/package.nix b/pkgs/by-name/cr/crossmacro/package.nix
> @@ -83,60 +59,134 @@ buildDotnetModule rec {
> [...]
> +  };
> 
>    meta = {
> -    description = "Cross-platform mouse and keyboard macro recorder and player";
> +    description = "Mouse and keyboard macro recorder and automation tool";
>      homepage = "https://github.com/alper-han/CrossMacro";
> -    changelog = "https://github.com/alper-han/CrossMacro/releases/tag/v${version}";
> +    changelog = "https://github.com/alper-han/CrossMacro/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/alper-han/CrossMacro/releases/tag/${finalAttrs.src.tag}";
```

This change is an improvement because it replaces an inferred tag (`v${finalAttrs.version}`) with the exact source tag (`${finalAttrs.src.tag}`) that the package already uses. While both expressions currently produce the same URL, referencing `src.tag` makes the changelog link follow the same single source of truth as the fetched source.

As a result, this is more maintainable and less error-prone: if upstream changes its tag format, updating `src.tag` once keeps both the source reference and the changelog URL aligned automatically. It also prevents potential drift between `version` and `src.tag` and makes the intent explicit—the changelog points to the exact release tag being packaged.
