From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Mon, 22 Dec 2025 12:10:57 +0000
Message-ID: <470248.rc2639677221@nixpkgs.nixlore.dev>
In-Reply-To: <470248.patch.be846f5e47b5@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.patch.be846f5e47b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2639677221
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -0,0 +1,253 @@
> [...]
> +        Command line arguments to pass to the init process (likely systemd).
> +        Useful for debugging.
> +      '';
> +    };
> +
> +    virtualisation.rootDir = lib.mkOption {
> +      type = types.str;
> +      default = "./${config.system.name}-root";

Aren't we using TMPDIR for that in the QEMU case?

I think I'd prefer to not have this in the nixpkgs git-checkout when running tests interactively, otherwise I'd expect people to end up with even larger nixpkgs paths in their store because Nix will also dump a bunch of rootfs inside the directory.
