From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/network-interfaces: remove network-setup
Date: Wed, 01 Apr 2026 05:59:28 +0000
Message-ID: <481473.rc3019944660@nixpkgs.nixlore.dev>
In-Reply-To: <481473.rc3019675579@nixpkgs.nixlore.dev>
References: <481473@nixpkgs.nixlore.dev> <481473.rc3019675579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481473#discussion_r3019944660
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -845,10 +851,20 @@ let
>        // mapAttrs' createGreDevice cfg.greTunnels
>        // mapAttrs' createVlanDevice cfg.vlans
>        // {
> -        network-setup = networkSetup;
> -        network-local-commands = networkLocalCommands;
> +        network-local-commands = {
> +          after = [ "network-pre.target" ];
> +          wantedBy = [ "network.target" ];

Yes, network-local-command.service is created unconditionally. It could be disabled if `networking.localCommands` is empty, but I don't think it's an issue.
