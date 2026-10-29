From: "TheSast" <TheSast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/less: refactor PAGER out of nixos/environment
Date: Thu, 29 Oct 2026 12:20:32 +0000
Message-ID: <580229.rc4412228632@nixpkgs.nixlore.dev>
In-Reply-To: <580229.rc4412156952@nixpkgs.nixlore.dev>
References: <580229@nixpkgs.nixlore.dev> <580229.rc4412156952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580229#discussion_r4412228632
X-GitHub-Login: TheSast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/less.nix b/nixos/modules/programs/less.nix
> @@ -133,6 +139,13 @@ in
> [...]
>  
> +    assertions = [
> +      {
> +        assertion = cfg.defaultPager -> cfg.enable;
> +        message = "{option}`programs.less.defaultPager` requires {option}`programs.less.enable` to be set to true.";
> +      }
> +    ];
> +

If they turn off less they won't see that assertion unless they also specifically enable less as the default pager, but it wouldn't make sense to have less as the default pager without having less enabled. 

The same check is done in [existing modules](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/nixos/modules/programs/vim.nix#L21-L26) if it is incorrect to have this kind of assertion, should I later make a PR to also remove those from existing modules?
