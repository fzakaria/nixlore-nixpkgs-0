From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Wed, 27 Aug 2025 13:29:58 +0000
Message-ID: <435753.rc2303941687@nixpkgs.nixlore.dev>
In-Reply-To: <435753.patch.3f75f322e1c2@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev> <435753.patch.3f75f322e1c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#discussion_r2303941687
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/ventoy-compat-protocol/src/src/main.rs b/pkgs/by-name/ve/ventoy-compat-protocol/src/src/main.rs
> @@ -0,0 +1,382 @@
> [...]
> +    let contents = if acpi_path.is_file() {
> +        debug!("Searching {acpi_path:?}");
> +        fs::read(acpi_path)?
> +    } else if efi_path.is_file() {
> +        debug!("Searching {efi_path:?}");
> +        fs::read(efi_path)?
> +    } else {
> +        debug!("Searching /dev/mem");

If we're keeping this reading `/dev/mem` flow, restrict this to x86. Reading arbitrary low addresses on e.g. aarch64 is not okay because it's not guaranteed to be RAM. When it fails, the *best* case is the machine reports an error or hangs, and at worst you're accessing some random device.

On QEMU, this manifests as a:
```
starting device mapper and LVM...
Error: Bad address (os error 14)   <--- here
mounting tmpfs on /...
mounting /dev/root on /iso...
```
We should also make this conditional on non-EFI boot, not just the non existence of the one Ventoy thing.
