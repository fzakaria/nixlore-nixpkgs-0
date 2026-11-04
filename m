From: "gruvery-systems" <gruvery-systems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add stable current-system entry
Date: Wed, 04 Nov 2026 16:47:36 +0000
Message-ID: <569250.rc4470468013@nixpkgs.nixlore.dev>
In-Reply-To: <569250.rc4207645807@nixpkgs.nixlore.dev>
References: <569250@nixpkgs.nixlore.dev> <569250.rc4207645807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569250#discussion_r4470468013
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

Implemented in `009a9b0941ad`. The stable title remains NixOS; its description now includes the generation number and timestamp when the installer target uniquely matches a generation or specialisation. Named profiles and specialisations are identified in the description.

The information is collected during the existing generation scan and corresponds to the actual installer target, not simply the newest generation.

The timestamp remains optional for targets with no unique match: those retain the bootspec label rather than displaying guessed information. Regression tests cover the description, specialisations, duplicate matches and rollback.
