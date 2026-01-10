From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 14:47:59 +0000
Message-ID: <478575.rc2678726655@nixpkgs.nixlore.dev>
In-Reply-To: <478575.patch.a6276debdd09@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.patch.a6276debdd09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678726655
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
> @@ -18,163 +18,176 @@
> [...]
> +
> +      meta = oldMeta // {
> +        mainProgram = finalAttrs.pname;
> +      };
> +    }
> +    // lib.optionalAttrs (!(oldMeta.license.free or true)) {
> +      preferLocalBuild = true;
> +    };

I think it's simpler to drop the optionalAttrs, and refer to `finalAttrs.meta` instead of `args.meta`:

```nix
preferLocalBuild = !(finalAttrs.meta.license.free or true);
```
