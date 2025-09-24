From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncps: add support to the --netrc-file flag
Date: Wed, 24 Sep 2025 20:32:35 +0000
Message-ID: <445875.rc2377011502@nixpkgs.nixlore.dev>
In-Reply-To: <445875.patch.09f91985f60e@nixpkgs.nixlore.dev>
References: <445875@nixpkgs.nixlore.dev> <445875.patch.09f91985f60e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445875#discussion_r2377011502
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
> @@ -211,6 +212,16 @@ in
>            '';
>          };
>        };
> +
> +      netrcFile = lib.mkOption {
> +        type = lib.types.nullOr lib.types.path;

```suggestion
        type = lib.types.nullOr lib.types.str;
```

`lib.types.path` will copy the file over to the Nix store which isn't good due to security concerns (plain text passwords in the store). Use `lib.types.str` instead to avoid this.
