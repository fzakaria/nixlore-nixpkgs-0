From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: migrate to by-name
Date: Fri, 05 Dec 2025 01:51:59 +0000
Message-ID: <467970.rc2591146284@nixpkgs.nixlore.dev>
In-Reply-To: <467970.patch.c727b0f381e5@nixpkgs.nixlore.dev>
References: <467970@nixpkgs.nixlore.dev> <467970.patch.c727b0f381e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467970#discussion_r2591146284
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-prefetch-scripts/package.nix b/pkgs/by-name/ni/nix-prefetch-scripts/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +      nix-prefetch-pijul
> +    ];
> +
> +    meta = {
> +      description = "Collection of all the nix-prefetch-* scripts which may be used to obtain source hashes";
> +      maintainers = with lib.maintainers; [ bennofs ];
> +      platforms = lib.platforms.unix;
> +      mainProgram = "nix-prefetch-scripts";

The `mainProgram` attribute is inappropriate for this package. The `nix-prefetch-scripts` package is a collection that bundles multiple independent scripts (nix-prefetch-bzr, nix-prefetch-cvs, etc.), not a single program.

There is no executable named "nix-prefetch-scripts" in the resulting package - only the individual prefetch scripts. This attribute should be removed.
```suggestion

```
