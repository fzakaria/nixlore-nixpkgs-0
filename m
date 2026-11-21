From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odhcpd: init at 0-unstable-2026-11-08
Date: Sat, 21 Nov 2026 08:45:40 +0000
Message-ID: <586551.rc4651650726@nixpkgs.nixlore.dev>
In-Reply-To: <586551.rc4648168912@nixpkgs.nixlore.dev>
References: <586551@nixpkgs.nixlore.dev> <586551.rc4648168912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586551#discussion_r4651650726
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/odhcpd.nix b/nixos/modules/services/networking/odhcpd.nix
> @@ -0,0 +1,174 @@
> [...]
> +      })
> +    );
> +
> +    systemd.services.odhcpd = {
> +      description = "odhcpd DHCP, DHCPv6 and router advertisement server";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ] ++ devices;
> +      bindsTo = devices;

Should we add this to the VM test by removing and adding some interfaces and checking that they are correctly picked up?
The prefixes that were on these interfaces would also get dropped then, I assume, so we could check that the right RAs are being sent.
