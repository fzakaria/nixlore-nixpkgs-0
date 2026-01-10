From: "MrSn0wy" <MrSn0wy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: 1.0.4 -> 1.3.1-1, modify module
Date: Sat, 10 Jan 2026 11:25:38 +0000
Message-ID: <478196.rc2678576276@nixpkgs.nixlore.dev>
In-Reply-To: <478196.rc2678526061@nixpkgs.nixlore.dev>
References: <478196@nixpkgs.nixlore.dev> <478196.rc2678526061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478196#discussion_r2678576276
X-GitHub-Login: MrSn0wy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tetrd.nix b/nixos/modules/services/networking/tetrd.nix
> @@ -6,23 +6,26 @@
> [...]
> +  };
>  
>    config = lib.mkIf config.services.tetrd.enable {
>      environment = {
> -      systemPackages = [ pkgs.tetrd ];
> -      etc."resolv.conf".source = "/etc/tetrd/resolv.conf";
> +      systemPackages = [ config.services.tetrd.package ];
> +      # etc."resolv.conf".source = "/etc/tetrd/resolv.conf";

I put in the commit message the reason for the removal, but I will also add it to the comment.

I was maybe thinking to add a nix option for it if someone wants to have this old functionality _for some reason_ but idk if I should, that's why I left it commented, what do you think?
