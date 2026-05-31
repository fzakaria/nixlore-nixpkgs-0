From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Sun, 31 May 2026 04:00:40 +0000
Message-ID: <447173.rc3329683576@nixpkgs.nixlore.dev>
In-Reply-To: <447173.patch.9eb570f45319@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.patch.9eb570f45319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3329683576
X-GitHub-Login: ElvishJerricco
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

This should be done *in the writer implementation*. If there's any other reason for a `CalledProcessError`, say from another writer implementation or whatever, we wouldn't necessarily want this logic handling it. Of course there's no difference right now, since the only way we'd get a `CalledProcessError` is the one we're checking for here, but in general we should be handling the error close to its source. Plus it'd get rid of the `assert isinstance...`
