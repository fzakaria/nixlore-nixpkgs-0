From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/webhook: adopt, use socket activation, add hardening option
Date: Sat, 28 Nov 2026 09:05:32 +0000
Message-ID: <587339.rc4726323535@nixpkgs.nixlore.dev>
In-Reply-To: <587339.patch.acace54ee944@nixpkgs.nixlore.dev>
References: <587339@nixpkgs.nixlore.dev> <587339.patch.acace54ee944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587339#discussion_r4726323535
X-GitHub-Login: l0b0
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

I like making the default host 127.0.0.1 instead of 0.0.0.0.

On the other hand, I prefer having separate options for IP and port, to be able to refer to them (without having to split the string back up) from other pieces of configuration.
