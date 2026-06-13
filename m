From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: enable by default
Date: Sat, 13 Jun 2026 20:21:22 +0000
Message-ID: <477049.rc3408556110@nixpkgs.nixlore.dev>
In-Reply-To: <477049.patch.78b4f935c9ed@nixpkgs.nixlore.dev>
References: <477049@nixpkgs.nixlore.dev> <477049.patch.78b4f935c9ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477049#discussion_r3408556110
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -273,6 +273,10 @@ in
>    ###### implementation
>  
>    config = lib.mkIf cfg.enable {
> +    warnings = lib.optional (
> +      config.networking.firewall.extraCommands != "" || config.networking.firewall.extraStopCommands != ""
> +    ) "ip_tables specific option set while ip_tables is blacklisted";
> +

We already have assertions in https://github.com/NixOS/nixpkgs/blob/a5c91fea33538df9cc8e0a6470383686acffc26a/nixos/modules/services/networking/firewall-nftables.nix#L62-L71
