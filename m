From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Sun, 31 May 2026 04:20:48 +0000
Message-ID: <447173.rc3329703571@nixpkgs.nixlore.dev>
In-Reply-To: <447173.patch.9eb570f45319@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.patch.9eb570f45319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3329703571
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -421,12 +607,80 @@ def install_bootloader(args: argparse.Namespace) -> None:
> [...]
> +    # Deduplicate by destination path so shared files are written once.
> +    # Prefer the current configuration's entry so its failures are fatal.
> +    unique: dict[Path, BootFile] = {}
> +    for bf in boot_files:
> +        if bf.path not in unique or bf.current:
> +            unique[bf.path] = bf
> +
> +    for boot_file in unique.values():

I did not realize that python dictionaries preserved their insertion order like this (the order is important to make sure entry files come after their kernels / initrds), but it looks like [they have since 3.7](https://stackoverflow.com/questions/2053021/is-the-order-of-a-python-dictionary-guaranteed-over-iterations).

Anyway the `current` handling here moves a file to a different place in the list, which is maybe not actually good; it means older entry files will be written out before their kernels if they share the kernel with the current generation. To be honest I'm not a fan of the `current` field in `BootFile` anyway; I kinda liked that it's *just a file*, not any representation of generations. It would seem cleaner to me that the code that maintains the list of `BootFile`s would also maintain a separate list of which ones are critical, and then the loop here can just pass along the boolean of whether the file is in that critical list when it calls `write_boot_file`.
