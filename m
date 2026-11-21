From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odhcpd: init at 0-unstable-2026-11-08
Date: Sat, 21 Nov 2026 05:56:35 +0000
Message-ID: <586551.rc4650973733@nixpkgs.nixlore.dev>
In-Reply-To: <586551.rc4648168912@nixpkgs.nixlore.dev>
References: <586551@nixpkgs.nixlore.dev> <586551.rc4648168912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586551#discussion_r4650973733
X-GitHub-Login: savyajha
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

I've also removed the device ordering completely. Since each interface coming up can simply reload `odhcpd` when it comes up, ordering using `Wants`, `After` or `BindsTo` makes no sense any more.
