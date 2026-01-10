From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: 1.0.4 -> 1.3.1-1, modify module
Date: Sat, 10 Jan 2026 12:24:18 +0000
Message-ID: <478196.rc2678613384@nixpkgs.nixlore.dev>
In-Reply-To: <478196.rc2678526061@nixpkgs.nixlore.dev>
References: <478196@nixpkgs.nixlore.dev> <478196.rc2678526061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478196#discussion_r2678613384
X-GitHub-Login: maevii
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

I'm not at all familiar with the package so I'm not really sure, but it should be simple enough for anyone to create the symlink themselves if they want that functionality since `/etc/tetrd/resolv.conf` is still exposed, so there's probably no need.
