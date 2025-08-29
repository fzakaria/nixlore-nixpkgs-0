From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Fri, 29 Aug 2025 18:55:25 +0000
Message-ID: <435753.rc2310879797@nixpkgs.nixlore.dev>
In-Reply-To: <435753.rc2303941687@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev> <435753.rc2303941687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#discussion_r2310879797
X-GitHub-Login: ElvishJerricco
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

x86 is the only platform where either of the ACPI or `/dev/mem` code paths should ever be taken, so yea making sure the efi-variable code path is the only possible one for other platforms is a good call.
