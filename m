From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Sun, 31 May 2026 04:01:17 +0000
Message-ID: <447173.rc3329684052@nixpkgs.nixlore.dev>
In-Reply-To: <447173.patch.9eb570f45319@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.patch.9eb570f45319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3329684052
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -421,12 +607,80 @@ def install_bootloader(args: argparse.Namespace) -> None:
> [...]
> +                f"{boot_file.system_identifier.generation}, an older generation",
> +                file=sys.stderr,
> +            )
> +            print(
> +                "note: this is normal after having removed "
> +                "or renamed a file in `boot.initrd.secrets`",
> +                file=sys.stderr,
> +            )

The message should probably be more instructive. The user is going to be wondering what they should do about it and what impact it has. Maybe something like:

> Warning: Failed to update secrets in the initrd for an older generation ({boot_file.system_identifier.generation}). Stale secrets will continue to be used by this generation. To silence this warning, restore secrets to their original source locations or delete this generation.
