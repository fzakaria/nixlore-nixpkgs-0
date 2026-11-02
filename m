From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: 2.5.2 -> 2.5.10
Date: Mon, 02 Nov 2026 18:20:54 +0000
Message-ID: <567454.rc4446104215@nixpkgs.nixlore.dev>
In-Reply-To: <567454.rc4120349143@nixpkgs.nixlore.dev>
References: <567454@nixpkgs.nixlore.dev> <567454.rc4120349143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567454#discussion_r4446104215
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -83,10 +83,16 @@
>  
>        networking.firewall.checkReversePath = lib.mkIf cfg.tunMode (lib.mkDefault "loose");
>  
> -      systemd.services.clash-verge = lib.mkIf cfg.serviceMode {
> +      systemd.services.clash-verge-service = lib.mkIf cfg.serviceMode {

We don't have to match systemd unit name with upstream, e.g. [`phpfpm`](https://github.com/NixOS/nixpkgs/blob/8c13f3d7ff8b6cc473e8ed27313b013651f6d56b/nixos/modules/services/web-servers/phpfpm/default.nix#L280) vs `php-fpm` in other distros.
