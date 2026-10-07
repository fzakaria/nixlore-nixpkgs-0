From: "gruvery-systems" <gruvery-systems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add stable current-system entry
Date: Wed, 07 Oct 2026 20:49:34 +0000
Message-ID: <569250.rc4211830124@nixpkgs.nixlore.dev>
In-Reply-To: <569250.rc4207645807@nixpkgs.nixlore.dev>
References: <569250@nixpkgs.nixlore.dev> <569250.rc4207645807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569250#discussion_r4211830124
X-GitHub-Login: gruvery-systems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -362,6 +369,17 @@ def config_entry(levels: int, bootspec: BootSpec, label: str, time: str) -> str:
>              entry += "module_path: " + get_kernel_uri(initrd_secrets_path) + "\n"
>  
>          os.umask(old_umask)
> +    entry_payloads[bootspec.toplevel] = entry
> +    return entry
> +
> +
> +def config_entry(levels: int, bootspec: BootSpec, label: str, time: str | None) -> str:

The stable entry is generated from the system path passed to the bootloader installer, rather than from a numbered generation. Unlike generation entries, this path does not provide a generation-link timestamp, and its store mtime is normalized by Nix.

Obtaining that timestamp would require matching the target system against profile generations, which may be ambiguous when multiple generations reference the same system.

I omitted the date to keep this change minimal and avoid displaying a potentially misleading timestamp. NixOS’s GRUB integration likewise omits the generation date from its main stable entry. Would you be comfortable keeping the bootspec label without the date for this entry?
