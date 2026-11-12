From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/amazon-image: build with systemd-repart
Date: Thu, 12 Nov 2026 15:25:04 +0000
Message-ID: <582325.rc4552432392@nixpkgs.nixlore.dev>
In-Reply-To: <582325.patch.90aad526cd78@nixpkgs.nixlore.dev>
References: <582325@nixpkgs.nixlore.dev> <582325.patch.90aad526cd78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582325#discussion_r4552432392
X-GitHub-Login: arianvp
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

Could we do this instead?: 

https://github.com/NixOS/nixpkgs/pull/351699/files#diff-c646348770508c851e86c77d4f278b5227b59803245eb8c3b2690dbf9c71638fR25

Just calculate at build time instead of registering at runtime. Less fragile
