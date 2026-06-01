From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Mon, 01 Jun 2026 07:41:48 +0000
Message-ID: <447173.rc3332419110@nixpkgs.nixlore.dev>
In-Reply-To: <447173.rc3331255968@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.rc3331255968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3332419110
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -380,31 +533,54 @@ def install_bootloader(args: argparse.Namespace) -> None:
> [...]
> +                machine_id,
> +                bootspec,
> +            )
> +            boot_files.extend(new_boot_files)
>              if is_default:
> -                write_loader_conf(*gen)
> -        except OSError as e:
> -            # See https://github.com/NixOS/nixpkgs/issues/114552

That was deliberate, while refactoring this, I realised that the issue that this was referring to, was about specialisations containing special characters that were not supported by vfat, which caused errors. But now we only write hashes with a know fixed prefix, so there is no direct user input anymore that could cause any unexpected characters in the file names, and so this error should never actually occur anymore. So I decided to just take it out.
