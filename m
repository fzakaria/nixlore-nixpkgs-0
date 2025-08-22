From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Fri, 22 Aug 2025 13:28:44 +0000
Message-ID: <435753.rc2293744592@nixpkgs.nixlore.dev>
In-Reply-To: <435753.patch.3f75f322e1c2@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev> <435753.patch.3f75f322e1c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#discussion_r2293744592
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

The kernel lockdown mode restricts access to `/dev/mem`. If we make the ISO support Secure Boot in future, we’ll probably want to ensure kernel lockdown is enabled.

I don’t know the exact details of the restrictions; will this make us choose between Ventoy support and a Secure Boot in the ISO in future? I suppose Ventoy probably does not do any kind of Secure Boot verification to begin with, right? (That’s another reason we should move in the direction of discouraging rather than encouraging it…)
