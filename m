From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/amazon-image: build with systemd-repart
Date: Tue, 17 Nov 2026 21:51:46 +0000
Message-ID: <582325.rc4606268339@nixpkgs.nixlore.dev>
In-Reply-To: <582325.rc4552432392@nixpkgs.nixlore.dev>
References: <582325@nixpkgs.nixlore.dev> <582325.rc4552432392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582325#discussion_r4606268339
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -71,31 +243,129 @@ in
> [...]
> +      # Only legacy BIOS needs GRUB, and systemd-boot installs without a VM.
> +      boot.loader.systemd-boot.enable = mkDefault (bootMode == "uefi");
> +      # GRUB reads the root file system, so only its EFI binary goes on the ESP.
> +      boot.loader.efi.efiSysMountPoint = mkIf (!systemdBoot) (mkDefault "/boot/efi");
> +
> +      # Nothing runs nixos-install on the image, so register the store paths and
> +      # set up the profiles on first boot.
> +      systemd.services.register-nix-paths = mkIf config.nix.enable {

Factoring out will happen in a followup
