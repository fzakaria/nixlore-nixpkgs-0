From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Sun, 31 May 2026 20:27:14 +0000
Message-ID: <447173.rc3330883420@nixpkgs.nixlore.dev>
In-Reply-To: <447173.rc3329683576@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.rc3329683576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3330883420
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -421,12 +607,80 @@ def install_bootloader(args: argparse.Namespace) -> None:
> [...]
> +        except subprocess.CalledProcessError:
> +            if boot_file.current:
> +                print("failed to create initrd secrets!", file=sys.stderr)
> +                sys.exit(1)
> +            # Keep the entry bootable by leaving at least a pristine initrd
> +            # in place. CopyWriter is a no-op if one already exists.
> +            assert isinstance(boot_file.writer, InitrdWithSecretsWriter)
> +            CopyWriter(source=boot_file.writer.source).write_boot_file(boot_path)

Good point, reworked it so that it's inside the initrd secrets writer now.
