From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/network-interfaces: remove network-setup
Date: Wed, 01 Apr 2026 09:57:16 +0000
Message-ID: <481473.rc3021045462@nixpkgs.nixlore.dev>
In-Reply-To: <481473.rc3019642976@nixpkgs.nixlore.dev>
References: <481473@nixpkgs.nixlore.dev> <481473.rc3019642976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481473#discussion_r3021045462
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

Oh, I see. I don't quite think this fix is correct then. Certainly it seems reasonable to stop those from blocking `network.target`, since bootup tasks are ordered after that with no expectation of addresses being configured. And it was clever to make the services `wantedBy` their respective device units (I didn't know that worked). But it doesn't make sense for only the statically configured `defaultGateway` to be used for `network-online.target`. e.g. With this fix, a user who has only configured `networking.interfaces.eth0.useDHCP = true;` will have `network-online.target` be reached before DHCP has configured an address, which is incorrect for the semantics of `network-online.target`. Trying to figure out which specific interface corresponds to the static default gateway is *not* what `network-online.target` is for; that target should generally be reached when all attempting to acquire addresses is complete (modulo user preferences, e.g. opting out specific interfaces).

IMO we should drop all this gateway parsing code and instead just treat all the `network-addresses-$ifname.service` units as dependencies of `network-online.target` by default, with an option to opt an interface out. Any services ordered after `network-online.target` is *expecting* to wait for these things, and that's why `network-online.target` isn't pulled into the boot by default unless there's anything else that actually needs it. i.e. This way, `network-addresses-$ifname.service` still won't block any bootup jobs *unless* they actually need to be blocked for it via `network-online.target`.
