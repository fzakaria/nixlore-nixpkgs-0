From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/less: refactor PAGER out of nixos/environment
Date: Wed, 11 Nov 2026 21:54:42 +0000
Message-ID: <580229.rc4543616803@nixpkgs.nixlore.dev>
In-Reply-To: <580229.rc4412156952@nixpkgs.nixlore.dev>
References: <580229@nixpkgs.nixlore.dev> <580229.rc4412156952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580229#discussion_r4543616803
X-GitHub-Login: SuperSandro2000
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

I guess this is some legacy stuff. vim has it, but neovim does not.... sigh, Ideally I don#t think we should have it.
