From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: convert boolean values
Date: Mon, 20 Oct 2025 05:26:17 +0000
Message-ID: <453583.rc2443842630@nixpkgs.nixlore.dev>
In-Reply-To: <453583.rc2443838192@nixpkgs.nixlore.dev>
References: <453583@nixpkgs.nixlore.dev> <453583.rc2443838192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453583#discussion_r2443842630
X-GitHub-Login: Prince213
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

Yes, and the changes are more like adding a default conversion function that handles boolean values.
