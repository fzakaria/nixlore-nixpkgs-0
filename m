From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncro: init at 2.4.0; init module
Date: Fri, 19 Jun 2026 19:28:30 +0000
Message-ID: <533027.rc3444268998@nixpkgs.nixlore.dev>
In-Reply-To: <533027.patch.b459c017d60f@nixpkgs.nixlore.dev>
References: <533027@nixpkgs.nixlore.dev> <533027.patch.b459c017d60f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533027#discussion_r3444268998
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncro.nix b/nixos/modules/services/networking/ncro.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.callPackage ./package.nix { };
> +      defaultText = lib.literalExpression "pkgs.ncro";
> +      description = "The ncro package to use.";
> +      example = lib.literalExpression "pkgs.ncro";
> +    };

1. This should use `mkPackageOption`
2. YOu want to use `pkgs.ncro` not `pkgs.callPackage ./package.nix { };`.
