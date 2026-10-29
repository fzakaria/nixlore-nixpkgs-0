From: "TheSast" <TheSast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/less: refactor PAGER out of nixos/environment
Date: Thu, 29 Oct 2026 00:40:32 +0000
Message-ID: <580229.rc4407562453@nixpkgs.nixlore.dev>
In-Reply-To: <580229.rc4407489012@nixpkgs.nixlore.dev>
References: <580229@nixpkgs.nixlore.dev> <580229.rc4407489012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580229#discussion_r4407562453
X-GitHub-Login: TheSast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/less.nix b/nixos/modules/programs/less.nix
> @@ -40,9 +40,14 @@ in
> [...]
> +      enable = lib.mkEnableOption "less, a file pager" // {
> +        default = true;
> +      };
> +
> +      defaultPager = lib.mkEnableOption "less as the default pager" // {
> +        default = cfg.enable;
> +        defaultText = lib.literalExpression "config.programs.less.enable";
> +      };

It sets `PAGER` to `less`. Previously this was always the case, even when `programs.less.enable` was `false`.
It's similar to the [`defaultEditor` option for various editors](https://search.nixos.org/options?channel=26.05&query=defaultEditor&type=options).
It defaults to `programs.less.enable` making it a non-breaking change.
