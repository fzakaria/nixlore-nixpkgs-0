From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncps: add support to the --netrc-file flag
Date: Fri, 03 Oct 2025 07:55:11 +0000
Message-ID: <445875.rc2401113534@nixpkgs.nixlore.dev>
In-Reply-To: <445875.rc2377011502@nixpkgs.nixlore.dev>
References: <445875@nixpkgs.nixlore.dev> <445875.rc2377011502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445875#discussion_r2401113534
X-GitHub-Login: aciceri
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

Just out of curiosity: correct me if I'm wrong but this isn't a problem when you use flakes because the evaluation is pure and nix can access only git tracked paths?

However we obviously have to consider also the non-flakes case here in nixpkgs.
