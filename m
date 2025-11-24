From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon-firewall: Add a module to firewall FODs
Date: Mon, 24 Nov 2025 20:18:03 +0000
Message-ID: <464613.rc2557610310@nixpkgs.nixlore.dev>
In-Reply-To: <464613.patch.dd9cc36cd012@nixpkgs.nixlore.dev>
References: <464613@nixpkgs.nixlore.dev> <464613.patch.dd9cc36cd012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464613#discussion_r2557610310
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -213,6 +213,10 @@ in
>  
>        networking.resolvconf.package = pkgs.systemd;
>  
> +      nix.firewall.extraNftablesRules = [
> +        "ip daddr { 127.0.0.53, 127.0.0.54 } udp dport 53 accept"

I think nftables supports something to make comments where this came from.
