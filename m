From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] lib.modules: yet another batch of performance improvements
Date: Sat, 14 Nov 2026 14:13:51 +0000
Message-ID: <586292.rc4573874936@nixpkgs.nixlore.dev>
In-Reply-To: <586292.patch.c95ef7173267@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev> <586292.patch.c95ef7173267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292#discussion_r4573874936
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1126,13 +1126,17 @@ let
> [...]
>          (
> -          res: opt:
> +          res:
> +          {
> +            options,
> +            _file,
> +            pos ? null,
> +          }:

```suggestion
            ...
          }:
```

It's public, so I think we gotta include the ellipsis (and it comes at no cost to the stats)
