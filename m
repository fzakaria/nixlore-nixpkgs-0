From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/webhook: adopt, use socket activation, add hardening option
Date: Tue, 01 Dec 2026 16:22:34 +0000
Message-ID: <587339.rc4757284996@nixpkgs.nixlore.dev>
In-Reply-To: <587339.rc4726323535@nixpkgs.nixlore.dev>
References: <587339@nixpkgs.nixlore.dev> <587339.rc4726323535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587339#discussion_r4757284996
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -71,26 +88,14 @@ in
> [...]
> -        type = types.port;
> -        default = 9000;
> -        description = "The port webhook should be reachable from.";
> -      };
> -      openFirewall = mkOption {
> -        type = types.bool;
> -        default = false;
> +        default = "127.0.0.1:9000";

I get it but systemd sockets are not necessarily inet sockets, they can be unix sockets aswell.
Hm, but I guess i can leave the options in and put it as a default value for the listenStream option.
