From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add environmentFile option for secrets
Date: Tue, 14 Apr 2026 16:05:36 +0000
Message-ID: <464654.rc3080841238@nixpkgs.nixlore.dev>
In-Reply-To: <464654.patch.b44c2a5758c3@nixpkgs.nixlore.dev>
References: <464654@nixpkgs.nixlore.dev> <464654.patch.b44c2a5758c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464654#discussion_r3080841238
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -68,6 +68,15 @@ in
>            '';
>          };
>        };
> +
> +      environmentFile = lib.mkOption {
> +        type = lib.types.nullOr lib.types.path;

```suggestion
        type = lib.types.nullOr lib.types.externalPath;
```

To prevent people from accidentally copying their secrets into the store.
