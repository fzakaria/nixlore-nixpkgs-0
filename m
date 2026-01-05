From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Mon, 05 Jan 2026 16:32:15 +0000
Message-ID: <470248.rc2662100545@nixpkgs.nixlore.dev>
In-Reply-To: <470248.rc2616825064@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.rc2616825064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2662100545
X-GitHub-Login: kmein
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

I moved the respective options to a module `guest-networking-options.nix` in the spirit of the `disk-size-option.nix` module used by QEMU, Google Compute, DigitalOcean, VirtualBox etc.
