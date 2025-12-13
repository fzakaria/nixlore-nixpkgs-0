From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Sat, 13 Dec 2025 14:38:39 +0000
Message-ID: <470248.rc2616342924@nixpkgs.nixlore.dev>
In-Reply-To: <470248.patch.be846f5e47b5@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.patch.be846f5e47b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2616342924
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -0,0 +1,253 @@
> [...]
> +      };
> +      description = ''
> +        Network interfaces to add to the container.
> +      '';
> +      type = types.attrsOf interfaceType;
> +    };
> +
> +    virtualisation.allInterfaces = lib.mkOption {

Fyi, no action required, I think.

This is similar to a firewall option that's subtly different, but I don't think it's a problem yet.

`readOnly` prevents this, but if a user were able to write:
```nix
virtualisation.interfaces.default = { 
  assignIP = true;
};
```

then `virtualisation.allInterfaces.default.assignIP` would be valid, but it would mean:
  - "The assignIP setting for the network interface named default"

someone familiar with the firewall pattern would expect it to mean:
  - "The global/default assignIP setting that applies to all interfaces"
