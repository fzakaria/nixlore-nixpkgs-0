From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: convert boolean values
Date: Mon, 20 Oct 2025 05:22:06 +0000
Message-ID: <453583.rc2443838192@nixpkgs.nixlore.dev>
In-Reply-To: <453583.patch.b8af8f2e3d72@nixpkgs.nixlore.dev>
References: <453583@nixpkgs.nixlore.dev> <453583.patch.b8af8f2e3d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453583#discussion_r2443838192
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -439,8 +448,8 @@ def install_bootloader() -> None:
>          profiles += [(profile, get_gens(profile))]
>  
>      timeout = config('timeout')
> -    editor_enabled = 'yes' if config('enableEditor') else 'no'
> -    hash_mismatch_panic = 'yes' if config('panicOnChecksumMismatch') else 'no'
> +    editor_enabled = bool_to_yes_no(config('enableEditor'))

just for the record: technically, things were working already for `editor_enabled` and `hash_mismatch_panic` but not for all other configurations using `option_from_config`, such as `config_file += option_from_config('interface_help_hidden', ['style', 'interface', 'helpHidden'])` et al, but they aren't visible in the diff.
