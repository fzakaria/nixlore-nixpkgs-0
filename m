From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Sat, 23 Aug 2025 04:56:05 +0000
Message-ID: <435753.rc2295113567@nixpkgs.nixlore.dev>
In-Reply-To: <435753.rc2293744592@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev> <435753.rc2293744592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#discussion_r2295113567
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/ventoy-compat-protocol/src/src/main.rs b/pkgs/by-name/ve/ventoy-compat-protocol/src/src/main.rs
> @@ -0,0 +1,382 @@
> [...]
> +        debug!("Searching {acpi_path:?}");
> +        fs::read(acpi_path)?
> +    } else if efi_path.is_file() {
> +        debug!("Searching {efi_path:?}");
> +        fs::read(efi_path)?
> +    } else {
> +        debug!("Searching /dev/mem");
> +        let mut f = File::open("/dev/mem")?;

The support for legacy BIOS here is trivial, so I'd rather keep it than get rid of it for no reason. I don't expect this package to be a significant maintenance burden at all (or else I wouldn't have opened this PR), so a little extra code that doesn't add to NixOS's maintenance cost seems ok to me. I still encounter users booting with legacy BIOS on a non-negligible basis.
