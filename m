From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Mon, 22 Dec 2025 12:07:46 +0000
Message-ID: <470248.rc2639668990@nixpkgs.nixlore.dev>
In-Reply-To: <470248.patch.be846f5e47b5@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.patch.be846f5e47b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2639668990
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -0,0 +1,253 @@
> [...]
> +      description = ''
> +        All network interfaces for the VM. Combines
> +        {option}`virtualisation.vlans` and {option}`virtualisation.interfaces`.
> +      '';
> +      default = vlansNumbered // cfg.interfaces;
> +    };
> +
> +    virtualisation.initArgs = lib.mkOption {

Shouldn't we call this something lie `cmdline`?
AFAIU these are the options you'd also pass to the kernel's cmdline (which also gets interpreted by systemd) and would be in line with that.
