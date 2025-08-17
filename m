From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmsdos: init at unstable-2021-02-06
Date: Sun, 17 Aug 2025 21:20:37 +0000
Message-ID: <433974.rc2281024733@nixpkgs.nixlore.dev>
In-Reply-To: <433974.patch.55571c837dc9@nixpkgs.nixlore.dev>
References: <433974@nixpkgs.nixlore.dev> <433974.patch.55571c837dc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433974#discussion_r2281024733
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmsdos/package.nix b/pkgs/by-name/dm/dmsdos/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    changelog = "https://github.com/sandsmark/dmsdos/blob/${finalAttrs.src.rev}/NEWS";
> +    license = with lib.licenses; [
> +      lgpl2
> +      gpl2Plus
> +    ];
> +    maintainers = with lib.maintainers; [ matthewcroughan ];
> +    mainProgram = "dmsdos";
> +    platforms = lib.platforms.all;

> what is the correct platform to use when things might build on BSD and Linux but not Darwin?

```suggestion
    platforms = lib.platforms.all;
    badPlatforms = lib.platforms.darwin
```
