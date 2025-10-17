From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel-language-server: init at 0-unstable-2026-01-15
Date: Fri, 17 Oct 2025 19:40:10 +0000
Message-ID: <452978.rc2441052048@nixpkgs.nixlore.dev>
In-Reply-To: <452978.patch.c63c673e9988@nixpkgs.nixlore.dev>
References: <452978@nixpkgs.nixlore.dev> <452978.patch.c63c673e9988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452978#discussion_r2441052048
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel-language-server/package.nix b/pkgs/by-name/st/steel-language-server/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    maintainers = with lib.maintainers; [
> +      HeitorAugustoLN
> +      higherorderlogic
> +    ];
> +    mainProgram = "steel-language-server";
> +    platforms = lib.platforms.unix;
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];
> +  };

```suggestion
  meta = steel.meta // {
    description = "Steel language server";
    mainProgram = "steel-language-server";
    # If you don't want to be a maintainer of steel
    # maintainers = steel.meta.maintainers ++ [ lib.maintainers.higherorderlogic ];
  };
```
