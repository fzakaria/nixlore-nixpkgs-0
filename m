From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odhcpd: init at 0-unstable-2026-11-08
Date: Fri, 13 Nov 2026 19:08:03 +0000
Message-ID: <586551.rc4567479136@nixpkgs.nixlore.dev>
In-Reply-To: <586551.patch.71926f50fd5c@nixpkgs.nixlore.dev>
References: <586551@nixpkgs.nixlore.dev> <586551.patch.71926f50fd5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586551#discussion_r4567479136
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/odhcpd.nix b/nixos/modules/services/networking/odhcpd.nix
> @@ -0,0 +1,158 @@
> [...]
> +      after = [ "network.target" ] ++ devices;
> +      bindsTo = devices;
> +
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package} -c ${configDir} -f";
> +        Restart = "on-failure";
> +
> +        DynamicUser = true;

NB: I'm kinda shocked that odhcpd would support running as this user. I dug into it and odhcpd /does/ write to some [/proc/sys/net/ paths](https://git.openwrt.org/project/odhcpd/tree/src/ndp.c#n89) which I thought this would have broken, [but `CAP_NET_ADMIN` actually bypasses the normal unix permissions on those paths](https://github.com/torvalds/linux/blob/2800868f63227c8237d70c41e70d441c919620d6/net/sysctl_net.c#L48)
