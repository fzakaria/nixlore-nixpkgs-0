From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/less: refactor PAGER out of nixos/environment
Date: Thu, 29 Oct 2026 01:01:39 +0000
Message-ID: <580229.rc4407675568@nixpkgs.nixlore.dev>
In-Reply-To: <580229.rc4407489012@nixpkgs.nixlore.dev>
References: <580229@nixpkgs.nixlore.dev> <580229.rc4407489012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580229#discussion_r4407675568
X-GitHub-Login: RossSmyth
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

The way it is implemented makes it pointless.
