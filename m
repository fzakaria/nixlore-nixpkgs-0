From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Fri, 22 Aug 2025 15:21:03 +0000
Message-ID: <435753.rc2294032890@nixpkgs.nixlore.dev>
In-Reply-To: <435753.rc2293744592@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev> <435753.rc2293744592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#discussion_r2294032890
X-GitHub-Login: emilazy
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

Since we maintain our BIOS support basically for the sake of cloud providers and old dedicated servers, I think mixing Ventoy with it is certainly out of scope even if we decide to support the boot protocol, and we’d be best off avoiding the complexity and just erroring out instead.
