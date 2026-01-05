From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Mon, 05 Jan 2026 08:57:45 +0000
Message-ID: <470248.rc2660740302@nixpkgs.nixlore.dev>
In-Reply-To: <470248.rc2616825064@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.rc2616825064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2660740302
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -0,0 +1,253 @@
> [...]
> +      example = {
> +        enp1s0.vlan = 1;
> +      };
> +      description = ''
> +        Network interfaces to add to the container.
> +      '';
> +      type = types.attrsOf interfaceType;
> +    };

> These options are almost completely duplicated between the qemu and nspawn implementations.

Yes they are. I was anxious about creating the wrong abstraction: what would we call this common module? But I agree it's a distressing amount of code to copy and let drift. I'll let @kmein decide how to handle this.
