From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: generate boot random seed with config esp path
Date: Fri, 26 Jun 2026 09:17:38 +0000
Message-ID: <535538.rc3480382016@nixpkgs.nixlore.dev>
In-Reply-To: <535538.r4578272535@nixpkgs.nixlore.dev>
References: <535538@nixpkgs.nixlore.dev> <535538.r4578272535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535538#discussion_r3480382016
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -822,6 +822,9 @@ in
>      # Don't bother with certain units in containers.
>      systemd.services.systemd-remount-fs.unitConfig.ConditionVirtualization = "!container";
>  
> +    systemd.services.systemd-boot-random-seed.environment.SYSTEMD_ESP_PATH =

I don't think this belongs in `nixos/modules/system/boot/systemd.nix`. This is general systemd configuration, and certainly has nothing to do with EFI.

I'd say put this in `nixos/modules/system/boot/loader/efi.nix`, where `boot.loader.efi.efiSysMountPoint` is declared, and add a comment mentioning that this applies to all EFI "bootloaders", not just systemd-boot and systemd-stub, as long as they implement the protocol in https://systemd.io/RANDOM_SEEDS.
