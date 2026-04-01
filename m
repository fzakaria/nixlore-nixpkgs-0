From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/network-interfaces: remove network-setup
Date: Wed, 01 Apr 2026 04:08:05 +0000
Message-ID: <481473.rc3019642976@nixpkgs.nixlore.dev>
In-Reply-To: <481473.patch.65c1c008f252@nixpkgs.nixlore.dev>
References: <481473@nixpkgs.nixlore.dev> <481473.patch.65c1c008f252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481473#discussion_r3019642976
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -845,10 +851,20 @@ let
> [...]
>  
> +    # Note: the scripted networking backend consistent of many
> +    # independent services that are linked to the network.target.
> +    # Since there is no daemon (e.g systemd-networkd) that is
> +    # started as part of the system and pulls in network.target.
> +    # Thus, to start these services we link network.target directly
> +    # to multi-user.target, this has the same result.
> +    systemd.targets.network.wantedBy = [ "multi-user.target" ];

The manpage `systemd.special(7)` says:

> `network.target` is a passive unit (i.e. pulled in by the provider of the functionality, rather than the consumer)

So in principle `network.target` should not be pulled in *at all* if e.g. the providing services are masked or anything along those lines. So I think it's more correct to do `multi-user.target -wants-> foo.service -wants-> network.target` and `foo.service -before-> network.target`, rather than what we have here (which is `multi-user.target -wants-> network.target -wants-> foo.service` and `foo.service -before-> network.target`).

Admittedly, the scenarios in which this difference would matter at all are contrived, but it still seems like we should be following the convention here.
