From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma: add mobile
Date: Thu, 19 Mar 2026 08:35:08 +0000
Message-ID: <459790.rc2958572439@nixpkgs.nixlore.dev>
In-Reply-To: <459790.patch.b4e2cfb57cbd@nixpkgs.nixlore.dev>
References: <459790@nixpkgs.nixlore.dev> <459790.patch.b4e2cfb57cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459790#discussion_r2958572439
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -67,338 +126,443 @@ in
> [...]
> +        ++ lib.optional config.services.pipewire.pulse.enable plasma-pa
> +        ++ lib.optional config.powerManagement.enable powerdevil
> +        ++ lib.optional config.services.printing.enable print-manager
> +        ++ lib.optional config.services.colord.enable colord-kde
> +        ++ lib.optional config.services.hardware.bolt.enable plasma-thunderbolt
> +        ++ lib.optional config.services.samba.enable kdenetwork-filesharing
> +        ++ lib.optional config.services.xserver.wacom.enable wacomtablet
> +        ++ lib.optional config.services.flatpak.enable flatpak-kcm;

I would continue to use `lib.optionals` here. It makes the brackets explicit.
