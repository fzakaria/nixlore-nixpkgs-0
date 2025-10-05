From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sqm: Add smart queue management scripts
Date: Sun, 05 Oct 2025 12:58:33 +0000
Message-ID: <438127.rc2404473701@nixpkgs.nixlore.dev>
In-Reply-To: <438127.patch.d5a3bd3d7f27@nixpkgs.nixlore.dev>
References: <438127@nixpkgs.nixlore.dev> <438127.patch.d5a3bd3d7f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438127#discussion_r2404473701
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sqm.nix b/nixos/modules/services/networking/sqm.nix
> @@ -0,0 +1,213 @@
> [...]
> +          }
> +          {
> +            assertion = cfg.interfaces.${interface}.downlinkKbps != null;
> +            message = "Setting `downlinkKbps` needs to be set in either top level or interface settings";
> +          }
> +        ];
> +
> +      mkSystemdServiceUnit =

This seems like it creates a lot of copy paste. I think it would be better to deal with this in the same way as upstream does - create one template unit `network-sqm@.service` or `sqm@.service` where the variable `%i` is the interface, and then declare a bunch of instances of that template (something like `systemd.targets.network.wants = map (i: "sqm@${i}.service") (lib.attrNames cfg.interfaces)`). You can probably even reuse some config from the upstream service by adding the package to `systemd.packages`.
