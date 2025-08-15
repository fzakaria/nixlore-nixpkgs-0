From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd/{homed,userdbd}: add module options, SSH integration support
Date: Fri, 15 Aug 2025 15:56:35 +0000
Message-ID: <432439.rc2279370090@nixpkgs.nixlore.dev>
In-Reply-To: <432439.rc2279273702@nixpkgs.nixlore.dev>
References: <432439@nixpkgs.nixlore.dev> <432439.rc2279273702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432439#discussion_r2279370090
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/homed.nix b/nixos/modules/system/boot/systemd/homed.nix
> @@ -1,40 +1,114 @@
> [...]
> +      type = lib.types.enum luksFileSystems;
> +      description = ''
> +        When creating home areas with LUKS as storage, selects the default file
> +        system to use inside the user's LUKS volume.
> +      '';
> +    };
> +
> +    extraConfig = lib.mkOption {

Reading the RFC, I agree it's a much better way of doing it. I'll change it to be similar to `systemd.settings.Manager`, except instead it'll be `services.homed.settings.Home` (since I assume the section name is there to account for future extensibility).
