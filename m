From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Sun, 31 May 2026 20:28:48 +0000
Message-ID: <447173.rc3330885172@nixpkgs.nixlore.dev>
In-Reply-To: <447173.rc3329703571@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.rc3329703571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3330885172
X-GitHub-Login: r-vdp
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

Things were working correctly already, because we were only doing order-preserving updates. But the rework to get rid of `current` changed this anyway so we don't do any updates like this anymore, so this is a lot cleaner now.
