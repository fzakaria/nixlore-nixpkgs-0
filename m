From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 14:43:41 +0000
Message-ID: <478575.rc2678723779@nixpkgs.nixlore.dev>
In-Reply-To: <478575.patch.a6276debdd09@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.patch.a6276debdd09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678723779
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
> @@ -18,163 +18,176 @@
> [...]
> +
> +      extraLdPath ? [ ],
> +      extraWrapperArgs ? [ ],
> +      ...
> +    }@args:
> +
> +    let
> +      oldMeta = (lib.optionalAttrs (args ? meta) args.meta);

Nit: redundant parens, unnecessary `optionalAttrs`
```suggestion
      oldMeta = args.meta or { };
```

Also, does it make more sense to have a `meta ? { }` arg declaration above? If so, this would then be `oldMeta = meta`.
