From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Thu, 01 Oct 2026 20:41:07 +0000
Message-ID: <544112.rc4160266263@nixpkgs.nixlore.dev>
In-Reply-To: <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev> <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#discussion_r4160266263
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scholarsome/package.nix b/pkgs/by-name/sc/scholarsome/package.nix
> @@ -0,0 +1,205 @@
> [...]
> +    # Since the Scholarsome module needs to perform this task, we'll create a wrapper,
> +    # so that the module doesn't have to point to `prisma-engines_4` nor `nodejs_26`.
> +    # We have to add `nodejs_26` to the path explicitly because of `package.json` :
> +    #   > "migrate": "npx prisma migrate deploy"
> +    makeWrapper ${lib.getExe' nodejs_26 "npm"} "$out/bin/scholarsome-migrate" \
> +      --chdir "$out/lib/node_modules/scholarsome" \
> +      --add-flags "run" \
> +      --add-flags "migrate" \

```suggestion
      --add-flags "run migrate" \
```
